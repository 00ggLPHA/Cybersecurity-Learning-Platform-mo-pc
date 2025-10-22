# 🚀 دليل التشغيل السريع

## الطريقة 1: تشغيل Frontend فقط (للتطوير السريع)

### الخطوات:

1. **افتح Terminal في مجلد المشروع:**
```powershell
cd "c:\Users\kok\Desktop\مواقع\الموقع المتطور"
```

2. **ثبّت اعتماديات Frontend:**
```powershell
cd frontend
npm install
```

3. **شغّل Frontend:**
```powershell
npm run dev
```

4. **افتح المتصفح:**
```
http://localhost:3000
```

✅ **الموقع سيعمل الآن!** (بدون Backend - البيانات ستكون وهمية)

---

## الطريقة 2: تشغيل Frontend + Backend (كامل)

### الخطوات:

1. **ثبّت اعتماديات Frontend:**
```powershell
cd "c:\Users\kok\Desktop\مواقع\الموقع المتطور\frontend"
npm install
```

2. **ثبّت اعتماديات Backend:**
```powershell
cd ..\backend
npm install
```

3. **شغّل Backend في terminal منفصل:**
```powershell
cd "c:\Users\kok\Desktop\مواقع\الموقع المتطور\backend"
npm run dev
```

4. **شغّل Frontend في terminal آخر:**
```powershell
cd "c:\Users\kok\Desktop\مواقع\الموقع المتطور\frontend"
npm run dev
```

5. **افتح المتصفح:**
```
Frontend: http://localhost:3000
Backend: http://localhost:5000
```

---

## الطريقة 3: تشغيل كامل مع Docker

### المتطلبات:
- Docker Desktop مثبت ويعمل

### الخطوات:

```powershell
cd "c:\Users\kok\Desktop\مواقع\الموقع المتطور"
docker-compose up -d
```

**انتظر 2-3 دقائق** ثم افتح:
```
http://localhost:3000
```

---

## 🐛 حل المشاكل الشائعة

### المشكلة 1: `npm: command not found`
**الحل:** ثبّت Node.js من https://nodejs.org

### المشكلة 2: `Port 3000 already in use`
**الحل:** 
```powershell
# أوقف العملية على المنفذ 3000
netstat -ano | findstr :3000
taskkill /PID <رقم_العملية> /F
```

### المشكلة 3: أخطاء في التثبيت
**الحل:**
```powershell
# احذف node_modules وأعد التثبيت
rm -r node_modules
rm package-lock.json
npm install
```

### المشكلة 4: الموقع لا يعمل
**الحل:**
1. تأكد من تشغيل `npm run dev` في مجلد `frontend`
2. افتح http://localhost:3000 (ليس 5173)
3. تحقق من Console في المتصفح (F12)

---

## ✅ التحقق من التشغيل

عند فتح http://localhost:3000 يجب أن ترى:
- ✅ صفحة رئيسية بتصميم أزرق/سيبراني
- ✅ Navbar في الأعلى
- ✅ قائمة اللغات (🇸🇦 AR)
- ✅ زر "ابدأ المختبر"
- ✅ Footer في الأسفل

---

## 📱 اختبار الميزات

1. **تبديل اللغة:** انقر على 🇸🇦 AR في Navbar
2. **تصفح الأدوات:** انقر على "الأدوات" في القائمة
3. **المختبر:** انقر على "ابدأ المختبر"
4. **الدورات:** انقر على "الدورات"

---

## 🎯 الخطوات التالية

بعد التشغيل الناجح:

1. **استكشف الموقع** - جرّب جميع الصفحات
2. **غيّر اللغة** - اختبر اللغات المختلفة
3. **اقرأ README.md** - للمزيد من التفاصيل
4. **اقرأ DEPLOYMENT.md** - لنشر الموقع

---

## 💡 نصائح

- استخدم **Chrome** أو **Edge** للحصول على أفضل تجربة
- افتح **Developer Tools** (F12) لرؤية Console
- استخدم **Ctrl+Shift+R** لإعادة تحميل الصفحة بدون cache

---

## 📞 المساعدة

إذا واجهت مشاكل:
1. تحقق من Console في المتصفح (F12)
2. تحقق من Terminal للأخطاء
3. اقرأ README.md للتفاصيل الكاملة

---

**✨ استمتع بالمنصة!**

© 21/10/2025 - CyberLearn Platform
