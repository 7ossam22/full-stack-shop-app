import { CATEGORIES, PRODUCTS } from "../../shared/stub-catalogue.ts";
import type { ICategory } from "./categories.interface.ts";
import type { CategoryModel } from "./category.model.ts";
import { setTimeout as delay } from "node:timers/promises";

export class CategoriesStub implements ICategory {
  async getAllCategories(): Promise<CategoryModel[]> {
    await delay(500);
    return CATEGORIES.map((c) => ({
      ...c,
      productCount: PRODUCTS.filter((p) => p.categoryIds.includes(c.id)).length,
    }));
  }
}
