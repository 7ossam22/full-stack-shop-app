export type ProductModel = {
  readonly id: string;
  readonly name: string;
  readonly description: string;
  readonly price: number;
  readonly categoryIds: readonly string[];
  readonly image: string | null;
  readonly rating: number;
};

export type ProductResponse = Omit<ProductModel, "image"> & {
  readonly imageUrl: string | null;
};