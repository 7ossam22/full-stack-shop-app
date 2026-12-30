import { z } from "zod";

const EnvSchema = z.object({
  NODE_ENV: z
    .enum(["development", "test", "production"])
    .default("development"),
  PORT: z.coerce
    .number({ error: "must be a port number, such as 3000" })
    .int()
    .min(1)
    .max(65535),
  LOG_LEVEL: z
    .enum(["fatal", "error", "warn", "info", "debug", "trace"])
    .default("info"),
  PUBLIC_URL: z.url({
    protocol: /^https?$/,
    error: "must be the API's address, such as http://localhost:8000",
  }),
});

export type Config = z.infer<typeof EnvSchema>;

export function loadConfig(source: NodeJS.ProcessEnv = process.env): Config {
  const result = EnvSchema.safeParse(source);
  if (!result.success) {
    throw new Error(
      `Invalid settings in .env:\n${z.prettifyError(result.error)}`,
    );
  }
  return result.data;
}
