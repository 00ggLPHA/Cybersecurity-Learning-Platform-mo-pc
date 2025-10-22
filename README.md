# 🛡️ CyberLearn - منصة تعليمية متكاملة للأمن السيبراني

## 📋 نظرة عامة

منصة تعليمية احترافية ومتطورة للأمن السيبراني واختبار الاختراق. توفر 30 أداة احترافية، مختبر تفاعلي آمن، و30 دورة تدريبية من المبتدئ إلى المحترف.

**⚠️ تحذير قانوني:** هذه المنصة للأغراض التعليمية فقط. الاستخدام غير القانوني محظور تماماً.

## ✨ المميزات الرئيسية

### 🔧 30 أداة احترافية
- أدوات فحص الشبكات (Nmap, Wireshark, Masscan)
- أدوات اختبار الاختراق (Metasploit, Burp Suite, OWASP ZAP)
- أدوات كسر كلمات المرور (John the Ripper, Hashcat, Hydra)
- أدوات اختبار تطبيقات الويب (SQLMap, Nikto, XSSer)
- أدوات OSINT والهندسة الاجتماعية
- أدوات الطب الشرعي الرقمي (Autopsy, Volatility)

### 🧪 مختبر آمن ومعزول
- بيئة sandbox محمية بالكامل
- طرفية تفاعلية مع قيود أمنية
- منع الوصول للشبكات الخارجية
- تسجيل جميع الأوامر للمراقبة
- قوالب أوامر جاهزة

### 📚 30 دورة تدريبية
- **10 دورات أساسية** ($10 لكل دورة)
- **10 دورات متوسطة** ($5 لكل دورة)
- **5 دورات ثانوية** ($1 لكل دورة)
- **5 دورات مجانية**
- شهادات معتمدة لجميع الدورات

### 🌐 دعم ثنائي اللغة
- العربية (افتراضي)
- الإنجليزية
- تبديل سلس بين اللغات

### 🎨 تخصيص كامل
- وضع ليلي/نهاري
- 4 أحجام خطوط
- 4 أنظمة ألوان
- إمكانية الوصول (Accessibility)
- قراءة صوتية للنصوص

### 💳 نظام دفع متكامل
- Stripe Integration
- PayPal Support
- سلة تسوق
- قائمة مفضلة
- سجل الطلبات

### 🎫 نظام دعم فني
- تذاكر الدعم
- 4 فئات (شكاوى، اقتراحات، استفسارات، دعم فني)
- تتبع حالة التذاكر
- إشعارات

### ❓ قاعدة معرفية (FAQ)
- أسئلة شائعة منظمة
- حلول مصورة
- فيديوهات توضيحية
- تقييم الإجابات

## 🏗️ البنية التقنية

### Frontend
- **React 18** - مكتبة واجهة المستخدم
- **Vite** - أداة البناء السريعة
- **Tailwind CSS** - تصميم responsive
- **React Router** - التنقل
- **Zustand** - إدارة الحالة
- **React i18next** - الترجمة
- **Axios** - طلبات API
- **Framer Motion** - الحركات
- **Lucide React** - الأيقونات

### Backend
- **Node.js** - بيئة التشغيل
- **Express** - إطار الخادم
- **PostgreSQL** - قاعدة البيانات الرئيسية
- **Redis** - التخزين المؤقت والجلسات
- **JWT** - المصادقة
- **Bcrypt** - تشفير كلمات المرور
- **Stripe** - معالجة الدفع

### DevOps
- **Docker** - الحاويات
- **Docker Compose** - إدارة الخدمات
- **GitHub Actions** - CI/CD (اختياري)

## 🚀 التثبيت والتشغيل

### المتطلبات الأساسية
- Node.js >= 18.0.0
- npm >= 9.0.0
- Docker & Docker Compose (للتشغيل بالحاويات)
- PostgreSQL 15+ (للتشغيل المحلي)
- Redis 7+ (للتشغيل المحلي)

### التثبيت السريع

#### 1. استنساخ المشروع
```bash
git clone <repository-url>
cd "الموقع المتطور"
```

#### 2. إعداد متغيرات البيئة
```bash
# نسخ ملف المثال
cp .env.example .env

# تعديل الملف بالقيم الصحيحة
# DATABASE_URL, JWT_SECRET, STRIPE_KEY, etc.
```

#### 3. التشغيل باستخدام Docker (موصى به)
```bash
# بناء وتشغيل جميع الخدمات
docker-compose up -d

# عرض السجلات
docker-compose logs -f

# إيقاف الخدمات
docker-compose down
```

الموقع سيعمل على:
- **Frontend:** http://localhost:3000
- **Backend:** http://localhost:5000
- **PostgreSQL:** localhost:5432
- **Redis:** localhost:6379

#### 4. التشغيل المحلي (بدون Docker)

```bash
# تثبيت الاعتماديات
npm install

# تشغيل قاعدة البيانات
# تأكد من تشغيل PostgreSQL و Redis

# إنشاء قاعدة البيانات
cd backend
npm run db:migrate
npm run db:seed

# تشغيل Frontend و Backend معاً
cd ..
npm run dev
```

## 📁 هيكل المشروع

```
الموقع المتطور/
├── frontend/                 # تطبيق React
│   ├── src/
│   │   ├── components/      # مكونات قابلة لإعادة الاستخدام
│   │   ├── pages/           # صفحات التطبيق
│   │   ├── store/           # إدارة الحالة (Zustand)
│   │   ├── i18n.js          # إعدادات الترجمة
│   │   ├── App.jsx          # المكون الرئيسي
│   │   └── main.jsx         # نقطة الدخول
│   ├── public/              # ملفات ثابتة
│   └── package.json
│
├── backend/                  # خادم Node.js
│   ├── src/
│   │   ├── routes/          # مسارات API
│   │   ├── config/          # إعدادات (قاعدة البيانات، إلخ)
│   │   └── server.js        # نقطة الدخول
│   ├── database/
│   │   ├── init.sql         # مخطط قاعدة البيانات
│   │   └── seed.js          # بيانات أولية
│   └── package.json
│
├── sandbox/                  # حاوية المختبر الآمن
│   └── Dockerfile
│
├── docker-compose.yml        # إعداد Docker
├── .env.example              # مثال متغيرات البيئة
├── .gitignore
├── package.json              # إدارة workspace
└── README.md                 # هذا الملف
```

## 🔒 الأمان

### إجراءات الأمان المطبقة
1. **Sandbox معزول تماماً** - لا يمكن الوصول للشبكات الخارجية
2. **قائمة سوداء للأوامر الخطرة** - منع الأوامر المدمرة
3. **تسجيل جميع الأوامر** - مراقبة كاملة للنشاط
4. **JWT للمصادقة** - جلسات آمنة
5. **Bcrypt لتشفير كلمات المرور** - حماية بيانات المستخدمين
6. **Helmet.js** - حماية HTTP headers
7. **Rate Limiting** - منع الهجمات
8. **CORS محدود** - السماح فقط للنطاقات المصرح بها

### تحذيرات قانونية
- ⚠️ **جميع الأدوات للأغراض التعليمية فقط**
- ⚠️ **لا تستخدم الأدوات على أنظمة غير مصرح بها**
- ⚠️ **المستخدم مسؤول قانونياً عن أي إساءة استخدام**
- ⚠️ **الاستخدام غير القانوني قد يؤدي لعواقب جنائية**

## 🗄️ قاعدة البيانات

### الجداول الرئيسية
- `users` - المستخدمون
- `tools` - الأدوات (30 أداة)
- `courses` - الدورات (30 دورة)
- `course_modules` - وحدات الدورات
- `enrollments` - التسجيلات
- `orders` - الطلبات
- `support_tickets` - تذاكر الدعم
- `faq_items` - الأسئلة الشائعة
- `sandbox_sessions` - جلسات المختبر
- `sandbox_logs` - سجلات الأوامر
- `user_settings` - إعدادات المستخدمين

## 🎯 API Endpoints

### Authentication
- `POST /api/auth/register` - تسجيل مستخدم جديد
- `POST /api/auth/login` - تسجيل الدخول
- `POST /api/auth/demo-login` - تسجيل دخول تجريبي

### Tools
- `GET /api/tools` - جلب جميع الأدوات
- `GET /api/tools/:id` - جلب أداة محددة
- `GET /api/tools/meta/categories` - جلب الفئات

### Courses
- `GET /api/courses` - جلب جميع الدورات
- `GET /api/courses/:id` - جلب دورة محددة
- `GET /api/courses/tier/:tier` - جلب دورات حسب الفئة

### Sandbox
- `POST /api/sandbox/create` - إنشاء جلسة
- `POST /api/sandbox/execute` - تنفيذ أمر
- `POST /api/sandbox/end` - إنهاء جلسة

### Support
- `POST /api/support/tickets` - إنشاء تذكرة
- `GET /api/support/tickets` - جلب التذاكر
- `GET /api/support/tickets/:id` - جلب تذكرة محددة

### FAQ
- `GET /api/faq` - جلب الأسئلة الشائعة
- `GET /api/faq/categories` - جلب الفئات
- `POST /api/faq/:id/helpful` - تقييم إجابة

### Settings
- `GET /api/settings/:userId` - جلب الإعدادات
- `PUT /api/settings/:userId` - تحديث الإعدادات

### Payment
- `POST /api/payment/create-intent` - إنشاء نية دفع
- `POST /api/payment/orders` - إنشاء طلب
- `GET /api/payment/orders/:userId` - جلب طلبات المستخدم

## 📱 التصميم المتجاوب

الموقع متجاوب بالكامل ويعمل على:
- 📱 الهواتف المحمولة (320px+)
- 📱 الأجهزة اللوحية (768px+)
- 💻 أجهزة الكمبيوتر المكتبية (1024px+)
- 🖥️ الشاشات الكبيرة (1920px+)

## 🌍 الترجمة

يدعم الموقع:
- 🇸🇦 العربية (RTL)
- 🇬🇧 الإنجليزية (LTR)

لإضافة لغة جديدة:
1. أضف الترجمات في `frontend/src/i18n.js`
2. أضف اللغة في `useSettingsStore`
3. أضف زر التبديل في Navbar

## 🧪 الاختبار

```bash
# اختبارات Frontend (قريباً)
cd frontend
npm test

# اختبارات Backend (قريباً)
cd backend
npm test
```

## 📦 البناء للإنتاج

```bash
# بناء Frontend
cd frontend
npm run build

# بناء Backend
cd backend
npm run build

# أو بناء الكل
npm run build
```

## 🤝 المساهمة

هذا مشروع تعليمي. للمساهمة:
1. Fork المشروع
2. أنشئ فرع للميزة (`git checkout -b feature/AmazingFeature`)
3. Commit التغييرات (`git commit -m 'Add some AmazingFeature'`)
4. Push للفرع (`git push origin feature/AmazingFeature`)
5. افتح Pull Request

## 📞 التواصل

- **Facebook:** https://www.facebook.com/mhmd.almsa.yd.79977
- **Instagram:** https://www.instagram.com/1_.1.1_.1/
- **Email:** support@cyberlearn.com

## 📄 الترخيص

© 21/10/2025 جميع الحقوق محفوظة - CyberLearn Platform

**تحذير:** هذا المشروع للأغراض التعليمية فقط. الاستخدام غير القانوني محظور.

## 🙏 شكر وتقدير

- **Kali Linux** - نظام التشغيل
- **OWASP** - معايير الأمان
- **React Community** - المكتبات والأدوات
- **جميع المساهمين** في مجال الأمن السيبراني

---

**صُنع بـ ❤️ للتعليم والتطوير**

⚠️ **تذكير نهائي:** استخدم هذه المنصة بمسؤولية. الاختراق غير القانوني جريمة.
