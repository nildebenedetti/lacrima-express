import connection from "../data/connection.js";
import { selectAllCategories, selectCategoryBySlug } from "../utils/queries.js";
import { validateCategorySlug } from "../middlewares/validateCategorySlug.js";
import groupBy from "../utils/groupBy.js";

// 1. INDEX - get all categories
export async function index(request, response, next) {
    try {
        const [rows] = await connection.execute(selectAllCategories);

        if ( !rows || rows.length === 0 ) {
            response.status(404)
                .json({
                    error: "looks like the database does not contain any category, maybe you should stop 'vibecoding' db handling...",
                    results: null
                });
        }

        return response.status(200)
            .json({
                error: null,
                results: rows
            });
    } catch (error) {
        next(error);

    }

}

// 2. SHOW - FETCH A SINGLE CATEGORY BY ID

export async function show(request, response, next) {
    const slug = request.categorySlug;
    try {
        const [rows] = await connection.execute(selectCategoryBySlug, [slug])

        if ( !rows || rows.length === 0 ) {
            return response.status(404) 
                .json({
                    error: `no categpry with slug ${validatedSlug} available in the database. Insert a valid category slug.`,
                    results: null
                });
        }

        return response.status(200)
            .json({
                error: null,
                results: rows
            });
    } catch (error) {
        next(error);
    }
}