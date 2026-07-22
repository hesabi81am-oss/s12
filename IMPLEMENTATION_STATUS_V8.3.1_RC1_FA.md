# وضعیت پیاده‌سازی SENTINEL 8.3.1-rc1

## تکمیل‌شده و تست‌شده در بسته

- اصلاح Migration شناسه‌های خالی و جلوگیری از مقدار `"None"`
- Fail-closed شدن Migration و عدم ثبت Marker در صورت خطا
- Reconciliation تعداد و شناسه‌های منتقل‌شده
- Resume-safe شدن Migration پس از خطای میانی
- Advisory Lock در PostgreSQL و File Lock در SQLite
- ذخیره پایدار و Deduplication Telegram Update
- Queue محدود، Retry، stale recovery و Dead Letter
- اجرای قطعی سقف Retry برای Updateهای stale/queued/failed و انتقال خودکار به Dead Letter
- جلوگیری از Queue شدن مجدد Update تمام‌شده از نظر Retry هنگام خروج Worker
- Readiness ثبت Webhook و سلامت صف
- Retention برای Updateهای نهایی‌شده
- اصلاح Build Context و وابستگی قطعی Runtime به Quality Stage
- حفظ Docker Entry Point در Railway
- اجرای non-root، `umask 077` و Allowlist مسیرهای Volume
- Permission پوشه Receipt، Database، Backup، Log و Persistence
- Source Fingerprint شامل Runtime، تست، CI، Docker و Restore Script
- CI برای تولید Lock کامل Hashدار روی Python 3.12
- CI با PostgreSQL و Redis واقعی و ممنوعیت Skip
- Mini App version/cache busting برای 8.3.1-rc1
- تفکیک خطای S3 NotFound از Storage Outage
- Server Preflight و Post-deploy Smoke

## نتیجه تست محیط آفلاین

- تست‌های منطقی و ساختاری: بدون شکست
- PostgreSQL واقعی: نیازمند `TEST_DATABASE_URL`
- Redis واقعی: نیازمند `TEST_REDIS_URL`
- Telegram واقعی: نیازمند Bot Token و کانال Staging
- Docker واقعی: نیازمند Docker Engine
- Lock Hashدار: نیازمند دسترسی PyPI روی Python 3.12

Production Attestation فقط در محیطی صادر می‌شود که هیچ مورد Deferred یا Skip باقی نمانده باشد.
