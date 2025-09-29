const express = require('express');
const app = express();
app.use(express.json());
const port = process.env.PORT || 3333;

const products = [];

app.get('/', (req, res) => res.json({ message: 'Adonis-style API skeleton' }));
app.get('/health', (req, res) => res.json({ status: 'ok' }));

app.post('/products', (req, res) => {
  const { name, price } = req.body;
  if (!name || !price) return res.status(400).json({ error: 'invalid' });
  const p = { id: products.length + 1, name, price };
  products.push(p);
  return res.status(201).json(p);
});

module.exports = app.listen(port, () => console.log('Server listening on', port));
