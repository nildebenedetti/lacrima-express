import connection from "../data/connection.js";
import { selectAllProducts, showProductBySlug } from "../utils/queries.js";
import { validateSlug } from "../middlewares/validateProductSlug.js";
import groupBy from "../utils/groupBy.js";

// 1. INDEX - get all products
export async function index(request, response, next) {
    try {
        const [rows] = await connection.execute(selectAllProducts);
        // se non ci sono row, 404
        if (!rows || rows.length === 0) {
            response.status(404)
            .json({
                error: "there seems to be no product in the database, hope you guys have some backups....",
                results: null
            });
        }

        const groupedRows = groupBy(rows);
        // se ci sono rows, error null, results: rows
        return response.status(200)
        .json({
            error: null,
            results: groupedRows
        })

    } catch (error) {
        next(error); // serving error to errorHandler middleware
    };
};

export async function show(request, response, next) {
    const slug = request.productSlug;

    try {
        
    const [rows] = await connection.execute(showProductBySlug, [slug])

    if (!rows || rows.length === 0) {
        return response.status(404)
        .json({
            error: `no product found in the database with slug ${slug}`,
            results: null
        });
    }

    const groupedRows = groupBy(rows);

    return response.status(200) 
    .json ({
        error: null, 
        results: groupedRows
    });

    } catch (error) {
        next(error);
    }
}
