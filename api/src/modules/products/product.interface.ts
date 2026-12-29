import type { ProductModel } from "./product.model.ts";

export interface IProducts {
  getAllProducts(filter?:{categoryId?:string}): Promise<ProductModel[]>;
  getProduct(id:string):Promise<ProductModel|null>
}