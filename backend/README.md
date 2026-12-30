# Seriously? backend

Backend only (the Flutter app is untouched). Node 22+ / TypeScript /
Fastify / Zod / JWT + bcrypt, SQLite via Node's built-in `node:sqlite`
(no native deps, no Docker needed). The SQLite schema mirrors the app's
Drift tables, so moving to Postgres later is a datasource swap.

**Defaults chosen** (clarifying question was interrupted): auth + sync +
rule-based excuse judge in one pass. The AI judge (post-v1 in
`../plan.md`) can replace `judgeExcuse` in `src/excuseJudge.ts` behind
the same response shape.

> Privacy note from the app plan: on-device usage data was designed to
> never leave the phone. These sync/usage endpoints exist because a
> backend was requested — only call them if/when the app adopts sync,
> and keep that behaviour opt-in and disclosed.

## Run

```powershell
cd backend
npm install
npm test          # node:test via Fastify inject, in-memory SQLite
npm run dev       # tsx watch on http://localhost:3000
# or: npm run build && npm start
```

Env (see `.env.example`): `PORT` (3000), `HOST` (0.0.0.0),
`JWT_SECRET` (required in production), `DATABASE_PATH`
(`./data/seriously.db`).

## Endpoints

| Method & path | Auth | What |
|---|---|---|
| `GET /health` | – | `{ok, service, time}` |
| `POST /auth/register` `{email,password,nickname?}` | – | 201 `{token,user}` · 409 duplicate |
| `POST /auth/login` `{email,password}` | – | `{token,user}` · 401 invalid |
| `GET /me` | Bearer | profile (no password hash) |
| `PUT /me/profile` | Bearer | `{nickname,goal,favouriteExcuse,heatLevel,languageCode,isAdultConfirmed}` (any subset) |
| `GET /roasts?trigger=limit\|task\|weak-excuse&heat=mild\|spicy&language=en\|ta\|tanglish&nickname&appLabel&favouriteExcuse&excuseText` | – | `{roast}` |
| `POST /excuses/judge` `{excuseText,packageName?}` | optional | rule judge: `good` → options `[5,10,15]`; `weak` → roast + 1 retry + `openAnywayAfterSeconds:10`; self-harm → `roast:null`, unblock + Tele-MANAS 14416 |
| `POST /excuses` / `GET /excuses` | Bearer | save/list excuses (verdict auto-judged if omitted) |
| `GET /excuses/weekly?date=YYYY-MM-DD` | Bearer | Hall of Excuses week (Mon–Sun containing date) |
| `POST/GET/PATCH/DELETE /tasks`, `POST/GET /tasks/:id/logs` | Bearer | scheduler sync; log status `done\|skip\|real-reason` |
| `POST/GET/PATCH/DELETE /block-rules` | Bearer | per-app limits; **400 `NEVER_BLOCK`** for phone/SMS/emergency/maps/payment/Settings (same list as app) |
| `POST /usage/snapshots`, `GET /usage?date=`, `GET /usage/weekly?date=` | Bearer | per-app daily minutes, upsert by (app, date) |
| `POST /streak-events`, `GET /me/streaks` | Bearer | kept/broken/open-anyway counts + recent |
| `POST /sync/push`, `GET /sync/pull?since=<ISO>` | Bearer | bulk upsert deduped by `clientId`; pull returns rows newer than `since` + `serverTime`. Never-block rules are rejected per-item in `rejected[]`, the rest still sync. |

Auth: `Authorization: Bearer <token>` (30-day JWT).

## Quick smoke test

```powershell
Invoke-RestMethod -Method Post -Uri http://localhost:3000/auth/register -ContentType application/json -Body '{"email":"a@test.dev","password":"secret1","nickname":"Tester"}'
# copy the returned token, then (PowerShell):
$h = @{ Authorization = "Bearer <token>" }
Invoke-RestMethod -Headers $h -Uri http://localhost:3000/me
Invoke-RestMethod -Method Post -Headers $h -Uri http://localhost:3000/excuses/judge -ContentType application/json -Body '{"excuseText":"just checking"}'
```

Layout: `src/server.ts` entrypoint · `src/app.ts` routes ·
`src/db.ts` SQLite schema · `src/auth.ts` · `src/excuseJudge.ts` +
`src/roasts.ts` rules/templates · `src/neverBlock.ts` safety list.
