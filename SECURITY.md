# 🔒 سياسة الأمان (Security Policy)

## 🛡️ الإبلاغ عن ثغرة أمنية

إذا اكتشفت ثغرة أمنية في **CyberLearn Platform**، يرجى:

### ✅ **افعل:**
1. **أرسل تقرير خاص** إلى: security@cyberlearn.com
2. **قدم تفاصيل كاملة:**
   - وصف الثغرة
   - خطوات إعادة الإنتاج
   - التأثير المحتمل
   - اقتراحات للإصلاح (إن وجدت)
3. **انتظر الرد** (نرد خلال 48 ساعة)
4. **امنحنا وقت للإصلاح** قبل النشر العام

### ❌ **لا تفعل:**
- ❌ لا تنشر الثغرة علناً قبل الإصلاح
- ❌ لا تستغل الثغرة لأغراض ضارة
- ❌ لا تختبر على بيانات حقيقية للمستخدمين

## 🏆 برنامج Bug Bounty

نقدر جهود الباحثين الأمنيين! المكافآت:

| الخطورة | المكافأة | الوصف |
|---------|----------|-------|
| 🔴 Critical | $500-1000 | RCE, SQL Injection, Authentication Bypass |
| 🟠 High | $200-500 | XSS, CSRF, Privilege Escalation |
| 🟡 Medium | $50-200 | Information Disclosure, Logic Flaws |
| 🟢 Low | $10-50 | Minor Issues, Configuration Problems |

## 🔐 الإجراءات الأمنية المطبقة

### Backend
- ✅ **JWT Authentication** مع انتهاء صلاحية
- ✅ **Bcrypt** لتشفير كلمات المرور (10 rounds)
- ✅ **Helmet.js** لحماية HTTP headers
- ✅ **Rate Limiting** (100 req/15min)
- ✅ **CORS** محدود للنطاقات المصرح بها
- ✅ **Input Validation** مع express-validator
- ✅ **SQL Injection Protection** مع Parameterized Queries
- ✅ **XSS Protection** مع Content Security Policy

### Sandbox
- ✅ **Docker Isolation** - حاويات معزولة تماماً
- ✅ **No Network Access** - منع الاتصال بالإنترنت
- ✅ **Command Blacklist** - منع الأوامر الخطرة
- ✅ **Logging** - تسجيل جميع الأوامر
- ✅ **Timeout** - إنهاء الجلسات تلقائياً (5 دقائق)
- ✅ **Resource Limits** - حد أقصى للذاكرة والمعالج

### Frontend
- ✅ **HTTPS Only** في الإنتاج
- ✅ **Secure Cookies** مع httpOnly و secure flags
- ✅ **XSS Prevention** - React escapes by default
- ✅ **CSRF Protection** مع tokens
- ✅ **Content Security Policy**
- ✅ **Subresource Integrity** للمكتبات الخارجية

### Database
- ✅ **Encrypted Connections** (SSL/TLS)
- ✅ **Prepared Statements** لمنع SQL Injection
- ✅ **Least Privilege** - أذونات محدودة
- ✅ **Regular Backups** - نسخ احتياطي يومي
- ✅ **Audit Logging** - تسجيل جميع العمليات الحساسة

## 🚨 الثغرات خارج النطاق

لن نقبل تقارير عن:
- ❌ Clickjacking على صفحات غير حساسة
- ❌ SPF/DKIM/DMARC issues
- ❌ SSL/TLS configuration (إلا إذا كان خطير)
- ❌ Rate limiting bypass (إلا إذا أدى لـ DoS)
- ❌ Social engineering attacks
- ❌ Physical security issues
- ❌ Denial of Service attacks
- ❌ Spam/Phishing content

## 📊 سجل الثغرات المصلحة

### 2025
- **21/10/2025** - Initial Release - No vulnerabilities reported yet

## 🔄 تحديثات الأمان

نصدر تحديثات أمنية:
- 🔴 **Critical:** فوراً (خلال 24 ساعة)
- 🟠 **High:** خلال أسبوع
- 🟡 **Medium:** خلال شهر
- 🟢 **Low:** في التحديث القادم

## 📞 الاتصال

- **Email:** security@cyberlearn.com
- **PGP Key:** [قريباً]
- **Response Time:** 48 ساعة

## 🙏 شكر خاص

شكراً للباحثين الأمنيين الذين ساعدوا في تأمين المنصة:
- [قائمة الباحثين ستضاف هنا]

---

**⚠️ تذكير:** هذه منصة تعليمية. الاستخدام غير القانوني محظور تماماً.

© 21/10/2025 - CyberLearn Security Team
