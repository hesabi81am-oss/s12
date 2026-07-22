# راهنمای آپلود SENTINEL روی Railway

## ۱. سرویس‌ها

- یک Railway Service برای ربات/Mini App
- PostgreSQL
- Redis
- Volume یا S3/R2 خصوصی برای Receipt و Backup

## ۲. حالت اجرا

- یک Replica: `RUN_MODE=polling` و `SENTINEL_REPLICA_COUNT=1`
- چند Replica: `RUN_MODE=webhook`، دامنه HTTPS، `WEBHOOK_URL` و Secret مستقل

## ۳. متغیرهای اجباری

- `BOT_TOKEN`
- `ADMIN_IDS`
- `WEBAPP_SESSION_SECRET`
- `SENSITIVE_DATA_KEY`
- `BACKUP_ENCRYPTION_KEY`
- `DATABASE_URL`
- `REDIS_URL`
- `WEBAPP_URL`
- در Webhook: `WEBHOOK_URL` و `WEBHOOK_SECRET_TOKEN`
- Storage Receipt از طریق Volume یا S3/R2

سه کلید رمزنگاری باید مستقل باشند. با دستور زیر تولید شوند:

```bash
python scripts/generate_secrets.py
```

## ۴. Migration

اگر داده Legacy وجود دارد، پیش از اولین Migration PostgreSQL این مقادیر را ثبت کنید:

- `MIGRATION_BACKUP_REFERENCE`
- `MIGRATION_BACKUP_SHA256`
- `MIGRATION_BACKUP_CREATED_AT`
- `MIGRATION_BACKUP_DATABASE_FINGERPRINT`

Fingerprint:

```bash
python scripts/database_fingerprint.py --database-url "$DATABASE_URL"
```

## ۵. کنترل قبل و بعد از Deploy

```bash
python scripts/server_preflight.py
python scripts/postdeploy_smoke.py --base-url https://YOUR-DOMAIN
python scripts/staging_smoke.py --live
```

## ۶. ممنوعیت انتشار عمومی

تا زمانی که `/readyz` پاسخ 200 ندهد، Telegram Smoke پاس نشود، Backup Restore آزمایش نشود و Logها بدون خطای Critical نباشند، کانال اصلی و پرداخت واقعی متصل نشوند.
