import { NotFoundError } from "../../shared/errors.ts";
import type { IProducts } from "./product.interface.ts";
import type { ProductModel } from "./product.model.ts";
export class ProductsService {
  private readonly products: IProducts;
  constructor(products: IProducts) {
    this.products = products;
  }
  async getAllProducts(filter?: {
    categoryId?: string;
  }): Promise<ProductModel[]> {
    const result = await this.products.getAllProducts(filter);
    return result;
  }
  async getProduct(id: string): Promise<ProductModel> {
    const result = await this.products.getProduct(id);
    if (!result) {
      throw new NotFoundError(`Product with ID: ${id}`);
    }
    return result;
  }
}
