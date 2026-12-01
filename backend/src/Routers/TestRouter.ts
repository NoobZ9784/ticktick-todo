import { Router } from "express";

const TestRouter: Router = Router();


TestRouter.get("/test", (req, res) => {
    res.json({ asd: "ajhsd" })
});

TestRouter.post("/test", (req, res) => {
    res.json({
        data: req.body
    })
})


export default TestRouter;