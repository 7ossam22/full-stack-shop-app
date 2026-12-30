import express, { type Express } from "express";
import { pinoHttp } from "pino-http";
import type { Logger } from "./shared/logger.ts";
import { errorHandler, notFound } from "./shared/error-handler.ts";
import type { ProductsController } from "./modules/products/product.controller.ts";
import { productRoutes } from "./modules/products/product.routes.ts";
import { CategoriesController } from "./modules/categories/categories.controller.ts";
import { categoriesRoute } from "./modules/categories/categories.routes.ts";
import cors from "cors";
import path from "node:path";
export type AppDeps = {
  logger: Logger;
  productsController: ProductsController;
  categoriesController: CategoriesController;
};

export function createApp(dep: AppDeps): Express {
  const app = express();

  app.disable("x-powered-by"); // don't tell strangers it's Express
  app.use(pinoHttp({ logger: dep.logger })); // one log line per request, with an id
  app.use(express.json());
  app.use(cors());
  app.use(
    "/images",
    express.static(path.join(import.meta.dirname, "..", "public", "images")),
  );
  app.get("/health", (_req, res) => {
    res.json({ ok: true });
  });
  //Routes
  app.use("/api/products", productRoutes(dep.productsController));
  app.use("/api/categories", categoriesRoute(dep.categoriesController));
  app.use(notFound);
  app.use(errorHandler(dep.logger));

  return app;
}
