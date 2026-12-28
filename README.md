# Shop

A small online shop, built to learn back-end engineering properly: a Flutter app and the Express API behind it.

## What's inside

| Folder | What it is | Built with |
|---|---|---|
| [`app/`](app/) | The front end: categories and their products | Flutter, cubits, dependency injection with stub and real providers |
| [`api/`](api/) | The back end: products, sign-in and a cart | Node 26, Express 5, strict TypeScript, Zod, Pino |

## Run the API

```bash
cd api
nvm use                 # Node 26, from .nvmrc
npm install
cp .env.example .env
npm run dev             # http://localhost:3000
```

Check it's alive: `curl -i localhost:3000/health` answers `200 {"ok":true}`.

| Script | What it does |
|---|---|
| `npm run dev` | Runs `src/server.ts` with tsx in watch mode, with readable logs |
| `npm run build` | Compiles TypeScript to `dist/` |
| `npm start` | Runs the build |
| `npm run typecheck` | Checks the types without building |

### Settings (`api/.env`)

Checked with Zod at start-up: a missing or wrong setting stops the server with a clear message.

| Name | Default | Meaning |
|---|---|---|
| `NODE_ENV` | `development` | `development`, `test` or `production` |
| `PORT` | none (required) | The port the API listens on |
| `LOG_LEVEL` | `info` | `fatal`, `error`, `warn`, `info`, `debug` or `trace` |

## Run the app

```bash
cd app
flutter run -d chrome   # sample data, no API needed
flutter run -d chrome \
  --dart-define=USE_STUB=false \
  --dart-define=API_URL=http://localhost:3000/api/   # against the API
```

More in [app/README.md](app/README.md).

## How the API is built

- **By feature:** each feature has its own folder, and inside it the request goes routes → controller → service → repository.
- **Dependencies by hand:** everything is wired in one composition root, with no container library.
- **Checked at the edge:** Zod validates settings and requests before they reach the logic.
- **One error handler:** an `AppError` becomes a JSON answer with the right status; anything unknown becomes a 500.
- **`createApp()` never listens:** tests use the app without opening a port; `server.ts` starts it.

## Endpoints so far

| Method | Path | Answer |
|---|---|---|
| `GET` | `/health` | `200 {"ok": true}` |
| any | any other path | `404`, as JSON |

## Roadmap

- [x] **1. Skeleton:** settings, logging, `/health`, JSON 404, one error handler
- [ ] **2. Products:** the database, a first migration and seed, listing, search and one product
- [ ] **3. Sign-in:** register, log in, log out, who am I
- [ ] **4. Cart:** add, change, remove, total
- [ ] **5. Hardening:** clean shutdown, request ids, every error path tested

Then the cart is rebuilt in NestJS to compare the two, and the Flutter app's real providers call this API.
