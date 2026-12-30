import { PRODUCTS } from "../../shared/stub-catalogue.ts";
import type { IProducts } from "./product.interface.ts";
import type { ProductModel } from "./product.model.ts";
import { setTimeout as delay } from "node:timers/promises";
export class ProductsStub implements IProducts {
  async getAllProducts(filter?: {
    categoryId?: string;
  }): Promise<ProductModel[]> {
    await delay(500);
    const categoryId = filter?.categoryId;
    if (!categoryId) return [...PRODUCTS];
    return PRODUCTS.filter((p) => p.categoryIds.includes(categoryId));
  }
  async getProduct(id: string): Promise<ProductModel | null> {
    await delay(500);
    const product = PRODUCTS.find((p) => p.id === id);
    if (!product) {
      return null;
    }
    return product;
  }
}
