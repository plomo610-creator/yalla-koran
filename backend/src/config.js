require('dotenv').config();

const config = {
  port: parseInt(process.env.PORT || '4000', 10),
  nodeEnv: process.env.NODE_ENV || 'development',
  corsOrigin: process.env.CORS_ORIGIN || '*',
  dataProvider: (process.env.DATA_PROVIDER || 'mock').toLowerCase(),

  apiFootball: {
    key: process.env.API_FOOTBALL_KEY || '',
    baseUrl: process.env.API_FOOTBALL_BASE_URL || 'https://v3.football.api-sports.io',
  },
  footballData: {
    key: process.env.FOOTBALL_DATA_KEY || '',
    baseUrl: process.env.FOOTBALL_DATA_BASE_URL || 'https://api.football-data.org/v4',
  },

  redis: {
    url: process.env.REDIS_URL || 'redis://localhost:6379',
    ttlLive: parseInt(process.env.CACHE_TTL_LIVE_SECONDS || '45', 10),
    ttlToday: parseInt(process.env.CACHE_TTL_TODAY_SECONDS || '180', 10),
    ttlSchedule: parseInt(process.env.CACHE_TTL_SCHEDULE_SECONDS || '1800', 10),
    ttlDetails: parseInt(process.env.CACHE_TTL_DETAILS_SECONDS || '60', 10),
  },

  databaseUrl:
    process.env.DATABASE_URL ||
    'postgresql://yallakoran:changeme_secure_pass@localhost:5432/yalla_koran',

  firebase: {
    serviceAccountPath: process.env.FIREBASE_SERVICE_ACCOUNT_PATH || '',
    projectId: process.env.FIREBASE_PROJECT_ID || '',
  },

  monetization: {
    adsEnabled: (process.env.ADS_ENABLED || 'true').toLowerCase() === 'true',
    admobAndroidAppId:
      process.env.ADMOB_ANDROID_APP_ID || 'ca-app-pub-3940256099942544~3347511713',
    admobAndroidBannerId:
      process.env.ADMOB_ANDROID_BANNER_ID || 'ca-app-pub-3940256099942544/6300978111',
    freemiumEnabled: (process.env.FREEMIUM_ENABLED || 'true').toLowerCase() === 'true',
  },

  legal: {
    privacyPolicyUrl: process.env.PRIVACY_POLICY_URL || 'https://yallakoran.app/privacy',
    supportEmail: process.env.SUPPORT_EMAIL || 'support@yallakoran.app',
  },
};

module.exports = config;
