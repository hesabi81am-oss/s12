# یادداشت انتشار SENTINEL v8.0.0

## بازطراحی ریشه‌ای داده و تراکنش

- Repositoryهای سطری برای حساب، پوزیشن، ژورنال، سیگنال، سفارش، رسید، تیکت، تنظیمات و Eventها
- حذف Lock سراسری از جریان‌های اصلی مالی و معاملاتی
- تراکنش‌های اتمیک برای Quote، سفارش، رسید، تأیید پرداخت و Entitlement
- مرزهای Unique و Row Lock برای جلوگیری از پوزیشن، رسید، TXID، ژورنال و تأیید تکراری
- Keyset Pagination پایدار بر پایهٔ `created_at + id`

## مدیریت ریسک و Prop Firm

- Rule Engine نسخه‌دار با Hard Block و Soft Warning
- ثبت PNL Event برای Partial Close، کمیسیون، Swap و Fee
- Snapshot روزانه و High-water Mark
- قالب قوانین Static و Trailing و امکان ساخت قالب سفارشی توسط ادمین
- Data Source، Confidence و Freshness برای داده‌های حساب
- اتصال اختیاری فقط‌خواندنی MT5/Broker

## Mini App

- Frontend ماژولار و Assetهای Hash‌شده
- پنج بخش اصلی: خانه، سیگنال، ریسک، ژورنال و بیشتر
- Signal Decision Center، Late Entry و Revision Replay
- Multi-account Risk OS، What-if و Correlation آماری
- Checkout، رسید، سفارش و پشتیبانی Native
- Focus Trap، Telegram BackButton، Reduced Motion و حداقل Touch Target
- SSE با Cursor، Gap Detection و Refresh هدفمند
- مدیریت قالب قوانین پراپ از پنل ادمین Mini App

## امنیت و عملیات

- Session Secret مستقل از Bot Token
- CSRF بر پایهٔ Canonical Origin
- HSTS و سیاست Frame مخصوص Telegram
- `/api/*` ناشناخته با JSON 404 و API قدیمی با 410
- Idempotency اجباری برای تمام Mutationها
- Redis Streams برای رویدادهای چند Replica
- Metricهای API، تراکنش، Action، SSE، Event Lag و Gap
- Load Smoke، DR Drill و CI دارای PostgreSQL/Redis

## سازگاری ربات

- `bot.py` به Facade کوچک تبدیل شد و قابلیت‌ها در `bot_runtime` مالک فیزیکی مستقل دارند.
- تعداد Handlerهای Telegram حفظ شده است.
- Entitlement نرمال‌شده منبع اصلی است و برای کنترل کانال به ساختار قدیمی Project می‌شود.
