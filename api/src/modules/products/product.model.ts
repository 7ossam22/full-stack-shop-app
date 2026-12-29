export type ProductModel = {
  readonly id: string;
  readonly name: string;
  readonly description: string;
  readonly price: number;
  readonly categoryIds: readonly string[];
  readonly imageUrl: string | null;
  readonly rating: number;
};
