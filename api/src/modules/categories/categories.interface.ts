import type { CategoryModel } from "./category.model.ts";

export interface ICategory {
  getAllCategories(): Promise<CategoryModel[]>;
}
