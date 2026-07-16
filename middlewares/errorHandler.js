function errorHandler(error, request, response, next) {


    response.status(500)
    .json({
        error:`Fatal error in loading App: ${error.message}`,
        results: null
    })

};

export default errorHandler;