import express from "express";
import {
  getProducts,
  getProductById,
} from "../../controllers/products/products_controller.js";
export const productsRouter = express.Router();

productsRouter.get("/", getProducts);
productsRouter.get("/:id", getProductById);
