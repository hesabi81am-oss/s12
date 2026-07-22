# یادداشت انتشار SENTINEL 8.3.4-rc1

## اصلاح Railway Build

- Dockerfile اصلی به Image سبک Runtime تبدیل شد.
- اجرای دوبارهٔ ۲۲۷ تست، Coverage، Ruff، Bandit، Mypy و JavaScript از Build معمول Railway حذف شد.
- Quality Gate کامل در `Dockerfile.quality` حفظ و به GitHub Actions منتقل شد.
- Python Image از `3.12.11-slim-bookworm` به نسخهٔ رسمی `3.12.13-slim-bookworm` به‌روزرسانی شد.
- Retry و Timeout صریح برای دانلود بسته‌های Python اضافه شد.
- تست Regression اضافه شد تا Railway Dockerfile دوباره به Build سنگین تبدیل نشود.
- Release Gate، Compile و `main.py --check` همچنان داخل Image Runtime اجباری هستند.

## علت اصلاح

پیام `context canceled` در BuildKit معمولاً پیام ثانویهٔ لغوشدن Build است و خطای برنامه را نشان نمی‌دهد. Dockerfile قبلی تمام فرایند CI را هنگام هر Deploy Railway تکرار می‌کرد و مصرف زمان/حافظهٔ Build را بالا می‌برد. نسخه 8.3.4 فرایند انتشار و استقرار را از هم جدا می‌کند: Quality کامل در CI و Runtime سبک در Railway.
