import type { ICategory } from "./categories.interface.ts";
import type { CategoryModel } from "./category.model.ts";

export class CategoriesService {
  private readonly categories: ICategory;
  constructor(categories: ICategory) {
    this.categories = categories;
  }

  async getAllCategories(): Promise<CategoryModel[]> {
    const result = await this.categories.getAllCategories();
    return result;
  }
}
