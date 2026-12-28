# آماده‌سازی انتشار «ماشین بازی رالی» در مایکت

## وضعیت
- نام نمایشی اندروید: ماشین بازی رالی
- شناسه ثابت برنامه: `com.aez.rallycar`
- خروجی انتشار: APK امضاشده با کلید اختصاصی
- ساخت خودکار: GitHub Actions، فایل `.github/workflows/myket-release.yml`

## یک‌بار برای همیشه: کلید انتشار
کلید امضا باید روی دستگاه مورداعتماد خودت ساخته شود و نسخه پشتیبان امن از آن نگه داری. فایل keystore و رمزهایش را در مخزن GitHub، چت یا فایل عمومی قرار نده. اگر کلید گم شود، به‌روزرسانی همین برنامه با همان شناسه ممکن است با مشکل جدی روبه‌رو شود.

در Android Studio یا ترمینال مورداعتماد، یک keystore جدید بساز. برای مثال:

```bash
keytool -genkeypair -v -keystore aez-rally-release.jks -alias aezrally -keyalg RSA -keysize 4096 -validity 10000
```

سپس فایل را به Base64 تبدیل کن و خروجی را فقط در GitHub Actions Secrets ذخیره کن:

```bash
base64 -w 0 aez-rally-release.jks
```

## Secrets لازم در GitHub
در مخزن، مسیر Settings → Secrets and variables → Actions → New repository secret را باز کن و این چهار Secret را اضافه کن:

- `AEZ_RELEASE_KEYSTORE_BASE64`: متن Base64 فایل keystore
- `AEZ_KEYSTORE_PASSWORD`: رمز keystore
- `AEZ_KEY_ALIAS`: نام alias، در مثال بالا `aezrally`
- `AEZ_KEY_PASSWORD`: رمز کلید

هیچ‌کدام از این مقادیر را در Issues، کد یا پیام عمومی ننویس.

## ساخت APK
پس از افزودن Secrets:
1. تب Actions را باز کن.
2. گردش‌کار **Build signed Myket APK** را انتخاب کن.
3. روی **Run workflow** بزن.
4. پس از موفقیت، artifact با نام `machine-rally-myket-apk` را دریافت کن.

## قبل از ارسال به مایکت
APK را روی گوشی واقعی نصب و آزمایش کن: اجرای اولیه، کنترل لمسی، صدا، چرخش افقی، قطع اینترنت، خروج و ورود دوباره، و عملکرد روی دستگاه میان‌رده. نسخه خروجی هنوز تا پیش از این تست‌ها «تأییدشده برای انتشار» محسوب نمی‌شود.

مجوز MIT پروژه اصلی را حفظ کن و پیش از انتشار، مجوز و انتساب تمام مدل‌ها، صداها، فونت‌ها و تصاویر همراه بازی را جداگانه بررسی کن.
