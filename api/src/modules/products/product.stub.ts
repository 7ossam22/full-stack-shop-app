import type { IProducts } from "./product.interface.ts";
import type { ProductModel } from "./product.model.ts";
import { setTimeout as delay } from "node:timers/promises";
const PRODUCTS: readonly ProductModel[] = [
  {
    id: "p1",
    name: "Studio Headphones",
    description: "Open-back, reference sound for long sessions.",
    price: 4999,
    categoryIds: ["electronics", "gaming"],
    imageUrl: null,
    rating: 4.8,
  },
  {
    id: "p2",
    name: "Smart Watch",
    description: "Heart rate, sleep and workouts on your wrist.",
    price: 7450,
    categoryIds: ["electronics", "sports", "fashion"],
    imageUrl: null,
    rating: 4.6,
  },
  {
    id: "p5",
    name: "Espresso Machine",
    description: "Stainless steel, with a proper steam wand.",
    price: 18900,
    categoryIds: ["home", "electronics"],
    imageUrl: null,
    rating: 4.9,
  },
  {
    id: "p7",
    name: "Cat-Eye Sunglasses",
    description: "UV400 lenses in a classic frame.",
    price: 950,
    categoryIds: ["fashion"],
    imageUrl: null,
    rating: 4.3,
  },
  {
    id: "p9",
    name: "Illuminated Classic",
    description: "A facsimile edition of a printing landmark.",
    price: 640,
    categoryIds: ["books"],
    imageUrl: null,
    rating: 4.9,
  },
];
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
