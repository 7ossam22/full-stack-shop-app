import type { AppDeps } from "./app.ts";
import type { Config } from "./config/env.ts";
import { ProductsController } from "./modules/products/product.controller.ts";
import type { IProducts } from "./modules/products/product.interface.ts";
import { ProductsService } from "./modules/products/product.service.ts";
import { ProductsStub } from "./modules/products/product.stub.ts";
import { createLogger } from "./shared/logger.ts";

export function buildDependencies(config: Config): AppDeps {
  const logger = createLogger(config);
  const products: IProducts = new ProductsStub();
  const productsService = new ProductsService(products);
  const productsController = new ProductsController(productsService);
  return { logger, productsController };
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
