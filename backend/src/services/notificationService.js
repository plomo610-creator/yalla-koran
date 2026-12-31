const config = require('../config');

class NotificationService {
  constructor() {
    this.initialized = false;
    this.messaging = null;
  }

  init() {
    if (!config.firebase.serviceAccountPath) {
      console.log('[FCM] No FIREBASE_SERVICE_ACCOUNT_PATH configured. Push engine running in dry-run mode.');
      return;
    }
    try {
      const admin = require('firebase-admin');
      const serviceAccount = require(config.firebase.serviceAccountPath);
      admin.initializeApp({
        credential: admin.credential.cert(serviceAccount),
        projectId: config.firebase.projectId || serviceAccount.project_id,
      });
      this.messaging = admin.messaging();
      this.initialized = true;
      console.log('[FCM] Firebase Admin Messaging initialized');
    } catch (err) {
      console.warn(`[FCM] Failed to initialize Firebase Admin (${err.message}). Running in dry-run mode.`);
    }
  }

  async sendPush({ token, topic, title, body, data = {} }) {
    const message = {
      notification: { title, body },
      data: Object.fromEntries(
        Object.entries(data).map(([k, v]) => [String(k), String(v)])
      ),
      android: {
        priority: 'high',
        notification: {
          channelId: 'yalla_koran_alerts',
          sound: 'default',
        },
      },
      ...(token ? { token } : { topic }),
    };

    if (!this.initialized || !this.messaging) {
      console.log(`[FCM:DRY-RUN] ${title} — ${body}`);
      return { dryRun: true, delivered: true };
    }

    const messageId = await this.messaging.send(message);
    return { dryRun: false, delivered: true, messageId };
  }
}

module.exports = new NotificationService();
