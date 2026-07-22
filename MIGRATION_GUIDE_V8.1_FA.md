# راهنمای ارتقا از 8.0.0 به 8.1.0

1. از Database، رسیدها و تنظیمات Environment Backup بگیرید.
2. Secretهای مستقل را با `scripts/generate_secrets.py` بسازید.
3. `WEBAPP_SESSION_SECRET` قبلی نمونه یا مشترک را تعویض کنید؛ همه Sessionهای قبلی عمداً بی‌اعتبار می‌شوند.
4. `SENSITIVE_DATA_KEY` و `BACKUP_ENCRYPTION_KEY` را در Production تنظیم کنید.
5. در Webhook، دیگر Port دوم نسازید. `WEBHOOK_URL` را روی دامنه FastAPI و `WEBHOOK_PATH` را روی مسیر امن تنظیم کنید.
6. `requirements.lock.txt` مبنای نصب است.
7. `python scripts/preflight.py` و سپس `python main.py --check` را اجرا کنید.
8. ابتدا در Staging Deploy و چرخه سیگنال، پرداخت، Redis، PostgreSQL و Restore را آزمایش کنید.
9. پس از سبزشدن `/readyz` ترافیک Production را منتقل کنید.

تغییرات ناسازگار عمدی: Sessionهای امضاشده با Secret قبلی پس از Rotation معتبر نیستند؛ این رفتار امنیتی مورد انتظار است.
