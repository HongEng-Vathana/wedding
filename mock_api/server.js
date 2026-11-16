const express = require('express');
const cors = require('cors');
const fs = require('fs');
const path = require('path');

const app = express();
const PORT = process.env.PORT || 3000;
const DATA_FILE = path.join(__dirname, 'data', 'home-items.json');

app.use(cors());
app.use(express.json());

// Read from disk on every request so you can edit the JSON without restarting.
const readItems = () => JSON.parse(fs.readFileSync(DATA_FILE, 'utf8'));
const writeItems = (items) =>
  fs.writeFileSync(DATA_FILE, JSON.stringify(items, null, 2));

// Fake network delay so you can see the shimmer loading.
// Change with: DELAY=0 npm start
const DELAY = Number(process.env.DELAY ?? 800);
app.use((req, res, next) => setTimeout(next, DELAY));

app.use((req, res, next) => {
  console.log(`${new Date().toISOString()}  ${req.method} ${req.url}`);
  next();
});

// ---- Routes ----
app.get('/', (req, res) => res.json({ status: 'ok', service: 'wedding-mock-api' }));

// List
app.get('/home-items', (req, res) => {
  // Test the error view:  GET /home-items?fail=1
  if (req.query.fail) return res.status(500).json({ message: 'Forced error' });
  // Test the empty view:  GET /home-items?empty=1
  if (req.query.empty) return res.json([]);
  res.json(readItems());
});

// Detail
app.get('/home-items/:id', (req, res) => {
  const item = readItems().find((i) => String(i.id) === req.params.id);
  if (!item) return res.status(404).json({ message: 'Not found' });
  res.json(item);
});

// Create
app.post('/home-items', (req, res) => {
  const { title, description, image_url = null } = req.body;
  if (!title) return res.status(400).json({ message: 'title is required' });
  const items = readItems();
  const nextId = items.reduce((m, i) => Math.max(m, Number(i.id)), 0) + 1;
  const item = { id: nextId, title, description: description ?? '', image_url };
  items.push(item);
  writeItems(items);
  res.status(201).json(item);
});

// Update
app.put('/home-items/:id', (req, res) => {
  const items = readItems();
  const idx = items.findIndex((i) => String(i.id) === req.params.id);
  if (idx === -1) return res.status(404).json({ message: 'Not found' });
  items[idx] = { ...items[idx], ...req.body, id: items[idx].id };
  writeItems(items);
  res.json(items[idx]);
});

// Delete
app.delete('/home-items/:id', (req, res) => {
  const items = readItems();
  const next = items.filter((i) => String(i.id) !== req.params.id);
  if (next.length === items.length)
    return res.status(404).json({ message: 'Not found' });
  writeItems(next);
  res.json({ message: 'Deleted' });
});

app.use((req, res) => res.status(404).json({ message: 'Route not found' }));

// 0.0.0.0 lets the Android emulator and real phones on your Wi-Fi connect.
app.listen(PORT, '0.0.0.0', () => {
  console.log(`Mock API running on http://localhost:${PORT}`);
  console.log(`Android emulator: http://10.0.2.2:${PORT}`);
});
