import express, { type Express } from "express";
import TestRouter from "./src/Routers/TestRouter";
import ENVService from "./src/Services/ENVService";

const app: Express = express();
const port: number = parseInt(process.env["SERVER_PORT"] ?? "3000");

app.use(express.json());

app.use(TestRouter);


(async () => {
    ENVService.loadAndVerifyEnv();

    console.log(ENVService.getEnv("DB_PORT"))

    app.listen(port, () => {
        console.log("Server started on : " + port);
    })
})()