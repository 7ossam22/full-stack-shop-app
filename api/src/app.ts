import express, { type Express } from "express";
import { pinoHttp } from "pino-http";
import type { Logger } from "./shared/logger.ts";
import { errorHandler, notFound } from "./shared/error-handler.ts";
import type { ProductsController } from "./modules/products/product.controller.ts";
import { productRoutes } from "./modules/products/product.routes.ts";

export type AppDeps = {
  logger: Logger;
  productsController: ProductsController;
};

export function createApp({ logger, productsController }: AppDeps): Express {
  const app = express();

  app.disable("x-powered-by"); // don't tell strangers it's Express
  app.use(pinoHttp({ logger })); // one log line per request, with an id
  app.use(express.json());
  app.get("/health", (_req, res) => {
    res.json({ ok: true });
  });
  //Routes
  app.use("/api/products", productRoutes(productsController));
  app.use(notFound);
  app.use(errorHandler(logger));

  return app;
}
