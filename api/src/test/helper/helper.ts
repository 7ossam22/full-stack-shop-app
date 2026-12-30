import type { Express } from "express";
import { createApp } from "../../app.ts";
import { loadConfig } from "../../config/env.ts";
import { buildDependencies } from "../../di.ts";

export function buildTestApp(): Express {
  const config = loadConfig({
    NODE_ENV: "test",
    PORT: "8000",
    LOG_LEVEL: "error",
  });
  return createApp(buildDependencies(config));
}
