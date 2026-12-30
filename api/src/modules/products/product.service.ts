import { NotFoundError } from "../../shared/errors.ts";
import type { IProducts } from "./product.interface.ts";
import type { ProductModel, ProductResponse } from "./product.model.ts";
export class ProductsService {
  private readonly products: IProducts;
  private readonly imagesBaseUrl: string;
  constructor(products: IProducts, imagesBaseUrl: string) {
    this.products = products;
    this.imagesBaseUrl = imagesBaseUrl;
  }
  async getAllProducts(filter?: {
    categoryId?: string;
  }): Promise<ProductResponse[]> {
    const result = await this.products.getAllProducts(filter);
    return result.map((p) => this.toResponse(p));
  }
  async getProduct(id: string): Promise<ProductResponse> {
    const result = await this.products.getProduct(id);
    if (!result) {
      throw new NotFoundError(`Product with ID: ${id}`);
    }
    return this.toResponse(result);
  }
  private toResponse(product: ProductModel): ProductResponse {
    const { image, ...rest } = product;
    return {
      ...rest,
      imageUrl: image ? `${this.imagesBaseUrl}/${image}` : null,
    };
  }
}
