import type { CategoryModel } from "../modules/categories/category.model.ts";
import type { ProductModel } from "../modules/products/product.model.ts";

export const CATEGORIES: readonly CategoryModel[] = [
  { id: "electronics", name: "Electronics" },
  { id: "home", name: "Home & Kitchen" },
  { id: "fashion", name: "Fashion" },
  { id: "sports", name: "Sports" },
  { id: "gaming", name: "Gaming" },
  { id: "books", name: "Books" },
];

export const PRODUCTS: readonly ProductModel[] = [
  {
    id: "p1",
    name: "Studio Headphones",
    description: "Open-back, reference sound for long sessions.",
    price: 4999,
    categoryIds: ["electronics", "gaming"],
    image: "headphones.jpg",
    rating: 4.8,
  },
  {
    id: "p2",
    name: "Smart Watch",
    description: "Heart rate, sleep and workouts on your wrist.",
    price: 7450,
    categoryIds: ["electronics", "sports", "fashion"],
    image: "smartwatch.jpg",
    rating: 4.6,
  },
  {
    id: "p5",
    name: "Espresso Machine",
    description: "Stainless steel, with a proper steam wand.",
    price: 18900,
    categoryIds: ["home", "electronics"],
    image: "espresso.jpg",
    rating: 4.9,
  },
  {
    id: "p7",
    name: "Cat-Eye Sunglasses",
    description: "UV400 lenses in a classic frame.",
    price: 950,
    categoryIds: ["fashion"],
    image: "sunglasses.jpg",
    rating: 4.3,
  },
  {
    id: "p9",
    name: "Illuminated Classic",
    description: "A facsimile edition of a printing landmark.",
    price: 640,
    categoryIds: ["books"],
    image: "novel.jpg",
    rating: 4.9,
  },
];
