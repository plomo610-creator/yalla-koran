const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const rateLimit = require('express-rate-limit');
const cron = require('node-cron');

const config = require('./config');
const cache = require('./cache/redisClient');
const db = require('./db/pgClient');
const notifications = require('./services/notificationService');
const { getMatchesByDate } = require('./services/matchService');

const matchesRouter = require('./routes/matches');
const favoritesRouter = require('./routes/favorites');
const notificationsRouter = require('./routes/notifications');
const metaRouter = require('./routes/meta');

const app = express();

app.use(helmet());
app.use(cors({ origin: config.corsOrigin }));
app.use(express.json({ limit: '1mb' }));

// Protect API quota from abusive traffic
const limiter = rateLimit({
  windowMs: 60 * 1000,
  max: 120,
  standardHeaders: true,
  legacyHeaders: false,
});
app.use('/api/', limiter);

app.use('/api/v1/matches', matchesRouter);
app.use('/api/v1/favorites', favoritesRouter);
app.use('/api/v1/notifications', notificationsRouter);
app.use('/api/v1', metaRouter);

app.get('/', (_req, res) => {
  res.json({
    name: 'Yalla Koran API',
    status: 'running',
    docs: '/api/v1/health',
  });
});

app.use((err, _req, res, _next) => {
  console.error('[Error]', err);
  res.status(500).json({ error: 'Internal server error' });
});

async function start() {
  await cache.connect();
  await db.connect();
  notifications.init();

  // Warm cache every 2 minutes for today's matches so users always hit Redis
  cron.schedule('*/2 * * * *', async () => {
    const today = new Date().toISOString().slice(0, 10);
    await getMatchesByDate(today).catch(() => {});
  });

  app.listen(config.port, () => {
    console.log(`[Yalla Koran] Backend listening on http://0.0.0.0:${config.port}`);
  });
}

start();
