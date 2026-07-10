import express from "express";
import cors from "cors";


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

app.listen(port, (error) => {
    if (error) {
        console.error(error.message);
        return;
    }
    console.log('server listening to port: ', port);
});