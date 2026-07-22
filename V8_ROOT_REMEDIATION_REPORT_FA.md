# گزارش بازطراحی ریشه‌ای SENTINEL v8.0.0

## خلاصه

این نسخه به‌جای افزودن لایه‌ای جدید روی معماری قبلی، مسیرهای حساس را به یک هستهٔ سطری و تراکنشی منتقل می‌کند. ساختار Legacy فقط برای قابلیت‌های قدیمی ربات و Projection دسترسی کانال باقی مانده است؛ منبع اصلی پوزیشن، ژورنال، ریسک، سفارش، رسید و Entitlement جداول نرمال‌شدهٔ v8 است.

## مشکلاتی که ریشه‌ای بسته شدند

1. Lock سراسری و Sync کل State در عملیات مالی/معاملاتی
2. ثبت دوباره Position، Receipt، Journal، TXID و Approval در Retry یا Race
3. محاسبه ناقص Daily Loss پس از Partial Close
4. Taken/Skipped ناسازگار با Journal
5. Pagination عددی و ناپایدار
6. SSE بدون Cursor/Gap و Reload کامل Overview در هر Event
7. Session وابسته به Bot Token و Origin وابسته به Forwarded Header
8. مسیر API ناشناخته با پاسخ HTML 200
9. `bot.py` مونولیت و Dispatcher شرطی بزرگ
10. Frontend تک‌فایلی و Asset بدون Content Hash
11. نبود قالب واقعی قوانین Prop و Data Freshness
12. نبود Load Smoke و Restore Drill اجباری

## تغییرات معماری

```text
Telegram Facade
└── bot_runtime feature owners

FastAPI Mini App
├── /api/v1 read resources
├── action registry + policy + idempotency
├── SSE / Redis Streams
└── static hashed frontend

Normalized Storage
├── repositories/v2
├── row-level transactions
├── keyset pagination
└── versioned prop rules / events / confidence
```

## محدودیت شفاف

در محیط ساخت فعلی PostgreSQL، Redis، Railway، Telegram و Broker واقعی در دسترس نبودند. بنابراین تست‌های آفلاین کامل اجرا شده‌اند و دو تست Integration خارجی در اجرای محلی Skip می‌شوند؛ Workflow پروژه همان تست‌ها را با سرویس PostgreSQL 16 و Redis 7 اجرا می‌کند. پس از Deploy، Smoke Test زندهٔ Telegram/Railway/Storage/Broker همچنان مرحلهٔ عملیاتی الزامی است.
