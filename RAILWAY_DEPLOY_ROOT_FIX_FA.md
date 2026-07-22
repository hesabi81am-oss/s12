# راهنمای استقرار اصلاح‌شده Railway

## فایل‌ها را درست وارد GitHub کنید

فایل ZIP را به‌عنوان یک فایل داخل مخزن قرار ندهید. ابتدا ZIP را Extract کنید و تمام
محتویات آن را مستقیماً در ریشهٔ شاخه `main` آپلود کنید. در صفحهٔ اصلی مخزن باید
فایل‌های `Dockerfile`، `railway.toml`، `railpack.json` و `main.py` دیده شوند.

## تنظیم Build

- Root Directory: خالی یا `/`
- Config File Path: خالی یا `/railway.toml`
- Custom Build Command: خالی
- Custom Start Command: خالی
- Variable اجباری تشخیص Dockerfile: `RAILWAY_DOCKERFILE_PATH=Dockerfile`

مسیر اصلی Dockerfile است. اگر Railway به هر دلیل Railpack را انتخاب کند، فایل
`railpack.json` و `Procfile` مسیر پشتیبان را با Python 3.12.13 و اجرای `python main.py`
فراهم می‌کنند.

## دامنه و پورت Mini App

```text
PORT=8080
HEALTH_PORT=8080
HEALTH_HOST=0.0.0.0
WEBAPP_URL=https://s-10-production.up.railway.app/app
WEBAPP_ALLOWED_ORIGINS=https://s-10-production.up.railway.app
WEBAPP_API_ENABLED=true
```

برای یک Replica، `RUN_MODE=polling` ساده‌تر است. برای Webhook از مقادیر زیر استفاده
کنید و یک Secret تصادفی مستقل بسازید:

```text
RUN_MODE=webhook
WEBHOOK_URL=https://s-10-production.up.railway.app
WEBHOOK_PATH=telegram
WEBHOOK_SECRET_TOKEN=<RANDOM_SECRET>
```

## متغیرهای هویتی و امنیتی لازم

```text
BOT_TOKEN=<TOKEN_FROM_BOTFATHER>
ADMIN_IDS=<NUMERIC_TELEGRAM_USER_ID>
PUBLIC_CHANNEL_ID=<CHANNEL_ID_STARTING_WITH_-100>
PRIVATE_CHANNEL_ID=<DIFFERENT_CHANNEL_ID_STARTING_WITH_-100>
WEBAPP_SESSION_SECRET=<UNIQUE_RANDOM_32_PLUS_CHARS>
SENSITIVE_DATA_KEY=<DIFFERENT_RANDOM_32_PLUS_CHARS>
BACKUP_ENCRYPTION_KEY=<DIFFERENT_RANDOM_32_PLUS_CHARS>
WEBAPP_SESSION_KEY_VERSION=v1
BACKUP_KEY_VERSION=v1
BOT_TIMEZONE=Asia/Tehran
```

برای Production، PostgreSQL و Redis را به پروژه اضافه و `DATABASE_URL` و `REDIS_URL`
را به‌صورت Reference Variable متصل کنید. بدون Volume یا S3، ذخیره رسید پرداخت پایدار
نیست.

## کنترل بعد از Deploy

- `https://s-10-production.up.railway.app/healthz` باید HTTP 200 بدهد.
- `https://s-10-production.up.railway.app/readyz` باید HTTP 200 بدهد.
- Mini App باید از `https://s-10-production.up.railway.app/app` باز شود.
