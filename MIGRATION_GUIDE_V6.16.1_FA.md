# راهنمای استقرار SENTINEL v6.16.1 روی Railway

1. فایل‌های این نسخه را در ریشه Repository آپلود کنید.
2. Start Command را روی `python main.py` نگه دارید.
3. Target Port را `8080` انتخاب کنید.
4. متغیرهای زیر را تنظیم کنید:

```env
WEBAPP_URL=https://YOUR-DOMAIN.up.railway.app
WEBAPP_API_ENABLED=true
HEALTH_HOST=0.0.0.0
PORT=8080
RUN_MODE=polling
```

5. آدرس پیشنهادی BotFather همان دامنه اصلی است. مسیر `/app/` نیز برای سازگاری کار می‌کند.
6. پس از Deploy، ابتدا `/readyz` و سپس دامنه اصلی را آزمایش کنید.
