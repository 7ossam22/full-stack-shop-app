import type { RequestHandler } from "express";
import type { CategoriesService } from "./categories.service.ts";

export class CategoriesController {
  private readonly service: CategoriesService;
  constructor(service: CategoriesService) {
    this.service = service;
  }

  getAllCategories: RequestHandler = async (req, res) => {
    const result = await this.service.getAllCategories();
    res.json(result);
  };
}
