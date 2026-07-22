# راهنمای مهاجرت به SENTINEL v7.0.0

## ۱. جایگزینی فایل‌ها

محتویات ZIP را Extract و تمام فایل‌های Repository قبلی را با آن جایگزین کنید. خود ZIP را داخل GitHub قرار ندهید؛ محتویات آن را Commit کنید.

## ۲. تنظیمات Railway

- Root Directory: خالی
- Start Command: `python main.py`
- Healthcheck Path: `/readyz`
- Target Port: `8080` در صورت درخواست Railway
- تعداد Replica در حالت Polling: یک عدد

متغیرهای ضروری:

```env
BOT_TOKEN=...
ADMIN_IDS=...
WEBAPP_URL=https://YOUR-DOMAIN.up.railway.app
WEBAPP_API_ENABLED=true
WEBAPP_AUTH_MAX_AGE_SECONDS=86400
HEALTH_HOST=0.0.0.0
RUN_MODE=polling
```

Railway متغیر `PORT` را خودکار تزریق می‌کند. فقط زمانی `PORT=8080` را دستی ثبت کنید که Target Port سرویس نیز 8080 انتخاب شده باشد.

## ۳. دیتابیس و فایل رسید

برای محیط Production یکی از این دو روش الزامی است:

- PostgreSQL با `DATABASE_URL` برای داده‌های اصلی؛ و Railway Volume برای فایل رسیدها و Backupها.
- Railway Volume برای SQLite و پوشه `payment_receipts` در اجرای تک‌Replica.

بدون Volume، فایل رسیدهای آپلودشده پس از Redeploy دائمی نیستند.

## ۴. BotFather

در `Configure Mini App` و `Menu Button` دامنه اصلی را ثبت کنید:

```text
https://YOUR-DOMAIN.up.railway.app
```

مسیر `/app/` نیز برای سازگاری قدیمی فعال است، اما دامنه اصلی پیشنهاد می‌شود.

## ۵. تست پس از Deploy

- `/healthz` پاسخ سلامت عمومی
- `/readyz` آمادگی سرویس و دیتابیس
- دامنه اصلی: نمایش Mini App
- ورود از تلگرام: دریافت حساب واقعی
- ثبت Taken: ایجاد Journal و Risk Exposure
- ثبت سفارش آزمایشی: نمایش رسید در پنل ادمین
- ساخت و پاسخ تیکت: همگام‌سازی کامل
