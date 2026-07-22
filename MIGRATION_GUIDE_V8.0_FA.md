# راهنمای مهاجرت SENTINEL v8.0.0

این نسخه یک ارتقای معمولی نیست؛ هستهٔ Mini App و جریان‌های مالی/معاملاتی به ذخیره‌سازی سطری و نسخه‌بندی‌شده منتقل شده‌اند. پیش از جایگزینی نسخهٔ فعال، از دیتابیس و فایل‌های رسید نسخهٔ پشتیبان بگیرید.

## ۱. زیرساخت الزامی Production

برای Railway در محیط Production این موارد باید متصل باشند:

- PostgreSQL و متغیر `DATABASE_URL`
- Redis و متغیر `REDIS_URL`
- فضای پایدار رسیدها: R2/S3 یا Railway Volume
- راز مستقل `WEBAPP_SESSION_SECRET` با حداقل ۳۲ کاراکتر
- `WEBAPP_URL` با دامنهٔ HTTPS واقعی

اجرای چند Replica فقط با PostgreSQL، Redis و حالت Webhook مجاز است. در حالت Polling تعداد Replica باید دقیقاً یک باشد.

## ۲. متغیرهای کلیدی

```env
BOT_TOKEN=...
ADMIN_IDS=...
WEBAPP_URL=https://YOUR-DOMAIN.up.railway.app
WEBAPP_API_ENABLED=true
WEBAPP_SESSION_SECRET=GENERATE_A_LONG_RANDOM_SECRET
WEBAPP_AUTH_MAX_AGE_SECONDS=600
WEBAPP_SESSION_TTL_SECONDS=43200

DATABASE_URL=postgresql://...
REDIS_URL=redis://...
TRUSTED_PROXY_IPS=PRIVATE_PROXY_IP_OR_CIDR

REQUIRE_PERSISTENT_STORAGE=true
REQUIRE_REDIS_FOR_PRODUCTION=true
REQUIRE_PERSISTENT_RECEIPTS=true
ALLOW_EPHEMERAL_STORAGE=false
ALLOW_LOCAL_RATE_LIMIT=false

RUN_MODE=polling
HEALTH_HOST=0.0.0.0
PORT=8080
```

برای اجرای چند Replica:

```env
RUN_MODE=webhook
WEBHOOK_URL=https://YOUR-DOMAIN.up.railway.app
WEBHOOK_PATH=telegram
WEBHOOK_SECRET_TOKEN=GENERATE_A_RANDOM_SECRET
```

## ۳. رسید پرداخت

روش پیشنهادی R2/S3:

```env
RECEIPT_S3_BUCKET=...
RECEIPT_S3_ENDPOINT=...
RECEIPT_S3_REGION=auto
RECEIPT_S3_ACCESS_KEY_ID=...
RECEIPT_S3_SECRET_ACCESS_KEY=...
RECEIPT_S3_PREFIX=sentinel/receipts
RECEIPT_S3_SERVER_SIDE_ENCRYPTION=AES256
```

یا با Railway Volume:

```env
RECEIPT_STORAGE_DIR=/data/payment_receipts
```

## ۴. تنظیم Railway

```text
Root Directory: خالی
Start Command: python main.py
Target Port: 8080
Healthcheck Path: /readyz
```

آدرس BotFather:

```text
https://YOUR-DOMAIN.up.railway.app
```

## ۵. کنترل قبل از انتشار

```bash
python scripts/quality_gate.py --proof QUALITY_PROOF.json
python -m scripts.ops.load_smoke --operations 40 --workers 8
python scripts/release_gate.py
```

برای Smoke Test واقعی کانال‌های آزمایشی:

```bash
python scripts/staging_smoke.py --live
```

## ۶. تست بازیابی

یک Backup معتبر را در محیط جدا آزمایش کنید:

```bash
python -m scripts.ops.dr_drill /path/to/backup.sqlite3 --no-record
```

## ۷. اتصال اختیاری بروکر

اتصال بروکر کاملاً فقط‌خواندنی است و هیچ Endpoint معامله‌ای ندارد:

```env
BROKER_READONLY_BASE_URL=https://private-bridge.example.com
BROKER_READONLY_API_KEY=...
BROKER_READONLY_SECRET=...
```
