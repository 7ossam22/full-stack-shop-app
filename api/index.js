import express from "express";
import { productsRouter } from "./src/routes/products/products_router.js";
const PORT = 8000;

const app = express();
app.use("/api/products", productsRouter);
console.log("Hello World!");
app
  .listen(PORT, () => {
    console.log(`Server running on http://localhost:${PORT}`);
  })
  .on("error", (err) => {
    console.error("Failed to start server:", err);
  });
