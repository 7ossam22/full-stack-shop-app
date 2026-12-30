import type { RequestHandler } from "express";
import type { ProductsService } from "./product.service.ts";
import { ProductsQuery } from "./product.schemas.ts";
import z from "zod";
import { ValidationError } from "../../shared/errors.ts";

export class ProductsController {
  private readonly service: ProductsService;

  constructor(service: ProductsService) {
    this.service = service;
  }

  // GET /products?categoryId=electronics
  getAllProducts: RequestHandler = async (req, res) => {
    const query = ProductsQuery.safeParse(req.query);
    if (!query.success) throw new ValidationError(z.prettifyError(query.error));
    const result = await this.service.getAllProducts(query.data);
    res.json(result);
  };

  // GET /products/:id
  getProduct: RequestHandler<{ id: string }> = async (req, res) => {
    const { id } = req.params;
    const result = await this.service.getProduct(id);
    res.json(result);
  };
}
