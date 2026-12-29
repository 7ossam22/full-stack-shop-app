import type { RequestHandler } from "express";
import type { ProductsService } from "./product.service.ts";

export class ProductsController {
  private readonly service: ProductsService;

  constructor(service: ProductsService) {
    this.service = service;
  }

  // GET /products?categoryId=electronics
  getAllProducts: RequestHandler = async (req, res) => {
    const raw = req.query.categoryId;
    const categoryId = typeof raw === "string" ? raw : undefined;
    const result = await this.service.getAllProducts({ categoryId });
    res.json(result);
  };

  // GET /products/:id
  getProduct: RequestHandler<{ id: string }> = async (req, res) => {
    const { id } = req.params;
    const result = await this.service.getProduct(id);
    res.json(result);
  };
}
