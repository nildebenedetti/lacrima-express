import express from "express";
import { index, show } from "../controllers/categoriesController.js";
import { validateSlug } from "../middlewares/validateProductSlug.js";
import { validateCategorySlug } from "../middlewares/validateCategorySlug.js";

const router = express.Router();

router.get('/', index);

router.get('/:slug', [validateCategorySlug, show ]);

export default router;
