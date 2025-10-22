# 🤝 دليل المساهمة (Contributing Guide)

شكراً لاهتمامك بالمساهمة في **CyberLearn Platform**! نرحب بجميع المساهمات.

## 📋 كيفية المساهمة

### 1. Fork المشروع
```bash
# انقر على زر Fork في GitHub
# ثم استنسخ نسختك
git clone https://github.com/your-username/cyberlearn.git
cd cyberlearn
```

### 2. إنشاء فرع جديد
```bash
git checkout -b feature/amazing-feature
# أو
git checkout -b fix/bug-description
```

### 3. إجراء التغييرات
- اتبع معايير الكود الموجودة
- أضف تعليقات واضحة
- اختبر تغييراتك

### 4. Commit التغييرات
```bash
git add .
git commit -m "✨ Add: وصف واضح للميزة"
# أو
git commit -m "🐛 Fix: وصف المشكلة المحلولة"
```

### 5. Push للفرع
```bash
git push origin feature/amazing-feature
```

### 6. فتح Pull Request
- اذهب إلى GitHub
- انقر على "New Pull Request"
- اكتب وصف واضح للتغييرات

## 🎨 معايير الكود

### JavaScript/React
```javascript
// ✅ جيد
const handleSubmit = async (e) => {
  e.preventDefault();
  try {
    const response = await api.post('/endpoint', data);
    toast.success('تم بنجاح');
  } catch (error) {
    toast.error('حدث خطأ');
  }
};

// ❌ سيء
const handleSubmit=async(e)=>{e.preventDefault();api.post('/endpoint',data).then(r=>toast.success('ok')).catch(e=>toast.error('err'))}
```

### CSS/Tailwind
```jsx
// ✅ جيد - منظم ومقروء
<div className="flex items-center justify-between p-4 bg-slate-800 rounded-lg hover:bg-slate-700 transition-colors">

// ❌ سيء - غير منظم
<div className="flex items-center justify-between p-4 bg-slate-800 rounded-lg hover:bg-slate-700 transition-colors border-2 border-cyan-500 shadow-lg text-white font-bold">
```

## 📝 Commit Messages

استخدم Conventional Commits:

- ✨ `feat:` ميزة جديدة
- 🐛 `fix:` إصلاح خطأ
- 📚 `docs:` تحديث التوثيق
- 💄 `style:` تحسينات التصميم
- ♻️ `refactor:` إعادة هيكلة الكود
- ⚡ `perf:` تحسين الأداء
- ✅ `test:` إضافة اختبارات
- 🔧 `chore:` مهام صيانة

مثال:
```bash
git commit -m "✨ feat: إضافة نظام الإشعارات الفورية"
git commit -m "🐛 fix: إصلاح مشكلة تسجيل الدخول"
git commit -m "📚 docs: تحديث دليل التثبيت"
```

## 🧪 الاختبار

قبل إرسال Pull Request:

```bash
# Frontend
cd frontend
npm run lint
npm run build
npm test

# Backend
cd backend
npm run lint
npm test
```

## 🌍 الترجمة

لإضافة لغة جديدة:

1. افتح `frontend/src/i18n.js`
2. أضف اللغة الجديدة:
```javascript
pt: {
  translation: {
    nav: {
      home: 'Início',
      tools: 'Ferramentas',
      // ...
    },
  },
},
```
3. أضف اللغة في `supportedLngs`
4. أضف في Navbar languages array

## 🐛 الإبلاغ عن الأخطاء

عند الإبلاغ عن خطأ، يرجى تضمين:

- **الوصف:** ما هو الخطأ؟
- **الخطوات:** كيف يمكن إعادة إنتاج الخطأ؟
- **المتوقع:** ما هو السلوك المتوقع؟
- **الفعلي:** ما الذي حدث بالفعل؟
- **البيئة:** المتصفح، نظام التشغيل، إلخ
- **Screenshots:** إن أمكن

## 💡 اقتراح ميزات

نرحب بالأفكار الجديدة! افتح Issue مع:

- **العنوان:** وصف مختصر للميزة
- **الوصف:** شرح تفصيلي
- **الفائدة:** لماذا هذه الميزة مهمة؟
- **Mockups:** تصاميم إن وجدت

## 📜 الترخيص

بالمساهمة، فإنك توافق على أن مساهماتك ستكون مرخصة بنفس ترخيص المشروع.

## 🙏 شكراً

شكراً لمساهمتك في جعل CyberLearn أفضل! 🎉

---

**للأسئلة:** support@cyberlearn.com
