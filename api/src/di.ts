import type { AppDeps } from "./app.ts";
import type { Config } from "./config/env.ts";
import { CategoriesController } from "./modules/categories/categories.controller.ts";
import type { ICategory } from "./modules/categories/categories.interface.ts";
import { CategoriesService } from "./modules/categories/categories.service.ts";
import { CategoriesStub } from "./modules/categories/categories.stub.ts";
import { ProductsController } from "./modules/products/product.controller.ts";
import type { IProducts } from "./modules/products/product.interface.ts";
import { ProductsService } from "./modules/products/product.service.ts";
import { ProductsStub } from "./modules/products/product.stub.ts";
import { createLogger } from "./shared/logger.ts";

export function buildDependencies(config: Config): AppDeps {
  const logger = createLogger(config);
  const products: IProducts = new ProductsStub();
  const productsService = new ProductsService(
    products,
    `${config.PUBLIC_URL}/images`,
  );
  const productsController = new ProductsController(productsService);

  const categories: ICategory = new CategoriesStub();
  const categoriesService: CategoriesService = new CategoriesService(
    categories,
  );
  const categoriesController: CategoriesController = new CategoriesController(
    categoriesService,
  );

  return { logger, productsController, categoriesController };
}

function pickImplementation<T>({
  stub,
  provider,
  stubOverride = false,
}: {
  stub: () => T;
  provider: () => T;
  stubOverride?: boolean;
}): T {
  return stubOverride ? stub() : provider();
}
