# Repository Instructions for Codex

Follow these instructions when working in this repository.

## Runtime and Tooling

Default to Bun instead of Node.js, npm, yarn, pnpm, or Vite.

- Use `bun <file>` instead of `node <file>` or `ts-node <file>`.
- Use `bun test` instead of `jest` or `vitest`.
- Use `bun build <file.html|file.ts|file.css>` instead of `webpack` or `esbuild`.
- Use `bun install` instead of `npm install`, `yarn install`, or `pnpm install`.
- Use `bun run <script>` instead of `npm run <script>`, `yarn run <script>`, or `pnpm run <script>`.
- Use `bunx <package> <command>` instead of `npx <package> <command>`.
- Bun automatically loads `.env`, so do not add `dotenv`.

## Bun APIs

- Prefer `Bun.serve()` for HTTP servers, WebSockets, HTTPS, and routes. Do not introduce `express`.
- Prefer `bun:sqlite` for SQLite. Do not introduce `better-sqlite3`.
- Prefer `Bun.redis` for Redis. Do not introduce `ioredis`.
- Prefer `Bun.sql` for Postgres. Do not introduce `pg` or `postgres.js`.
- Use the built-in `WebSocket`. Do not introduce `ws`.
- Prefer `Bun.file` over `node:fs` `readFile` and `writeFile` helpers.
- Prefer `Bun.$` for shell commands instead of `execa`.

## Testing

Use `bun test` for tests.

```ts
import { expect, test } from "bun:test";

test("hello world", () => {
  expect(1).toBe(1);
});
```

## Frontend

Use HTML imports with `Bun.serve()` when frontend code is needed. Avoid adding Vite.

HTML files can import `.tsx`, `.jsx`, or `.js` files directly, and Bun's bundler will transpile and bundle them. CSS files can be imported directly from frontend entrypoints or referenced with `<link>` tags.

Example server:

```ts
import index from "./index.html";

Bun.serve({
  routes: {
    "/": index,
    "/api/users/:id": {
      GET: (req) => {
        return new Response(JSON.stringify({ id: req.params.id }));
      },
    },
  },
  websocket: {
    open: (ws) => {
      ws.send("Hello, world!");
    },
    message: (ws, message) => {
      ws.send(message);
    },
    close: () => {
      // Handle close when needed.
    },
  },
  development: {
    hmr: true,
    console: true,
  },
});
```

Example HTML entrypoint:

```html
<html>
  <body>
    <h1>Hello, world!</h1>
    <script type="module" src="./frontend.tsx"></script>
  </body>
</html>
```

Example React entrypoint:

```tsx
import React from "react";
import { createRoot } from "react-dom/client";

import "./index.css";

const root = createRoot(document.body);

function Frontend() {
  return <h1>Hello, world!</h1>;
}

root.render(<Frontend />);
```

Run the server with:

```sh
bun --hot ./index.ts
```

For Bun API details, prefer the local Bun type documentation under `node_modules/bun-types/docs/**/*.mdx` when available.
