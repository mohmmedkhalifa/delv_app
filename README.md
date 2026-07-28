# DELV Delivery Platform 🚚

نظام منصة التوصيل الشامل (DELV) المُنسّق بهيكلية Monorepo احترافية ومُنظّمة تجمع بين:
- 🌐 **Backend API**: لوحة الخدمات الخلفية والـ RESTful APIs (NestJS).
- 🖥️ **Admin Dashboard**: لوحة التحكم الإدارية للمشرفين (React + Vite + TypeScript).
- 📱 **Mobile App**: تطبيق الجوال للعملاء والمندوبين (Flutter + Dart).

---

## 📁 هيكلية المشروع (Project Architecture)

```text
delv_app/
├── 📂 backend/              # خدمة الـ API والخدمات الخلفية (NestJS Framework)
│   ├── 📂 src/              # الكود المصدري للـ API والوحدات (Modules, Controllers, Services)
│   ├── 📂 data/             # قواعد البيانات والبيانات الأولية
│   ├── 📂 public/           # الملفات العامة
│   ├── 📄 package.json      # حزم واعتِمادات الخادم الخلفي
│   ├── 📄 nest-cli.json     # إعدادات NestJS CLI
│   └── 📄 .env.example      # نموذج المتغيرات البيئية للـ API
│
├── 📂 admin-dashboard/      # تطبيق لوحة التحكم الإدارية (React + Vite)
│   ├── 📂 src/              # المكونات والصفحات الواجهية (Components & Pages)
│   ├── 📄 index.html        # الصفحة الرئيسية للوحة التحكم
│   ├── 📄 package.json      # حزم واعتِمادات لوحة التحكم
│   └── 📄 vite.config.ts    # إعدادات حزمة Vite
│
├── 📂 mobile_app/           # تطبيق الهواتف الذكية (Flutter Application)
│   ├── 📂 lib/              # كود دارت وتطبيق الجوال (Screens, Providers, Services)
│   ├── 📂 android/          # إعدادات منصة أندرويد
│   ├── 📂 ios/              # إعدادات منصة iOS
│   ├── 📂 assets/           # الصور والخطوط
│   └── 📄 pubspec.yaml      # حزم وتكوينات تطبيق الفلاتر
│
├── 📄 package.json          # الملف الرئيسي لإدارة الـ Monorepo
└── 📄 README.md             # دليل استخدام وتشغيل المشروع
```

---

## 🚀 كيفية التشغيل (Getting Started)

### 1. ⚙️ الـ API والخدمات الخلفية (`backend`)
```bash
# الانتقال لمجلد الخادم
cd backend

# تثبيت الحزم
npm install

# تشغيل الخادم في وضع التطوير (Development Mode)
npm run start:dev
```

### 2. 🖥️ لوحة التحكم الإدارية (`admin-dashboard`)
```bash
# الانتقال لمجلد لوحة التحكم
cd admin-dashboard

# تثبيت الحزم
npm install

# تشغيل لوحة التحكم
npm run dev
```

### 3. 📱 تطبيق الجوال (`mobile_app`)
```bash
# الانتقال لمجلد تطبيق الجوال
cd mobile_app

# جلب حزم الفلاتر
flutter pub get

# تشغيل التطبيق على المحاكي أو الجهاز
flutter run
```

---

## 🛠️ تقنيات المشروع (Technologies Used)
- **Backend**: NestJS, TypeORM, PostgreSQL/MySQL, WebSockets, JWT Auth.
- **Admin Dashboard**: React 18, Vite, TypeScript, Tailwind CSS, Lucide Icons.
- **Mobile App**: Flutter, Dart, Provider / State Management.

---

## 👨‍💻 المطور (Developer)
**م. محمد خليفة (Mohammed Khalifa)**
