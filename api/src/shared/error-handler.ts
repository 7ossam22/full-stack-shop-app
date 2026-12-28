import type { ErrorRequestHandler, RequestHandler } from "express";
import { AppError, NotFoundError } from "./errors.ts";
import type { Logger } from "./logger.ts";

export const notFound: RequestHandler = (req, _res, next) => {
  next(new NotFoundError(`Route ${req.method} ${req.path}`));
};

export function errorHandler(logger: Logger): ErrorRequestHandler {
  return (err: unknown, req, res, next) => {
    if (res.headersSent) {
      next(err);
      return;
    }
    if (err instanceof AppError) {
      res
        .status(err.status)
        .json({ error: { code: err.code, message: err.message } });
      return;
    }
    logger.error(
      { err, method: req.method, url: req.originalUrl },
      "Unexpected error",
    );
    res
      .status(500)
      .json({ error: { code: "INTERNAL", message: "Something went wrong" } });
  };
}
