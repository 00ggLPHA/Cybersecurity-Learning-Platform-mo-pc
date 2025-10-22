# 🚀 دليل النشر (Deployment Guide)

## نشر المشروع للإنتاج

### 1. Frontend (Vercel - موصى به)

#### التحضير
```bash
cd frontend
npm run build
```

#### النشر على Vercel
```bash
# تثبيت Vercel CLI
npm i -g vercel

# تسجيل الدخول
vercel login

# نشر المشروع
vercel --prod
```

#### إعدادات Vercel
- **Framework Preset:** Vite
- **Build Command:** `npm run build`
- **Output Directory:** `dist`
- **Install Command:** `npm install`

#### متغيرات البيئة في Vercel
```
VITE_API_URL=https://your-backend-url.com
```

---

### 2. Backend (DigitalOcean / AWS / Railway)

#### أ. DigitalOcean App Platform

1. **إنشاء App جديد**
   - اختر GitHub repository
   - حدد مجلد `backend`

2. **إعدادات البناء**
   - **Build Command:** `npm install`
   - **Run Command:** `npm start`
   - **HTTP Port:** `5000`

3. **إضافة قاعدة البيانات**
   - PostgreSQL Managed Database
   - Redis Managed Database

4. **متغيرات البيئة**
```
NODE_ENV=production
PORT=5000
DATABASE_URL=postgresql://user:pass@host:5432/db
REDIS_URL=redis://host:6379
JWT_SECRET=your_production_secret_here
STRIPE_SECRET_KEY=sk_live_your_key
FRONTEND_URL=https://your-frontend.vercel.app
```

#### ب. Railway.app (بديل سهل)

```bash
# تثبيت Railway CLI
npm i -g @railway/cli

# تسجيل الدخول
railway login

# ربط المشروع
railway link

# نشر Backend
cd backend
railway up

# إضافة PostgreSQL
railway add postgresql

# إضافة Redis
railway add redis
```

---

### 3. قاعدة البيانات

#### إعداد PostgreSQL للإنتاج

```bash
# الاتصال بقاعدة البيانات
psql $DATABASE_URL

# تشغيل schema
\i backend/database/init.sql

# تشغيل seed data
node backend/database/seed.js
```

#### Backup تلقائي
```bash
# إضافة cron job للنسخ الاحتياطي
0 2 * * * pg_dump $DATABASE_URL > backup_$(date +\%Y\%m\%d).sql
```

---

### 4. Docker Production

#### docker-compose.prod.yml
```yaml
version: '3.8'

services:
  backend:
    image: your-registry/cyberlearn-backend:latest
    environment:
      NODE_ENV: production
      DATABASE_URL: ${DATABASE_URL}
      REDIS_URL: ${REDIS_URL}
    ports:
      - "5000:5000"
    restart: always

  frontend:
    image: your-registry/cyberlearn-frontend:latest
    ports:
      - "80:80"
    restart: always
```

#### بناء ونشر
```bash
# بناء الصور
docker-compose -f docker-compose.prod.yml build

# رفع للـ registry
docker-compose -f docker-compose.prod.yml push

# نشر على الخادم
docker-compose -f docker-compose.prod.yml up -d
```

---

### 5. CI/CD مع GitHub Actions

#### `.github/workflows/deploy.yml`
```yaml
name: Deploy to Production

on:
  push:
    branches: [main]

jobs:
  deploy-frontend:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Deploy to Vercel
        uses: amondnet/vercel-action@v25
        with:
          vercel-token: ${{ secrets.VERCEL_TOKEN }}
          vercel-org-id: ${{ secrets.ORG_ID }}
          vercel-project-id: ${{ secrets.PROJECT_ID }}
          working-directory: ./frontend

  deploy-backend:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Deploy to Railway
        uses: bervProject/railway-deploy@main
        with:
          railway_token: ${{ secrets.RAILWAY_TOKEN }}
          service: backend
```

---

### 6. SSL/HTTPS

#### Certbot (Let's Encrypt)
```bash
# تثبيت Certbot
sudo apt install certbot python3-certbot-nginx

# الحصول على شهادة
sudo certbot --nginx -d cyberlearn.com -d www.cyberlearn.com

# تجديد تلقائي
sudo certbot renew --dry-run
```

---

### 7. CDN (Cloudflare)

1. **إضافة Domain إلى Cloudflare**
2. **تفعيل:**
   - Auto Minify (JS, CSS, HTML)
   - Brotli Compression
   - Rocket Loader
   - HTTP/3
3. **إعداد Page Rules:**
   - Cache Everything للملفات الثابتة
   - Browser Cache TTL: 1 year

---

### 8. Monitoring & Analytics

#### أ. Sentry (Error Tracking)
```bash
npm install @sentry/react @sentry/node
```

```javascript
// Frontend
Sentry.init({
  dsn: "your-sentry-dsn",
  environment: "production",
});

// Backend
Sentry.init({
  dsn: "your-sentry-dsn",
  environment: "production",
});
```

#### ب. Google Analytics
```html
<!-- في index.html -->
<script async src="https://www.googletagmanager.com/gtag/js?id=G-XXXXXXXXXX"></script>
```

#### ج. Uptime Monitoring
- **UptimeRobot:** مراقبة مجانية كل 5 دقائق
- **Better Uptime:** تنبيهات متقدمة

---

### 9. Performance Optimization

#### Frontend
```javascript
// vite.config.js
export default defineConfig({
  build: {
    rollupOptions: {
      output: {
        manualChunks: {
          vendor: ['react', 'react-dom'],
          router: ['react-router-dom'],
        },
      },
    },
  },
});
```

#### Backend
```javascript
// إضافة compression
import compression from 'compression';
app.use(compression());

// إضافة caching headers
app.use((req, res, next) => {
  res.set('Cache-Control', 'public, max-age=31536000');
  next();
});
```

---

### 10. Security Checklist

- [ ] تغيير جميع الأسرار في `.env`
- [ ] تفعيل HTTPS فقط
- [ ] إعداد CORS بشكل صحيح
- [ ] تفعيل Rate Limiting
- [ ] إعداد Helmet.js
- [ ] تحديث جميع الاعتماديات
- [ ] إعداد WAF (Web Application Firewall)
- [ ] تفعيل 2FA للوصول للخوادم
- [ ] إعداد Backup تلقائي
- [ ] مراجعة Logs بانتظام

---

### 11. Domain & DNS

#### إعداد DNS Records
```
A     @           your-server-ip
A     www         your-server-ip
CNAME api         your-backend-url
TXT   @           "v=spf1 include:_spf.google.com ~all"
```

---

### 12. الاختبار قبل النشر

```bash
# اختبار Frontend
cd frontend
npm run build
npm run preview

# اختبار Backend
cd backend
NODE_ENV=production npm start

# اختبار Docker
docker-compose up --build
```

---

### 13. Post-Deployment

1. **اختبار جميع الميزات**
   - تسجيل دخول/خروج
   - إضافة للسلة
   - الدفع (sandbox mode)
   - المختبر
   - تبديل اللغات

2. **مراقبة الأداء**
   - Google PageSpeed Insights
   - GTmetrix
   - WebPageTest

3. **SEO**
   - Google Search Console
   - Bing Webmaster Tools
   - Submit Sitemap

---

## 🎯 URLs بعد النشر

- **Frontend:** https://cyberlearn.vercel.app
- **Backend API:** https://api.cyberlearn.com
- **Admin Panel:** https://admin.cyberlearn.com
- **Documentation:** https://docs.cyberlearn.com

---

## 📞 الدعم

إذا واجهت أي مشاكل في النشر:
- **GitHub Issues:** https://github.com/your-repo/issues
- **Email:** support@cyberlearn.com
- **Discord:** https://discord.gg/cyberlearn

---

**✅ المشروع جاهز للنشر العالمي!**

© 21/10/2025 - CyberLearn Platform
