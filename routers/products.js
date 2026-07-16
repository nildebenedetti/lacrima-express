import express from "express";

const router = express.Router();

router.get('/', (request, response) => {
    response.send('test endpoint: router correctly connected!')
})

export default router;