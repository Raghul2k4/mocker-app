import { after, before, test } from 'node:test';
import assert from 'node:assert/strict';
import { buildApp, type App } from '../src/app.js';

let app: App;
let token = '';

before(async () => {
  app = buildApp({ dbPath: ':memory:' });
  await app.ready();
});

after(async () => {
  await app.close();
});

function auth() {
  return { authorization: `Bearer ${token}` };
}

test('GET /health', async () => {
  const res = await app.inject({ method: 'GET', url: '/health' });
  assert.equal(res.statusCode, 200);
  assert.equal(res.json().ok, true);
});

test('register, duplicate rejected, login works/wrong password fails', async () => {
  const reg = await app.inject({
    method: 'POST',
    url: '/auth/register',
    payload: { email: 'a@test.dev', password: 'secret1', nickname: 'Tester' },
  });
  assert.equal(reg.statusCode, 201);
  token = reg.json().token;
  assert.ok(token);

  const dup = await app.inject({
    method: 'POST',
    url: '/auth/register',
    payload: { email: 'a@test.dev', password: 'secret1' },
  });
  assert.equal(dup.statusCode, 409);

  const wrong = await app.inject({
    method: 'POST',
    url: '/auth/login',
    payload: { email: 'a@test.dev', password: 'nope-nope' },
  });
  assert.equal(wrong.statusCode, 401);

  const login = await app.inject({
    method: 'POST',
    url: '/auth/login',
    payload: { email: 'a@test.dev', password: 'secret1' },
  });
  assert.equal(login.statusCode, 200);
  assert.ok(login.json().token);
});

test('profile: unauthenticated 401, then PUT/GET round-trip', async () => {
  const no = await app.inject({ method: 'GET', url: '/me' });
  assert.equal(no.statusCode, 401);

  const put = await app.inject({
    method: 'PUT',
    url: '/me/profile',
    headers: auth(),
    payload: {
      goal: 'Study more',
      heatLevel: 'mild',
      languageCode: 'tanglish',
      favouriteExcuse: 'just checking',
      isAdultConfirmed: true,
    },
  });
  assert.equal(put.statusCode, 200);
  assert.equal(put.json().user.goal, 'Study more');
  assert.equal(put.json().user.isAdultConfirmed, true);
  assert.equal(put.json().user.passwordHash, undefined);
});

test('block-rules: NEVER_BLOCK rejected, normal app accepted', async () => {
  const bad = await app.inject({
    method: 'POST',
    url: '/block-rules',
    headers: auth(),
    payload: { packageName: 'com.android.settings', appLabel: 'Settings' },
  });
  assert.equal(bad.statusCode, 400);
  assert.equal(bad.json().error, 'NEVER_BLOCK');

  const ok = await app.inject({
    method: 'POST',
    url: '/block-rules',
    headers: auth(),
    payload: {
      packageName: 'com.instagram.android',
      appLabel: 'Instagram',
      dailyLimitMinutes: 30,
    },
  });
  assert.equal(ok.statusCode, 201);
  assert.equal(ok.json().blockRule.packageName, 'com.instagram.android');
});

test('tasks: create, log done, list logs', async () => {
  const created = await app.inject({
    method: 'POST',
    url: '/tasks',
    headers: auth(),
    payload: { title: 'Study', startMinuteOfDay: 600, weekdaysMask: 31 },
  });
  assert.equal(created.statusCode, 201);
  const id = created.json().task.id;

  const log = await app.inject({
    method: 'POST',
    url: `/tasks/${id}/logs`,
    headers: auth(),
    payload: { status: 'done' },
  });
  assert.equal(log.statusCode, 201);

  const logs = await app.inject({
    method: 'GET',
    url: `/tasks/${id}/logs`,
    headers: auth(),
  });
  assert.equal(logs.json().logs.length, 1);
  assert.equal(logs.json().logs[0].status, 'done');
});

test('excuse judge: good / weak / self-harm safety path', async () => {
  const good = await app.inject({
    method: 'POST',
    url: '/excuses/judge',
    headers: auth(),
    payload: { excuseText: 'Need OTP for bank login' },
  });
  assert.equal(good.json().verdict, 'good');
  assert.deepEqual(good.json().grantedMinutesOptions, [5, 10, 15]);

  const weak = await app.inject({
    method: 'POST',
    url: '/excuses/judge',
    headers: auth(),
    payload: { excuseText: 'just checking' },
  });
  assert.equal(weak.json().verdict, 'weak');
  assert.equal(weak.json().retryAllowed, true);
  assert.equal(weak.json().openAnywayAfterSeconds, 10);
  assert.ok(weak.json().roast.length > 0);

  const harm = await app.inject({
    method: 'POST',
    url: '/excuses/judge',
    headers: auth(),
    payload: { excuseText: 'i want to die' },
  });
  assert.equal(harm.json().verdict, 'self-harm');
  assert.equal(harm.json().roast, null);
  assert.equal(harm.json().action, 'unblock-show-resources');
  assert.deepEqual(harm.json().resources, [{ name: 'Tele-MANAS', phone: '14416' }]);
});

test('excuses save + weekly hall of excuses', async () => {
  const saved = await app.inject({
    method: 'POST',
    url: '/excuses',
    headers: auth(),
    payload: { excuseText: 'Need OTP for bank login', grantedMinutes: 10 },
  });
  assert.equal(saved.statusCode, 201);
  assert.equal(saved.json().excuse.verdict, 'good');

  const today = new Date().toISOString().slice(0, 10);
  const weekly = await app.inject({
    method: 'GET',
    url: `/excuses/weekly?date=${today}`,
    headers: auth(),
  });
  assert.equal(weekly.statusCode, 200);
  assert.ok(weekly.json().excuses.length >= 1);
  assert.ok(weekly.json().weekStart <= today);
});

test('usage snapshots upsert + weekly', async () => {
  const today = new Date().toISOString().slice(0, 10);
  const post = await app.inject({
    method: 'POST',
    url: '/usage/snapshots',
    headers: auth(),
    payload: {
      snapshots: [
        { packageName: 'com.instagram.android', usageDate: today, usageMinutes: 42 },
        { packageName: 'com.instagram.android', usageDate: today, usageMinutes: 50 },
      ],
    },
  });
  assert.equal(post.statusCode, 201);

  const get = await app.inject({
    method: 'GET',
    url: `/usage?date=${today}`,
    headers: auth(),
  });
  assert.equal(get.json().usage.length, 1);
  assert.equal(get.json().usage[0].usageMinutes, 50);
});

test('sync push/pull with never-block rejection', async () => {
  const push = await app.inject({
    method: 'POST',
    url: '/sync/push',
    headers: auth(),
    payload: {
      tasks: [{ clientId: 'local-task-1', title: 'Synced task' }],
      blockRules: [
        { clientId: 'local-rule-1', packageName: 'com.google.android.youtube', appLabel: 'YouTube' },
        { clientId: 'local-rule-2', packageName: 'com.android.settings', appLabel: 'Settings' },
      ],
    },
  });
  assert.equal(push.statusCode, 200);
  assert.equal(push.json().pushed.tasks, 1);
  assert.equal(push.json().pushed.blockRules, 1);
  assert.equal(push.json().rejected.length, 1);
  assert.equal(push.json().rejected[0].reason, 'NEVER_BLOCK');

  const pull = await app.inject({ method: 'GET', url: '/sync/pull', headers: auth() });
  assert.ok(pull.json().tasks.some((t: { title: string }) => t.title === 'Synced task'));
  assert.ok(
    pull.json().blockRules.some(
      (r: { packageName: string }) => r.packageName === 'com.google.android.youtube',
    ),
  );
});
