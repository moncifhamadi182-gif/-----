<div align="center">
<img width="1200" height="475" alt="GHBanner" src="https://github.com/user-attachments/assets/0aa67016-6eaf-458a-adb2-6e31a0763ed6" />
</div>

# 📱 دليل رمضان اليومي - تطبيق سطح المكتب

تطبيق Electron حديث لـ Windows مع React و TypeScript. يوفر واجهة مستخدم عربية جميلة مع تطوير سريع و Hot Reload.

## ✨ المميزات

- 🖥️ **تطبيق سطح مكتب كامل** - يعمل على Windows 7+
- ⚡ **تطوير سريع** - Hot reload فوري مع Vite
- ⚛️ **React 19 + TypeScript** - واجهة حديثة وآمنة
- 🔐 **Context Isolation** - حماية عالية
- 🎨 **تصميم استجابي** - واجهة عربية احترافية
- 📦 **Electron Builder** - بناء وتوزيع احترافي

---

## 🚀 البدء السريع

### الخطوة 1: التحقق من المتطلبات

**تأكد من تثبيت Node.js:**

```bash
node --version
npm --version
```

إذا لم تكن مثبتاً:
1. اذهب إلى https://nodejs.org/
2. حمّل الإصدار LTS
3. ثبّت البرنامج
4. أعد تشغيل الكمبيوتر

### الخطوة 2: التثبيت والتشغيل

**الطريقة الأولى (الأسهل) - استخدم ملف البات:**

1. افتح مجلد المشروع في File Explorer
2. انقر **مرتين** على `RUN.bat`
3. سيثبت الحزم ويفتح التطبيق تلقائياً

**الطريقة الثانية - من الطرفية:**

```bash
# اذهب إلى مجلد المشروع
cd "C:\Users\mcfxr\OneDrive\Desktop\دليل-رمضان-اليومي"

# ثبّت المكتبات
npm install

# شغّل في وضع التطوير
npm run electron-dev
```

---

## 📋 الأوامر المتاحة

```bash
npm run dev              # خادم Vite فقط (بدون Electron)
npm run electron-dev    # تطبيق Electron + Vite (موصى به للتطوير)
npm run build           # بناء React فقط
npm run build-electron  # بناء التطبيق الكامل
npm run start           # تشغيل الملف المبني
npm run dist            # إنشاء ملف التثبيت (.exe)
```

---

## 📁 هيكل المشروع

```
دليل-رمضان-اليومي/
├── 📄 main.ts              # عملية Electron الرئيسية
├── 📄 preload.ts           # سياق معزول (مسؤول عن الأمان)
├── 📄 index.tsx            # نقطة الدخول لـ React
├── 📄 App.tsx              # المكون الرئيسي
├── 📄 vite.config.ts       # إعدادات Vite
├── 📄 tsconfig.json        # إعدادات TypeScript
├── 📄 package.json         # المكتبات والإعدادات
├── 📁 components/          # مكونات React
├── 📁 services/            # خدمات التطبيق (Gemini API...)
├── 📁 dist/                # (ينشأ تلقائياً) ملفات React المبنية
├── 📁 dist-electron/       # (ينشأ تلقائياً) ملفات Electron المبنية
├── 📁 node_modules/        # (ينشأ تلقائياً) المكتبات المثبتة
├── 🔐 .env.local           # متغيرات البيئة (API keys...)
├── 🛠️ RUN.bat              # ملف تشغيل سريع (Windows)
└── 📖 README.md            # هذا الملف
```

---

## ⚙️ الإعدادات والمتغيرات

### متغيرات البيئة (.env.local)

يحتوي على مفاتيح API والإعدادات:

```env
GEMINI_API_KEY=your_api_key_here
```

**للحصول على مفتاح Gemini:**
1. اذهب إلى https://ai.google.dev/
2. انقر "Get API Key"
3. أنشئ مفتاح جديد
4. انسخه إلى `.env.local`

### إعدادات Electron (main.ts)

يمكنك تعديل:
- حجم نافذة التطبيق
- أيقونة التطبيق
- القوائم والاختصارات

---

## 🐛 استكشاف الأخطاء

### المشكلة: "npm is not recognized"
```
✅ الحل: تأكد من تثبيت Node.js وأعد تشغيل الطرفية
```

### المشكلة: "Cannot find module 'electron'"
```
✅ الحل: شغّل: npm install
```

### المشكلة: الصفحة بيضاء عند التشغيل
```
✅ الحل:
1. افتح DevTools: Ctrl+Shift+I
2. ابحث عن الأخطاء في Console
3. تأكد من أن localhost:3000 يعمل
```

### المشكلة: منفذ 3000 مشغول
```
✅ الحل:
1. أغلق Vite الحالي (Ctrl+C)
2. أو غيّر المنفذ في vite.config.ts
```

---

## 🏗️ البناء والتوزيع

### إنشاء ملف التثبيت (Windows)

```bash
npm run dist
```

سينشئ في مجلد `dist`:
- **دليل-رمضان-اليومي Setup 1.0.0.exe** - برنامج تثبيت عادي
- **دليل-رمضان-اليومي 1.0.0.exe** - نسخة محمولة (بدون تثبيت)

---

## 📚 موارد إضافية

- [Electron Documentation](https://www.electronjs.org/docs)
- [React Documentation](https://react.dev)
- [Vite Documentation](https://vitejs.dev)
- [TypeScript Documentation](https://www.typescriptlang.org/docs)

---

## 📝 ملاحظات مهمة

1. **Hot Reload:** أي تغيير في الكود يُحدّث التطبيق فوراً
2. **DevTools:** اضغط `Ctrl+Shift+I` لفتح أدوات المطور
3. **Reload:** اضغط `Ctrl+R` لإعادة تحميل البيانات
4. **Build:** استخدم `npm run build-electron` قبل النشر

---

## 📞 الدعم والمساهمة

للإبلاغ عن مشاكل أو تقديم اقتراحات:
1. تحقق من قسم "استكشاف الأخطاء"
2. افتح issue جديد (إن أمكن)
3. قدم وصفاً مفصلاً للمشكلة

---

## ✅ تم إنجازه

- ✅ تحويل من تطبيق ويب إلى تطبيق Electron
- ✅ إضافة React 19 + TypeScript
- ✅ إعدادات Vite للتطوير السريع
- ✅ بناء Electron-builder للتوزيع
- ✅ توثيق شامل بالعربية
- ✅ ملفات تشغيل سريعة

---

**آخر تحديث:** 31 يناير 2026  
**الإصدار:** 1.0.0

