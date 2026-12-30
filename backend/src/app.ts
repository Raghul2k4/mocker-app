import Fastify from 'fastify';
import { z, ZodError } from 'zod';
import { openDb, nowIso, toCamel, type Db, type Row } from './db.js';
import { hashPassword, verifyPassword, signToken, authUserId, requireAuth } from './auth.js';
import { isNeverBlock } from './neverBlock.js';
import { judgeExcuse } from './excuseJudge.js';
import { roast, type Trigger } from './roasts.js';

const profileSchema = z.object({
  nickname: z.string().max(60).optional(),
  goal: z.string().max(200).optional(),
  favouriteExcuse: z.string().max(200).optional(),
  heatLevel: z.enum(['mild', 'spicy']).optional(),
  languageCode: z.enum(['en', 'ta', 'tanglish']).optional(),
  isAdultConfirmed: z.boolean().optional(),
});

const taskSchema = z.object({
  clientId: z.string().max(100).optional(),
  title: z.string().min(1).max(200),
  startMinuteOfDay: z.number().int().min(0).max(1439).nullable().optional(),
  endMinuteOfDay: z.number().int().min(0).max(1439).nullable().optional(),
  weekdaysMask: z.number().int().min(0).max(127).optional(),
  enabled: z.boolean().optional(),
});

const blockRuleSchema = z.object({
  clientId: z.string().max(100).optional(),
  packageName: z.string().min(1).max(200),
  appLabel: z.string().max(200).nullable().optional(),
  dailyLimitMinutes: z.number().int().min(0).nullable().optional(),
  enabled: z.boolean().optional(),
});

const excuseSchema = z.object({
  clientId: z.string().max(100).optional(),
  packageName: z.string().max(200).nullable().optional(),
  excuseText: z.string().min(1).max(500),
  verdict: z.enum(['good', 'weak', 'self-harm', 'open-anyway']).optional(),
  grantedMinutes: z.number().int().nullable().optional(),
});

const usageSnapshotSchema = z.object({
  packageName: z.string().min(1).max(200),
  usageDate: z.string().regex(/^\d{4}-\d{2}-\d{2}$/),
  usageMinutes: z.number().int().min(0),
});

function pub(row: Row): Record<string, unknown> {
  const out = toCamel(row);
  delete out.passwordHash;
  for (const k of ['enabled', 'isAdultConfirmed']) {
    if (k in out) out[k] = out[k] === 1;
  }
  return out;
}

function parseId(raw: string): number | null {
  const n = Number.parseInt(raw, 10);
  return Number.isFinite(n) && n > 0 ? n : null;
}

function weekRange(dateStr: string): { start: string; endExclusive: string } {
  const d = new Date(`${dateStr}T00:00:00Z`);
  const mondayOffset = (d.getUTCDay() + 6) % 7;
  const start = new Date(d);
  start.setUTCDate(d.getUTCDate() - mondayOffset);
  const end = new Date(start);
  end.setUTCDate(start.getUTCDate() + 7);
  return { start: start.toISOString().slice(0, 10), endExclusive: end.toISOString().slice(0, 10) };
}

export function buildApp(opts: { dbPath?: string; logger?: boolean } = {}) {
  const db: Db = openDb(opts.dbPath ?? ':memory:');
  const app = Fastify({ logger: opts.logger ?? false });

  app.setErrorHandler((error, _req, reply) => {
    if (error instanceof ZodError) {
      void reply.code(400).send({ error: 'Validation failed', details: error.issues });
      return;
    }
    app.log.error(error);
    void reply.code(500).send({ error: 'Internal server error' });
  });

  // ---------- public ----------
  app.get('/health', async () => ({
    ok: true,
    service: 'seriously-backend',
    time: nowIso(),
  }));

  app.get('/roasts', async (req) => {
    const q = req.query as Record<string, string | undefined>;
    const trigger = (['limit', 'task', 'weak-excuse'].includes(q.trigger ?? '')
      ? q.trigger
      : 'limit') as Trigger;
    return {
      roast: roast(trigger, {
        nickname: q.nickname,
        appLabel: q.appLabel,
        favouriteExcuse: q.favouriteExcuse,
        excuseText: q.excuseText,
        heat: q.heat,
        language: q.language,
      }),
    };
  });

  app.post('/auth/register', async (req, reply) => {
    const body = z
      .object({
        email: z.email(),
        password: z.string().min(6),
        nickname: z.string().max(60).optional(),
      })
      .parse(req.body);
    const existing = db.get('SELECT id FROM users WHERE email = ?', body.email);
    if (existing) return reply.code(409).send({ error: 'Email already registered' });
    const now = nowIso();
    db.run(
      'INSERT INTO users (email, password_hash, nickname, created_at, updated_at) VALUES (?, ?, ?, ?, ?)',
      body.email,
      hashPassword(body.password),
      body.nickname ?? null,
      now,
      now,
    );
    const user = db.get<Row>('SELECT * FROM users WHERE email = ?', body.email)!;
    return reply.code(201).send({ token: signToken(user.id as number), user: pub(user) });
  });

  app.post('/auth/login', async (req, reply) => {
    const body = z.object({ email: z.email(), password: z.string().min(1) }).parse(req.body);
    const user = db.get<Row>('SELECT * FROM users WHERE email = ?', body.email);
    if (!user || !verifyPassword(body.password, user.password_hash as string)) {
      return reply.code(401).send({ error: 'Invalid email or password' });
    }
    return { token: signToken(user.id as number), user: pub(user) };
  });

  // ---------- profile ----------
  app.get('/me', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const user = db.get<Row>('SELECT * FROM users WHERE id = ?', userId);
    if (!user) return reply.code(404).send({ error: 'User not found' });
    return { user: pub(user) };
  });

  app.put('/me/profile', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const body = profileSchema.parse(req.body);
    const sets: string[] = [];
    const params: unknown[] = [];
    const col: Record<string, string> = {
      nickname: 'nickname',
      goal: 'goal',
      favouriteExcuse: 'favourite_excuse',
      heatLevel: 'heat_level',
      languageCode: 'language_code',
      isAdultConfirmed: 'is_adult_confirmed',
    };
    for (const [key, value] of Object.entries(body)) {
      if (value === undefined) continue;
      sets.push(`${col[key]} = ?`);
      params.push(typeof value === 'boolean' ? (value ? 1 : 0) : value);
    }
    if (sets.length > 0) {
      sets.push('updated_at = ?');
      params.push(nowIso(), userId);
      db.run(`UPDATE users SET ${sets.join(', ')} WHERE id = ?`, ...params);
    }
    const user = db.get<Row>('SELECT * FROM users WHERE id = ?', userId)!;
    return { user: pub(user) };
  });

  // ---------- excuse judge (rules v1; AI can replace judgeExcuse later) ----------
  app.post('/excuses/judge', async (req) => {
    const body = z
      .object({
        excuseText: z.string().min(1).max(500),
        packageName: z.string().max(200).optional(),
        nickname: z.string().max(60).optional(),
        favouriteExcuse: z.string().max(200).optional(),
      })
      .parse(req.body);
    const userId = authUserId(req);
    const profile = userId
      ? db.get<Row>('SELECT nickname, favourite_excuse, heat_level, language_code FROM users WHERE id = ?', userId)
      : undefined;
    return judgeExcuse({
      text: body.excuseText,
      nickname: body.nickname ?? (profile?.nickname as string | null),
      favouriteExcuse:
        body.favouriteExcuse ?? (profile?.favourite_excuse as string | null),
      heatLevel: profile?.heat_level as string | undefined,
      languageCode: profile?.language_code as string | undefined,
    });
  });

  app.post('/excuses', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const body = excuseSchema.parse(req.body);
    let verdict = body.verdict;
    if (!verdict) {
      const profile = db.get<Row>('SELECT * FROM users WHERE id = ?', userId);
      verdict = judgeExcuse({
        text: body.excuseText,
        nickname: profile?.nickname as string | null,
        favouriteExcuse: profile?.favourite_excuse as string | null,
        heatLevel: profile?.heat_level as string | undefined,
        languageCode: profile?.language_code as string | undefined,
      }).verdict;
    }
    db.run(
      'INSERT INTO excuses (user_id, client_id, package_name, excuse_text, verdict, granted_minutes, created_at) VALUES (?, ?, ?, ?, ?, ?, ?)',
      userId,
      body.clientId ?? null,
      body.packageName ?? null,
      body.excuseText,
      verdict,
      body.grantedMinutes ?? null,
      nowIso(),
    );
    const row = db.get<Row>('SELECT * FROM excuses WHERE user_id = ? ORDER BY id DESC LIMIT 1', userId)!;
    return reply.code(201).send({ excuse: pub(row) });
  });

  app.get('/excuses', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const rows = db.all<Row>(
      'SELECT * FROM excuses WHERE user_id = ? ORDER BY created_at DESC LIMIT 200',
      userId,
    );
    return { excuses: rows.map(pub) };
  });

  app.get('/excuses/weekly', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const q = req.query as Record<string, string | undefined>;
    const date = /^\d{4}-\d{2}-\d{2}$/.test(q.date ?? '') ? q.date! : nowIso().slice(0, 10);
    const { start, endExclusive } = weekRange(date);
    const rows = db.all<Row>(
      'SELECT * FROM excuses WHERE user_id = ? AND created_at >= ? AND created_at < ? ORDER BY created_at DESC',
      userId,
      `${start}T00:00:00.000Z`,
      `${endExclusive}T00:00:00.000Z`,
    );
    return { weekStart: start, weekEndExclusive: endExclusive, excuses: rows.map(pub) };
  });

  // ---------- tasks ----------
  app.post('/tasks', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const b = taskSchema.parse(req.body);
    const now = nowIso();
    db.run(
      'INSERT INTO tasks (user_id, client_id, title, start_minute_of_day, end_minute_of_day, weekdays_mask, enabled, created_at, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)',
      userId,
      b.clientId ?? null,
      b.title,
      b.startMinuteOfDay ?? null,
      b.endMinuteOfDay ?? null,
      b.weekdaysMask ?? 0,
      b.enabled === false ? 0 : 1,
      now,
      now,
    );
    const row = db.get<Row>('SELECT * FROM tasks WHERE user_id = ? ORDER BY id DESC LIMIT 1', userId)!;
    return reply.code(201).send({ task: pub(row) });
  });

  app.get('/tasks', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const rows = db.all<Row>('SELECT * FROM tasks WHERE user_id = ? ORDER BY id', userId);
    return { tasks: rows.map(pub) };
  });

  app.patch('/tasks/:id', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const id = parseId((req.params as { id: string }).id);
    const b = taskSchema.partial().parse(req.body);
    if (id === null) return reply.code(404).send({ error: 'Task not found' });
    const sets: string[] = [];
    const params: unknown[] = [];
    const col: Record<string, string> = {
      clientId: 'client_id',
      title: 'title',
      startMinuteOfDay: 'start_minute_of_day',
      endMinuteOfDay: 'end_minute_of_day',
      weekdaysMask: 'weekdays_mask',
      enabled: 'enabled',
    };
    for (const [k, v] of Object.entries(b)) {
      if (v === undefined) continue;
      sets.push(`${col[k]} = ?`);
      params.push(typeof v === 'boolean' ? (v ? 1 : 0) : v);
    }
    if (sets.length) {
      sets.push('updated_at = ?');
      params.push(nowIso(), id, userId);
      db.run(`UPDATE tasks SET ${sets.join(', ')} WHERE id = ? AND user_id = ?`, ...params);
    }
    const row = db.get<Row>('SELECT * FROM tasks WHERE id = ? AND user_id = ?', id, userId);
    if (!row) return reply.code(404).send({ error: 'Task not found' });
    return { task: pub(row) };
  });

  app.delete('/tasks/:id', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const id = parseId((req.params as { id: string }).id);
    if (id === null) return reply.code(404).send({ error: 'Task not found' });
    db.run('DELETE FROM tasks WHERE id = ? AND user_id = ?', id, userId);
    return { ok: true };
  });

  app.post('/tasks/:id/logs', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const id = parseId((req.params as { id: string }).id);
    const b = z
      .object({
        status: z.enum(['done', 'skip', 'real-reason']),
        reason: z.string().max(500).optional(),
      })
      .parse(req.body);
    const task = id === null ? undefined : db.get('SELECT id FROM tasks WHERE id = ? AND user_id = ?', id, userId);
    if (!task) return reply.code(404).send({ error: 'Task not found' });
    db.run(
      'INSERT INTO task_logs (user_id, task_id, status, reason, created_at) VALUES (?, ?, ?, ?, ?)',
      userId,
      id,
      b.status,
      b.reason ?? null,
      nowIso(),
    );
    const row = db.get<Row>('SELECT * FROM task_logs WHERE user_id = ? ORDER BY id DESC LIMIT 1', userId)!;
    return reply.code(201).send({ log: pub(row) });
  });

  app.get('/tasks/:id/logs', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const id = parseId((req.params as { id: string }).id);
    if (id === null) return reply.code(404).send({ error: 'Task not found' });
    const rows = db.all<Row>(
      'SELECT * FROM task_logs WHERE user_id = ? AND task_id = ? ORDER BY created_at DESC',
      userId,
      id,
    );
    return { logs: rows.map(pub) };
  });

  // ---------- block rules ----------
  app.post('/block-rules', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const b = blockRuleSchema.parse(req.body);
    if (isNeverBlock(b.packageName)) {
      return reply
        .code(400)
        .send({ error: 'NEVER_BLOCK', message: `${b.packageName} can never be blocked` });
    }
    const now = nowIso();
    const existing = db.get<Row>(
      'SELECT id FROM block_rules WHERE user_id = ? AND package_name = ?',
      userId,
      b.packageName,
    );
    if (existing) {
      db.run(
        'UPDATE block_rules SET client_id = COALESCE(?, client_id), app_label = ?, daily_limit_minutes = ?, enabled = ?, updated_at = ? WHERE id = ?',
        b.clientId ?? null,
        b.appLabel ?? null,
        b.dailyLimitMinutes ?? null,
        b.enabled === false ? 0 : 1,
        now,
        existing.id,
      );
    } else {
      db.run(
        'INSERT INTO block_rules (user_id, client_id, package_name, app_label, daily_limit_minutes, enabled, created_at, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
        userId,
        b.clientId ?? null,
        b.packageName,
        b.appLabel ?? null,
        b.dailyLimitMinutes ?? null,
        b.enabled === false ? 0 : 1,
        now,
        now,
      );
    }
    const row = db.get<Row>(
      'SELECT * FROM block_rules WHERE user_id = ? AND package_name = ?',
      userId,
      b.packageName,
    )!;
    return reply.code(201).send({ blockRule: pub(row) });
  });

  app.get('/block-rules', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const rows = db.all<Row>('SELECT * FROM block_rules WHERE user_id = ? ORDER BY id', userId);
    return { blockRules: rows.map(pub) };
  });

  app.patch('/block-rules/:id', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const id = parseId((req.params as { id: string }).id);
    const b = blockRuleSchema.partial().parse(req.body);
    if (id === null) return reply.code(404).send({ error: 'Block rule not found' });
    if (b.packageName && isNeverBlock(b.packageName)) {
      return reply
        .code(400)
        .send({ error: 'NEVER_BLOCK', message: `${b.packageName} can never be blocked` });
    }
    const sets: string[] = [];
    const params: unknown[] = [];
    const col: Record<string, string> = {
      clientId: 'client_id',
      packageName: 'package_name',
      appLabel: 'app_label',
      dailyLimitMinutes: 'daily_limit_minutes',
      enabled: 'enabled',
    };
    for (const [k, v] of Object.entries(b)) {
      if (v === undefined) continue;
      sets.push(`${col[k]} = ?`);
      params.push(typeof v === 'boolean' ? (v ? 1 : 0) : v);
    }
    if (sets.length) {
      sets.push('updated_at = ?');
      params.push(nowIso(), id, userId);
      db.run(`UPDATE block_rules SET ${sets.join(', ')} WHERE id = ? AND user_id = ?`, ...params);
    }
    const row = db.get<Row>('SELECT * FROM block_rules WHERE id = ? AND user_id = ?', id, userId);
    if (!row) return reply.code(404).send({ error: 'Block rule not found' });
    return { blockRule: pub(row) };
  });

  app.delete('/block-rules/:id', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const id = parseId((req.params as { id: string }).id);
    if (id === null) return reply.code(404).send({ error: 'Block rule not found' });
    db.run('DELETE FROM block_rules WHERE id = ? AND user_id = ?', id, userId);
    return { ok: true };
  });

  // ---------- usage ----------
  app.post('/usage/snapshots', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const b = z.object({ snapshots: z.array(usageSnapshotSchema).min(1).max(500) }).parse(req.body);
    const now = nowIso();
    for (const s of b.snapshots) {
      db.run(
        `INSERT INTO usage_snapshots (user_id, package_name, usage_date, usage_minutes, captured_at)
         VALUES (?, ?, ?, ?, ?)
         ON CONFLICT(user_id, package_name, usage_date)
         DO UPDATE SET usage_minutes = excluded.usage_minutes, captured_at = excluded.captured_at`,
        userId,
        s.packageName,
        s.usageDate,
        s.usageMinutes,
        now,
      );
    }
    return reply.code(201).send({ saved: b.snapshots.length });
  });

  app.get('/usage', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const q = req.query as Record<string, string | undefined>;
    const date = /^\d{4}-\d{2}-\d{2}$/.test(q.date ?? '') ? q.date! : nowIso().slice(0, 10);
    const rows = db.all<Row>(
      'SELECT * FROM usage_snapshots WHERE user_id = ? AND usage_date = ? ORDER BY usage_minutes DESC',
      userId,
      date,
    );
    return { date, usage: rows.map(pub) };
  });

  app.get('/usage/weekly', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const q = req.query as Record<string, string | undefined>;
    const end = /^\d{4}-\d{2}-\d{2}$/.test(q.date ?? '') ? q.date! : nowIso().slice(0, 10);
    const endDate = new Date(`${end}T00:00:00Z`);
    const startDate = new Date(endDate);
    startDate.setUTCDate(endDate.getUTCDate() - 6);
    const start = startDate.toISOString().slice(0, 10);
    const rows = db.all<Row>(
      'SELECT * FROM usage_snapshots WHERE user_id = ? AND usage_date >= ? AND usage_date <= ? ORDER BY usage_date, usage_minutes DESC',
      userId,
      start,
      end,
    );
    return { start, end, usage: rows.map(pub) };
  });

  // ---------- streaks ----------
  app.post('/streak-events', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const b = z
      .object({
        clientId: z.string().max(100).optional(),
        type: z.string().min(1).max(50),
        note: z.string().max(500).optional(),
        createdAt: z.string().max(50).optional(),
      })
      .parse(req.body);
    db.run(
      'INSERT INTO streak_events (user_id, client_id, type, note, created_at) VALUES (?, ?, ?, ?, ?)',
      userId,
      b.clientId ?? null,
      b.type,
      b.note ?? null,
      b.createdAt ?? nowIso(),
    );
    const row = db.get<Row>('SELECT * FROM streak_events WHERE user_id = ? ORDER BY id DESC LIMIT 1', userId)!;
    return reply.code(201).send({ streakEvent: pub(row) });
  });

  app.get('/me/streaks', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const counts = db.all<Row>(
      'SELECT type, COUNT(*) AS n FROM streak_events WHERE user_id = ? GROUP BY type',
      userId,
    ) as { type: string; n: number }[];
    const recent = db.all<Row>(
      'SELECT * FROM streak_events WHERE user_id = ? ORDER BY created_at DESC LIMIT 10',
      userId,
    );
    const byType: Record<string, number> = {};
    for (const c of counts) byType[c.type] = Number(c.n);
    return {
      kept: byType['kept'] ?? 0,
      broken: byType['broken'] ?? 0,
      openAnyway: byType['open-anyway'] ?? 0,
      total: Object.values(byType).reduce((a, b) => a + b, 0),
      recent: recent.map(pub),
    };
  });

  // ---------- sync (offline-first app pushes/pulls; dedupe by clientId) ----------
  app.post('/sync/push', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const b = z
      .object({
        tasks: z.array(taskSchema).max(500).optional(),
        blockRules: z.array(blockRuleSchema).max(500).optional(),
        excuses: z.array(excuseSchema).max(500).optional(),
        streakEvents: z
          .array(
            z.object({
              clientId: z.string().max(100).optional(),
              type: z.string().min(1).max(50),
              note: z.string().max(500).nullable().optional(),
              createdAt: z.string().max(50).optional(),
            }),
          )
          .max(1000)
          .optional(),
        usageSnapshots: z.array(usageSnapshotSchema).max(1000).optional(),
      })
      .parse(req.body);

    const now = nowIso();
    const rejected: { packageName: string; reason: string }[] = [];
    const pushed = { tasks: 0, blockRules: 0, excuses: 0, streakEvents: 0, usageSnapshots: 0 };

    const upsertTask = (clientId: string | null, sqlNew: string, paramsNew: unknown[], sqlUpd: string, paramsUpd: unknown[]) => {
      const existing =
        clientId !== null
          ? db.get<Row>('SELECT id FROM tasks WHERE user_id = ? AND client_id = ?', userId, clientId)
          : undefined;
      if (existing) db.run(sqlUpd, ...paramsUpd);
      else db.run(sqlNew, ...paramsNew);
    };

    for (const t of b.tasks ?? []) {
      upsertTask(
        t.clientId ?? null,
        'INSERT INTO tasks (user_id, client_id, title, start_minute_of_day, end_minute_of_day, weekdays_mask, enabled, created_at, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)',
        [userId, t.clientId ?? null, t.title, t.startMinuteOfDay ?? null, t.endMinuteOfDay ?? null, t.weekdaysMask ?? 0, t.enabled === false ? 0 : 1, now, now],
        'UPDATE tasks SET title = ?, start_minute_of_day = ?, end_minute_of_day = ?, weekdays_mask = ?, enabled = ?, updated_at = ? WHERE user_id = ? AND client_id = ?',
        [t.title, t.startMinuteOfDay ?? null, t.endMinuteOfDay ?? null, t.weekdaysMask ?? 0, t.enabled === false ? 0 : 1, now, userId, t.clientId],
      );
      pushed.tasks++;
    }

    for (const r of b.blockRules ?? []) {
      if (isNeverBlock(r.packageName)) {
        rejected.push({ packageName: r.packageName, reason: 'NEVER_BLOCK' });
        continue;
      }
      const existing = db.get<Row>(
        'SELECT id FROM block_rules WHERE user_id = ? AND package_name = ?',
        userId,
        r.packageName,
      );
      if (existing) {
        db.run(
          'UPDATE block_rules SET client_id = COALESCE(?, client_id), app_label = ?, daily_limit_minutes = ?, enabled = ?, updated_at = ? WHERE id = ?',
          r.clientId ?? null,
          r.appLabel ?? null,
          r.dailyLimitMinutes ?? null,
          r.enabled === false ? 0 : 1,
          now,
          existing.id,
        );
      } else {
        db.run(
          'INSERT INTO block_rules (user_id, client_id, package_name, app_label, daily_limit_minutes, enabled, created_at, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
          userId,
          r.clientId ?? null,
          r.packageName,
          r.appLabel ?? null,
          r.dailyLimitMinutes ?? null,
          r.enabled === false ? 0 : 1,
          now,
          now,
        );
      }
      pushed.blockRules++;
    }

    const insertIgnore = (
      sql: string,
      params: unknown[],
      counter: (n: number) => void,
    ) => {
      try {
        db.run(sql, ...params);
        counter(1);
      } catch {
        // UNIQUE(client_id) duplicate from a previous push: idempotent skip.
      }
    };

    for (const e of b.excuses ?? []) {
      insertIgnore(
        'INSERT INTO excuses (user_id, client_id, package_name, excuse_text, verdict, granted_minutes, created_at) VALUES (?, ?, ?, ?, ?, ?, ?)',
        [userId, e.clientId ?? null, e.packageName ?? null, e.excuseText, e.verdict ?? 'weak', e.grantedMinutes ?? null, now],
        () => pushed.excuses++,
      );
    }
    for (const s of b.streakEvents ?? []) {
      insertIgnore(
        'INSERT INTO streak_events (user_id, client_id, type, note, created_at) VALUES (?, ?, ?, ?, ?)',
        [userId, s.clientId ?? null, s.type, s.note ?? null, s.createdAt ?? now],
        () => pushed.streakEvents++,
      );
    }
    for (const u of b.usageSnapshots ?? []) {
      db.run(
        `INSERT INTO usage_snapshots (user_id, package_name, usage_date, usage_minutes, captured_at)
         VALUES (?, ?, ?, ?, ?)
         ON CONFLICT(user_id, package_name, usage_date)
         DO UPDATE SET usage_minutes = excluded.usage_minutes, captured_at = excluded.captured_at`,
        userId,
        u.packageName,
        u.usageDate,
        u.usageMinutes,
        now,
      );
      pushed.usageSnapshots++;
    }

    return { pushed, rejected, serverTime: now };
  });

  app.get('/sync/pull', async (req, reply) => {
    const userId = requireAuth(req, reply);
    if (userId === null) return;
    const q = req.query as Record<string, string | undefined>;
    const since = q.since && !Number.isNaN(Date.parse(q.since)) ? q.since : '1970-01-01T00:00:00.000Z';
    const sel = (sql: string, ...params: unknown[]) =>
      db.all<Row>(sql, ...params).map(pub);
    return {
      serverTime: nowIso(),
      tasks: sel('SELECT * FROM tasks WHERE user_id = ? AND updated_at > ?', userId, since),
      blockRules: sel('SELECT * FROM block_rules WHERE user_id = ? AND updated_at > ?', userId, since),
      excuses: sel('SELECT * FROM excuses WHERE user_id = ? AND created_at > ?', userId, since),
      streakEvents: sel('SELECT * FROM streak_events WHERE user_id = ? AND created_at > ?', userId, since),
      usageSnapshots: sel('SELECT * FROM usage_snapshots WHERE user_id = ? AND captured_at > ?', userId, since),
      taskLogs: sel('SELECT * FROM task_logs WHERE user_id = ? AND created_at > ?', userId, since),
    };
  });

  app.addHook('onClose', async () => db.close());
  return app;
}

export type App = ReturnType<typeof buildApp>;
