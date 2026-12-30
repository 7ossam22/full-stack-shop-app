import request from "supertest";
import { describe, expect, it } from "vitest";
import { buildTestApp } from "./helper/helper.ts";

const app = buildTestApp();

describe("GET /api/categories", () => {
  it("lists every category with how many products it has", async () => {
    const res = await request(app).get("/api/categories");

    expect(res.status).toBe(200);
    expect(res.body).toHaveLength(6);
    expect(res.body).toContainEqual({
      id: "electronics",
      name: "Electronics",
      productCount: 3,
    });
    expect(res.body).toStrictEqual([
      {
        id: "electronics",
        name: "Electronics",
        productCount: 3,
      },
      {
        id: "home",
        name: "Home & Kitchen",
        productCount: 1,
      },
      {
        id: "fashion",
        name: "Fashion",
        productCount: 2,
      },
      {
        id: "sports",
        name: "Sports",
        productCount: 1,
      },
      {
        id: "gaming",
        name: "Gaming",
        productCount: 1,
      },
      {
        id: "books",
        name: "Books",
        productCount: 1,
      },
    ]);
  });
});
