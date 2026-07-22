# SENTINEL 8.3.4-rc1

این بسته نسخهٔ **Server-ready Release Candidate** ربات تلگرام و Mini App سنتینل است. علاوه بر سخت‌سازی Docker/Railway، Migration، Webhook، Storage، Redis/PostgreSQL و Release Gate، نسخه 8.3.4 علاوه بر اصلاح فعال‌سازی واقعی Mini App و سبک‌سازی Build روی Railway، یک مرکز حاکمیت عملیات، تأیید دومرحله‌ای تغییرات حساس و Watchdog خودکار بدون سرویس پولی اضافه می‌کند.

نام RC آگاهانه حفظ شده است: کد و بسته برای آپلود آماده‌اند، اما هیچ فایل آفلاینی نمی‌تواند بدون Token، دامنه، PostgreSQL، Redis و Image واقعی سرور ادعای «Production تأییدشده» داشته باشد. Workflow متصل پروژه این تأییدها را اجباری می‌کند.

## حاکمیت ادمین و Watchdog بدون هزینه

- تغییرات حساس امنیت، ریسک، حریم خصوصی، API و Presetها مستقیم اعمال نمی‌شوند و وارد صف تأیید می‌شوند.
- عملیات بحرانی دو تأیید مستقل می‌خواهند؛ سازنده درخواست نمی‌تواند درخواست بحرانی خودش را عادی تأیید کند.
- Watchdog هر دو دقیقه صف‌ها و سلامت عملیات را بررسی می‌کند و کانال‌های سالم را برای جلوگیری از مصرف اضافه API هر ده دقیقه Probe می‌کند.
- هیچ API پولی یا سرویس اشتراکی جدیدی برای این بخش لازم نیست.

## بررسی آفلاین

```bash
python scripts/staging_smoke.py --offline
python -m pytest -q
python scripts/quality_gate.py \
  --release-channel candidate \
  --full-suite \
  --candidate-line-threshold 24 \
  --candidate-critical-threshold 72 \
  --known-handlers 434
```

در محیط فاقد `python-telegram-bot`، فایل `tests/conftest.py` فقط برای تست منطق غیرشبکه‌ای یک Shim محدود ایجاد می‌کند. این Shim وارد Runtime نمی‌شود.

## ساخت Docker

ساخت Runtime سبک برای Railway و سرور:

```bash
docker build --no-cache -t sentinel:8.3.4-rc1 .
```

این Dockerfile فقط وابستگی‌های Runtime، اعتبارسنجی Release، Compile و `main.py --check` را اجرا می‌کند. تست‌ها و ابزارهای توسعه داخل Image نهایی نصب نمی‌شوند تا Build روی Railway به‌علت کمبود زمان یا منابع لغو نشود.

ساخت کامل Quality Image در CI یا سیستم توسعه:

```bash
docker build --no-cache -f Dockerfile.quality -t sentinel-quality:8.3.4-rc1 .
```

`Dockerfile.quality` شامل Pytest، Coverage، Ruff، Bandit، Mypy، JavaScript، Dependency Gate و Release Gate است و GitHub Actions به‌صورت صریح همین فایل را می‌سازد.

## Lock کامل Hashدار

روی Linux و Python 3.12 با اینترنت:

```bash
python -m pip install \
  "pip==25.1.1" \
  "setuptools==80.9.0" \
  "wheel==0.45.1" \
  "pip-tools==7.6.0"
python scripts/generate_dependency_locks.py
python -m pip install --require-hashes -r requirements.lock.txt
python -m pip install --require-hashes -r requirements-dev.lock.txt
```

سپس:

```bash
docker build --no-cache \
  -f Dockerfile.quality \
  --build-arg REQUIRE_HASH_LOCK=1 \
  -t sentinel-quality:production .
```

GitHub Actions این فرایند را روی Python 3.12 انجام می‌دهد، تست‌های PostgreSQL و Redis را بدون Skip اجرا می‌کند و Docker Image را بدون Cache می‌سازد.

## Railway

1. فایل ZIP را در GitHub قرار دهید یا Repository را به Railway متصل کنید.
2. PostgreSQL، Redis و در صورت نیاز Volume یا S3/R2 خصوصی اضافه کنید.
3. متغیرهای `.env.example` را در Railway Variables وارد کنید.
4. برای یک Replica می‌توان از Polling استفاده کرد؛ برای چند Replica از Webhook استفاده کنید.
5. `railway.toml` فایل Runtime سبک `Dockerfile` را انتخاب می‌کند و از Docker `ENTRYPOINT` و `CMD` استفاده می‌کند؛ Start Command دستی نگذارید.
6. Pre-deploy Migration با Lock اجرا می‌شود.
7. Health Check روی `/readyz` قرار دارد.

پیش از بازکردن دسترسی کاربران:

```bash
python scripts/server_preflight.py
python scripts/postdeploy_smoke.py --base-url https://YOUR-DOMAIN
python scripts/staging_smoke.py --live
```

## کنترل‌های مهم نسخه 8.3

- Migration بدون ID با شناسه پایدار و غیرتکراری
- عدم ثبت Marker موفق در Migration ناقص
- امکان اجرای مجدد امن Migration شکست‌خورده
- ذخیره پایدار Telegram Update پیش از پاسخ HTTP 200
- Deduplication بر اساس `update_id`
- Retry، stale recovery و Dead Letter با سقف قطعی تلاش و انتقال Updateهای exhausted به `dead`
- Queue محدود و کنترل Backpressure
- Readiness برای ثبت Webhook، Queue، Redis، Migration و Storage
- اجرای Container با کاربر non-root و `umask 077`
- Allowlist برای مسیرهای Volume و جلوگیری از `chown` خطرناک
- Receipt quota، MIME validation، S3 private encryption و تفکیک NotFound از Storage Outage
- Session/initData replay protection و Secret Rotation
- Fingerprint کامل سورس، تست‌ها، CI، Docker و Restore Runtime

## فایل‌های عملیاتی

- `SERVER_UPLOAD_GUIDE_FA.md`
- `IMPLEMENTATION_STATUS_V8.3.1_RC1_FA.md`
- `RELEASE_NOTES_V8.3.1_RC1_FA.md`
- `PRODUCTION_DEPLOYMENT_CHECKLIST_V8.2_FA.md`
- `RAILWAY_ENVIRONMENT_CHECKLIST_FA.md`
- `TELEGRAM_SMOKE_CHECKLIST_FA.md`
- `POSTGRESQL_CHECKLIST_FA.md`
- `REDIS_CHECKLIST_FA.md`
- `S3_SECURITY_CHECKLIST_FA.md`
- `SECRET_ROTATION_GUIDE_FA.md`
- `MIGRATION_AND_RECOVERY_GUIDE_V8.2_FA.md`
