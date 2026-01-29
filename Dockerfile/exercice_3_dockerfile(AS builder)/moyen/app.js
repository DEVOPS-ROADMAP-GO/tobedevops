const express = require("express");
const morgan = require("morgan");

const app = express();

// ====== CONFIG ======
const PORT = process.env.PORT || 3000;

// ====== MIDDLEWARES ======

// Logger HTTP (morgan)
// "combined" = format proche nginx/apache (très utilisé en prod)
app.use(morgan("combined"));

// Parser JSON (pour les API)
app.use(express.json());

// ====== ROUTES ======

app.get("/", (req, res) => {
    res.json({
        message: "Hello from Express + Morgan",
        environment: process.env.NODE_ENV || "development",
    });
});

app.get("/health", (req, res) => {
    res.status(200).json({ status: "UP" });
});

// ====== 404 HANDLER ======
app.use((req, res) => {
    res.status(404).json({ error: "Route not found" });
});

// ====== SERVER ======
app.listen(PORT, () => {
    console.log(`🚀 Server running on port ${PORT}`);
});
