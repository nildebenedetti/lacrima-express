import express from "express";
import { index, show } from "../controllers/productsController.js";
import { validateSlug } from "../middlewares/validateProductSlug.js";

const router = express.Router();

router.get('/', index);

router.get('/:slug', [ validateSlug, show]);

export default router;