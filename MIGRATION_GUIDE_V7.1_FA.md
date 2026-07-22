# راهنمای مهاجرت SENTINEL از v7.0 به v7.1

## 1. پیش‌نیاز

قبل از هر تغییر:

1. از دیتابیس و Railway Volume بکاپ بگیرید.
2. فایل ZIP را Extract کنید؛ خود ZIP را داخل Repository اجرا نکنید.
3. تمام محتویات نسخه 7.1 را جایگزین Repository فعلی کنید.
4. Secretها و فایل `.env` واقعی را داخل GitHub عمومی قرار ندهید.

## 2. تنظیم Railway

```text
Root Directory: خالی
Start Command: python main.py
Target Port: 8080
Healthcheck Path: /readyz
Replica در Polling Mode: 1
```

متغیرهای اصلی:

```env
BOT_TOKEN=...
ADMIN_IDS=...
WEBAPP_URL=https://YOUR-DOMAIN.up.railway.app
WEBAPP_API_ENABLED=true
WEBAPP_AUTH_MAX_AGE_SECONDS=600
WEBAPP_SESSION_SECRET=CHANGE_TO_A_LONG_RANDOM_SECRET
WEBAPP_SESSION_TTL_SECONDS=43200
HEALTH_HOST=0.0.0.0
PORT=8080
RUN_MODE=polling
```

برای ماندگاری داده، PostgreSQL یا Railway Volume الزامی است. در صورت استفاده از فایل محلی بدون Volume، داده با Redeploy از بین می‌رود.

## 3. URL تلگرام

در BotFather، برای Mini App و Menu Button دامنه اصلی را ثبت کنید:

```text
https://YOUR-DOMAIN.up.railway.app
```

نیازی به `/app/` نیست؛ مسیر قدیمی `/app/` برای سازگاری یک نسخه باقی مانده است.

## 4. تغییرات دیتابیس

Schema از نسخه 34/35 به 36 مهاجرت می‌کند و این بخش‌ها افزوده یا تکمیل می‌شوند:

- `trading_accounts`
- `user_positions`
- `position_audit`
- `checkout_quotes`
- `receipt_uploads`
- `miniapp_event_stream`
- `miniapp_onboarding`
- `signal_replays`
- `signal_share_cards`
- `market_regime_history`
- `shift_handoffs`
- `operations_daily_briefs`
- `growth_experiments`
- `experiment_assignments`
- `experiment_events`

مهاجرت خودکار است؛ ولی Rollback دیتابیس Schema 36 به نسخه قبل باید فقط از Backup انجام شود.

## 5. تست بعد از Deploy

به ترتیب تست کنید:

1. `/healthz` پاسخ 200 بدهد.
2. `/readyz` پاسخ `ready: true` بدهد.
3. Mini App از BotFather باز شود.
4. Bootstrap Session و CSRF بدون خطا انجام شود.
5. یک حساب Demo بسازید.
6. یک سیگنال آزمایشی را با Entry/Stop واقعی Taken کنید.
7. پوزیشن در Risk و Journal دیده شود.
8. Partial Close و Full Close را تست کنید.
9. Quote VIP بسازید، رسید تستی ارسال و Order Details را باز کنید.
10. تیکت بسازید و پاسخ را داخل Mini App ببینید.
11. با حساب ادمین، Admin Operations Console را باز کنید.
12. Shift Handoff و یک Experiment Draft ایجاد کنید.

## 6. Rollback

در صورت خطای بحرانی:

1. Runtime Mode را Read-only کنید.
2. نسخه قبلی را Redeploy کنید.
3. دیتابیس نسخه قبلی را از Backup برگردانید.
4. از Restore Drill برای بررسی سلامت Backup استفاده کنید.

فقط Rollback کد بدون Rollback داده ممکن است با Schema جدید ناسازگار باشد.
