import * as tutorials from "../controllers/tutorial.controller.js";
import express from "express";

export default (app) => {
  const router = express.Router();

  // Specific route FIRST to avoid conflict with "/:id"
  router.get("/published", tutorials.findAllPublished);

  // CRUD
  router.post("/", tutorials.create);
  router.get("/", tutorials.findAll);
  router.get("/:id", tutorials.findOne);
  router.put("/:id", tutorials.update);
  router.delete("/:id", tutorials.deleteOne);
  router.delete("/", tutorials.deleteAll);

  app.use("/api/tutorials", router);
};
