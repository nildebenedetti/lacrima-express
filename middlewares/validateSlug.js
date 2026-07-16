import connection from "../data/connection.js";
import { validateString } from "../utils/validation/validateString.js";
import { checkIfProductBySlug } from "../utils/queries.js";

export async function validateSlug(request, response, next) {
    const { slug : productSlug} = request.params;
    const slugClean = validateString(productSlug);

    if (slugClean === null ) {
        response.status(400)
        .json({
            error: `bad request: the slug ${productSlug} is not valid`,
            results: null
        });

        return;
    }

    try {
        const [rows] = await connection.execute(checkIfProductBySlug, [slugClean]);

        if (rows.length === 0 || !rows) {
            response.status(404) 
            .json({
                error: `not found: no product with slug ${slugClean} available in the database`,
                results: null
            });
        };

        // here the values i want to pass with next()
        request.productSlug = slugClean;
        request.product = rows[0];

        return next();

    } catch (error) {
        next(error);
    }

};