import connection from "../data/connection.js";
import { validateString } from "../utils/validation/validateString.js";
import { checkIfCategoryBySlug } from "../utils/queries.js";

// prendo slug user da request params
// lo passo dalal validate string
// se slug clean è null restituisco bad request
// altrimenti uso lo slug pre fare chiamata a db 
// se non trovo, 404
// se trovo passo lo slug pulito e la prima riga di results con il return next
export async function validateCategorySlug(request, response, next) {
    const { slug } = request.params;
    const cleanSlug = validateString(slug);

    if ( !cleanSlug ) {
        return response.status(400)
            .json({
                error: "the provided slug is invalid. Please provide a correct one."
            });
    }

    try {
    const [rows] = await connection.execute(checkIfCategoryBySlug, [slug]);

    if (!rows || rows.length === 0) {
        return response.status(404)
            .json({
                error: `no category available with slug ${cleanSlug} in the database. Please provide a valid category`,
                results: null
            });
    }

    request.categorySlug = cleanSlug;
    request.category = rows[0];

    return next();

        } catch (error) {
            next(error);
        }


}