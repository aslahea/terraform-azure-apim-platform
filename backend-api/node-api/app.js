require('dotenv').config();
const express = require('express');
const app = express();
const port = process.env.PORT || 80;

app.use(express.json());

app.get('/health', (req, res) => {
  res.json({
    status: "healthy",
    timestamp: new Date().toISOString(),
    compute: "Azure Function / VM Node Service"
  });
});

app.get('/api/items', (req, res) => {
  res.json([
    { id: 1, name: "Enterprise Item A", source: "CosmosDB (Simulated)" },
    { id: 2, name: "Enterprise Item B", source: "CosmosDB (Simulated)" }
  ]);
});

app.listen(port, () => {
  console.log(`API running on port ${port}`);
});
