# یادداشت انتشار SENTINEL 8.3.3-rc1

این نسخه نتیجه بازبینی چهارمرحله‌ای بسته 8.3.2 از ZIP تا مسیر فعال‌سازی Mini App است.

## اصلاحات قطعی

- کلید `WEBAPP_API_ENABLED` اکنون Kill Switch واقعی است.
- وقتی Mini App غیرفعال باشد، دکمه Web App در تلگرام نمایش داده نمی‌شود.
- وقتی Mini App غیرفعال باشد، Static UI و `/api/*` پاسخ 404 می‌دهند.
- مسیرهای Health، Metrics و Webhook برای پایش و دریافت Update فعال باقی می‌مانند.
- مبنای واقعی Handlerها از 426 به 434 اصلاح شد.
- تست‌های Regression برای وضعیت روشن/خاموش Mini App، HTTPS، Static Traversal و Handler baseline اضافه شد.

## محدودیت تأیید

این نسخه Release Candidate است. تأیید Production نیازمند اجرای واقعی Python 3.12، `python-telegram-bot==22.8`، PostgreSQL، Redis، Docker و Telegram Staging است.
