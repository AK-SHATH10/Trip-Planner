const express = require("express");
const app = express();

app.use(express.json());

app.get("/", (req, res) => {
  res.send("Backend running successfully");
});

app.post("/login", (req, res) => {
  const { email } = req.body;
  res.json({ message: "Login successful", email });
});

app.listen(3000, () => {
  console.log("Server started on port 3000");
});
