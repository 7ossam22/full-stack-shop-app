import express from "express";

const PORT = 8000;

const app = express();

console.log("Hello World!");

app.get("/api", (req, res) => {
  res.status(301).json({ message: "Hello Hossam!" });
});

app.listen(PORT, () => {
  console.log(`Listening on http://localhost:${PORT}`);
});
