import { Router } from "express";
import type { ProductsController } from "./product.controller.ts";

export function productRoutes(controller: ProductsController): Router {
  const router = Router();

  router.get("/", controller.getAllProducts);
  router.get("/:id", controller.getProduct);

  return router;
}
