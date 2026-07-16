import connection from "../data/connection.js";

// 1. INDEX - get all products
export async function index(request, response, next) {
    try {
        const [rows] = await connection.execute('SELECT * from products;')
        // se non ci sono row, 404
        if (!rows || rows.length === 0) {
            response.status(404)
            .json({
                error: "there seems to be no product in the database, hope you guys have some backups....",
                results: null
            });
        }
        // se ci sono rows, error null, results: rows
        return response.status(200)
        .json({
            error: null,
            results: rows
        })

    } catch (error) {
        next(error); // serving error to errorHandler middleware
    };
}
