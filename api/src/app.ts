import express, { type Express } from "express";
import { pinoHttp } from "pino-http";
import type { Logger } from "./shared/logger.ts";
import { errorHandler, notFound } from "./shared/error-handler.ts";

// everything the app needs from outside (stage 2 adds the controllers)
export type AppDeps = {
  logger: Logger;
};

// builds the app, never listens: tests can use it without a port
export function createApp({ logger }: AppDeps): Express {
  const app = express();

  app.disable("x-powered-by"); // don't tell strangers it's Express
  app.use(pinoHttp({ logger })); // one log line per request, with an id

  // "are you alive?" for hosting platforms and monitors
  app.get("/health", (_req, res) => {
    res.json({ ok: true });
  });

  // order matters: routes, then the 404, then the error handler last
  app.use(notFound);
  app.use(errorHandler(logger));

  return app;
}
