import { DatabaseSync } from 'node:sqlite';
import { mkdirSync } from 'node:fs';
import { dirname } from 'node:path';

export type Row = Record<string, unknown>;

export interface Db {
  run(sql: string, ...params: unknown[]): void;
  get<T = Row>(sql: string, ...params: unknown[]): T | undefined;
  all<T = Row>(sql: string, ...params: unknown[]): T[];
  close(): void;
}

/**
 * SQLite via Node's built-in node:sqlite (Node >= 22). Schema mirrors the
 * Flutter Drift tables (users/tasks/block_rules/excuses/streak_events/
 * usage_snapshots) plus auth and task_logs, with a client_id sync key so
 * the offline-first app can push/pull without id collisions.
 */
export function openDb(path: string): Db {
  if (path !== ':memory:') {
    mkdirSync(dirname(path) || '.', { recursive: true });
  }
  const db = new DatabaseSync(path);
  db.exec('PRAGMA foreign_keys = ON');
  db.exec(SCHEMA);
  return {
    run(sql, ...params) {
      db.prepare(sql).run(...(params as never[]));
    },
    get(sql, ...params) {
      return db.prepare(sql).get(...(params as never[])) as never;
    },
    all(sql, ...params) {
      return db.prepare(sql).all(...(params as never[])) as never;
    },
    close() {
      db.close();
    },
  };
}

const SCHEMA = `
CREATE TABLE IF NOT EXISTS users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  email TEXT NOT NULL UNIQUE,
  password_hash TEXT NOT NULL,
  nickname TEXT,
  goal TEXT,
  favourite_excuse TEXT,
  heat_level TEXT,
  language_code TEXT,
  is_adult_confirmed INTEGER,
  created_at TEXT NOT NULL,
  updated_at TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS tasks (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  client_id TEXT,
  title TEXT NOT NULL,
  start_minute_of_day INTEGER,
  end_minute_of_day INTEGER,
  weekdays_mask INTEGER NOT NULL DEFAULT 0,
  enabled INTEGER NOT NULL DEFAULT 1,
  created_at TEXT NOT NULL,
  updated_at TEXT NOT NULL,
  UNIQUE(user_id, client_id)
);
CREATE TABLE IF NOT EXISTS task_logs (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  task_id INTEGER NOT NULL REFERENCES tasks(id) ON DELETE CASCADE,
  status TEXT NOT NULL,
  reason TEXT,
  created_at TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS block_rules (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  client_id TEXT,
  package_name TEXT NOT NULL,
  app_label TEXT,
  daily_limit_minutes INTEGER,
  enabled INTEGER NOT NULL DEFAULT 1,
  created_at TEXT NOT NULL,
  updated_at TEXT NOT NULL,
  UNIQUE(user_id, client_id)
);
CREATE TABLE IF NOT EXISTS excuses (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  client_id TEXT,
  package_name TEXT,
  excuse_text TEXT NOT NULL,
  verdict TEXT NOT NULL,
  granted_minutes INTEGER,
  created_at TEXT NOT NULL,
  UNIQUE(user_id, client_id)
);
CREATE TABLE IF NOT EXISTS streak_events (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  client_id TEXT,
  type TEXT NOT NULL,
  note TEXT,
  created_at TEXT NOT NULL,
  UNIQUE(user_id, client_id)
);
CREATE TABLE IF NOT EXISTS usage_snapshots (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  package_name TEXT NOT NULL,
  usage_date TEXT NOT NULL,
  usage_minutes INTEGER NOT NULL DEFAULT 0,
  captured_at TEXT NOT NULL,
  UNIQUE(user_id, package_name, usage_date)
);
`;

export function nowIso(): string {
  return new Date().toISOString();
}

/** snake_case row -> camelCase API object (nulls preserved). */
export function toCamel(row: Row): Record<string, unknown> {
  const out: Record<string, unknown> = {};
  for (const [k, v] of Object.entries(row)) {
    const camel = k.replace(/_([a-z])/g, (_, c: string) => c.toUpperCase());
    out[camel] = v;
  }
  return out;
}
