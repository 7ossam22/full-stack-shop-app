export type ProductModel = {
  id: number;
  name: string;
  description: string;
  price: number;
  categoryIds: number[];
  imageUrl?: string;
  rating: number;
};
