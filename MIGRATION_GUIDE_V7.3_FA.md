# راهنمای مهاجرت به SENTINEL v7.3.0

## ۱. تهیه نسخه پشتیبان

پیش از جایگزینی فایل‌ها، از PostgreSQL/SQLite، Railway Volume، رسیدهای پرداخت و Variables فعلی نسخه پشتیبان بگیرید.

## ۲. جایگزینی سورس

محتویات ZIP نسخه ۷.۳ را Extract و جایگزین Repository فعلی کنید. خود ZIP را داخل Repository قرار ندهید.

## ۳. تنظیمات Railway

```text
Root Directory: خالی
Start Command: python main.py
Healthcheck Path: /readyz
Target Port: 8080
Replica در Polling: 1
```

متغیرهای ضروری:

```env
BOT_TOKEN=...
ADMIN_IDS=...
WEBAPP_URL=https://YOUR-DOMAIN.up.railway.app
WEBAPP_API_ENABLED=true
RUN_MODE=polling
PORT=8080
HEALTH_HOST=0.0.0.0
DATABASE_URL=postgresql://...
REDIS_URL=redis://...
REQUIRE_REDIS_FOR_PRODUCTION=true
REQUIRE_PERSISTENT_RECEIPTS=true
REQUIRE_PERSISTENT_DATABASE=true
```

برای رسیدها یکی از دو روش را تنظیم کنید:

```env
# Railway Volume
RECEIPT_STORAGE_DIR=/data/receipts

# یا S3/R2
RECEIPT_S3_ENDPOINT_URL=...
RECEIPT_S3_BUCKET=...
RECEIPT_S3_ACCESS_KEY_ID=...
RECEIPT_S3_SECRET_ACCESS_KEY=...
RECEIPT_S3_REGION=auto
```

## ۴. اجرای Migration و Reconciliation

برنامه هنگام شروع Schema را به ۳۸ ارتقا می‌دهد. سپس برای اصلاح شمارنده فروش قدیمی اجرا کنید:

```bash
python scripts/reconcile_vip_sales.py
```

## ۵. BotFather

در Configure Mini App و Menu Button از دامنه اصلی استفاده کنید:

```text
https://YOUR-DOMAIN.up.railway.app
```

## ۶. تست پس از Deploy

این مسیرها را بررسی کنید:

```text
/health
/readyz
/
/api/v1/overview
```

سپس در Telegram Android، iOS، Desktop و Web این جریان‌ها را تست کنید:

- ورود و Session
- مشاهده و فیلتر سیگنال
- Taken و ثبت اجرای واقعی
- Partial Close و Daily Loss
- Checkout پولی و صفر تومان
- آپلود رسید
- تأیید یا رد سفارش
- تیکت پشتیبانی
- قطع و اتصال SSE
- Redeploy و حفظ داده و رسید

## ۷. نکات سازگاری

- مسیرهای `/api/dashboard` و `/api/action` حذف شده‌اند.
- Clientهای سفارشی باید فقط از `/api/v1` استفاده کنند.
- در Production، نبود Redis یا Storage پایدار با تنظیمات پیش‌فرض باعث توقف امن Startup می‌شود.
