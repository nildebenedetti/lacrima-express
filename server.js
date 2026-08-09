import express from "express";
import cors from "cors";
import notFound from "./middlewares/notFound.js";
import errorHandler from "./middlewares/errorHandler.js";
import productsRouter from "./routers/products.js";
import categoriesRouter from "./routers/categories.js";


const port = process.env.SERVER_PORT || 3000;

const app = express();

app.use(cors());

app.use(express.static('public'));

app.use(express.json());


app.get("/", (request, response) => {
    response.json({
        message: 'server correctly working'
    })
});

app.use("/products", productsRouter);
app.use("/categories", categoriesRouter);

app.use(notFound);
app.use(errorHandler);


app.listen(port, (error) => {
    if (error) {
        console.error(error.message);
        return;
    }
    console.log('server listening to port: ', port);
});