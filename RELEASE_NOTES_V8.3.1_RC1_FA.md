# یادداشت انتشار SENTINEL 8.3.1-rc1

## اصلاحات حیاتی

- رفع برخورد IDهای خالی در Migration
- توقف کامل Migration ناقص و امکان Resume امن
- Deduplication پایدار Webhook بر اساس Telegram `update_id`
- ذخیره Update پیش از پاسخ موفق به Telegram
- Queue محدود، Retry و Dead Letter
- رفع Retry نامحدود Updateهای گیرکرده در وضعیت `processing` پس از Crash
- Dead-letter شدن Update پس از رسیدن دقیق به `TELEGRAM_UPDATE_MAX_ATTEMPTS`
- جلوگیری از Requeue شدن Update exhausted در `release_worker`
- جلوگیری از Ready شدن Webhook پیش از موفقیت `setWebhook`
- اصلاح Permission و Allowlist Volume در Docker Entry Point
- اصلاح زنجیره Lock، CI، Build Manifest و Source Fingerprint

## امنیت و عملیات

- InitData replay protection
- Secret independence و Rotation
- Receipt quota و Retention
- S3 private server-side encryption
- تشخیص Storage outage به‌جای نمایش اشتباه «فایل پیدا نشد»
- Correlation ID و Structured Logging
- Readiness برای Redis، Migration، Receipt Storage و Telegram Delivery

## ابزارهای جدید

- `scripts/generate_dependency_locks.py`
- `scripts/server_preflight.py`
- `scripts/postdeploy_smoke.py`
- `scripts/database_fingerprint.py`

این نسخه برای Staging و آپلود سرور آماده است؛ تأیید نهایی Production باید روی سرویس واقعی اجرا شود.
