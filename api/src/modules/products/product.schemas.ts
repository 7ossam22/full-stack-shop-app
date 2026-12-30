import { z } from "zod";

export const ProductsQuery = z.object({
  categoryId: z.string().trim().min(1).optional(),
});
