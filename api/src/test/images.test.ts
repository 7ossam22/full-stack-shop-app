import request from "supertest";
import { describe, expect, it } from "vitest";
import { buildTestApp } from "./helper/helper.ts";

const app = buildTestApp();

describe("GET /images", () => {
  it("serves a product's photo as a JPEG", async () => {
    const result = await request(app).get("/images/espresso.jpg");
    expect(result.statusCode).toBe(200);
    expect(result.headers["content-type"]).toBe("image/jpeg");
  });

  it("answers 404 when the photo doesn't exist", async () => {
    const result = await request(app).get("/images/nope.jpg");
    expect(result.statusCode).toBe(404);
    expect(result.body).toMatchObject({ error: { code: "NOT_FOUND" } });
  });
});
