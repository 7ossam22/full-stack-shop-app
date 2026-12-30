import request from "supertest";
import { describe, expect, it } from "vitest";
import { buildTestApp } from "./helper/helper.ts";

const app = buildTestApp();
describe("GET /api/products", () => {
  it("lists every product when no category is given", async () => {
    const result = await request(app).get("/api/products");
    expect(result.statusCode).toBe(200);
    expect(result.body).toHaveLength(5);
  });
  it("lists only that category's products when a categoryId is given", async () => {
    const result = await request(app).get("/api/products?categoryId=fashion");
    expect(result.statusCode).toBe(200);
    expect(result.body).toMatchObject([{ id: "p2" }, { id: "p7" }]);
  });
  it("returns the product when the id exists", async () => {
    const result = await request(app).get("/api/products/p5");
    expect(result.statusCode).toBe(200);
    expect(result.body).toStrictEqual({
      id: "p5",
      name: "Espresso Machine",
      description: "Stainless steel, with a proper steam wand.",
      price: 18900,
      categoryIds: ["home", "electronics"],
      imageUrl: "http://localhost:8000/images/espresso.jpg",
      rating: 4.9,
    });
  });
  it("answers 404 when no product has that id", async () => {
    const result = await request(app).get("/api/products/p99");
    expect(result.statusCode).toBe(404);
    expect(result.body).toMatchObject({ error: { code: "NOT_FOUND" } });
  });
  it("answers 400 when categoryId is empty", async () => {
    const result = await request(app).get("/api/products?categoryId=");
    expect(result.statusCode).toBe(400);
    expect(result.body).toMatchObject({ error: { code: "VALIDATION_ERROR" } });
  });

  it("answers 400 when categoryId is given twice", async () => {
    const result = await request(app).get(
      "/api/products?categoryId=fashion&categoryId=home",
    );
    expect(result.statusCode).toBe(400);
    expect(result.body).toMatchObject({ error: { code: "VALIDATION_ERROR" } });
  });
  it("gives every product a full photo address and hides the file name", async () => {
    const result = await request(app).get("/api/products");
    expect(result.statusCode).toBe(200);
    for (const product of result.body) {
      expect(product.imageUrl).toMatch(
        /^http:\/\/localhost:8000\/images\/.+\.jpg$/,
      );
      expect(product).not.toHaveProperty("image");
    }
  });
});
