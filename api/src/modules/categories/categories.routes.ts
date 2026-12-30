import { Router } from "express";
import type { CategoriesController } from "./categories.controller.ts";

export function categoriesRoute(controller: CategoriesController): Router {
  const router = Router();
  router.get("/", controller.getAllCategories);

  return router;
}
