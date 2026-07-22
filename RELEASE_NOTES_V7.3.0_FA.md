# یادداشت انتشار SENTINEL v7.3.0

نسخه ۷.۳ یک انتشار اصلاحی عمیق برای آماده‌سازی Mini App و هسته ربات جهت استفاده مالی کنترل‌شده است. این نسخه هر ۱۶ ایراد ممیزی P0/P1/P2 را به مسیر اجرایی، تست یا کنترل استقرار متصل می‌کند.

## اصلاحات حیاتی P0

1. مسیر خواندن Mini App از مسیر نوشتن دیتابیس جدا شد. Endpointهای GET از Repository خواندنی و Snapshotهای محدود به Section استفاده می‌کنند و State Version را افزایش نمی‌دهند.
2. قوانین ریسک به Hard Block و Soft Warning تفکیک شدند. نقض Daily Loss، Max Loss، وضعیت بسته یا منقضی سیگنال و Stop نامعتبر قابل Override نیست.
3. رخدادهای سود و زیان در `position_pnl_events` ثبت می‌شوند و Partial Close، کارمزد، کمیسیون و Swap در محاسبات روزانه حساب پراپ لحاظ می‌شوند.
4. شمارنده فروش VIP فقط بر اساس سفارش Approved افزایش می‌یابد و اسکریپت `scripts/reconcile_vip_sales.py` برای بازسازی آمار وجود دارد.
5. رسید پرداخت به Storage پایدار S3/R2 یا Railway Volume منتقل می‌شود. Production در نبود Storage پایدار Fail Closed است.
6. خروجی سفارش کاربر از مدل داخلی و خروجی ادمین جدا شده و مسیر فایل، کلید Object Storage و یادداشت‌های مدیریتی افشا نمی‌شوند.
7. سازگاری Telegram Web اصلاح شد: Cookie امن با `SameSite=None`، CSP مبتنی بر `frame-ancestors`، کنترل Same-Origin و حذف X-Frame-Options متعارض.
8. Checkout صفر تومان بدون رسید جعلی، با Audit، Idempotency، فعال‌سازی VIP و ثبت فروش دقیق انجام می‌شود.

## اصلاحات معماری و مقیاس‌پذیری P1

9. ثبت Handlerها به Route Plan و Registry اظهارنامه‌ای منتقل شد و طول `build_application` محدود شد. Callbackها در فایل مستقل نگهداری می‌شوند.
10. SSE از `Last-Event-ID` پشتیبانی می‌کند؛ Cursor در Client ذخیره و Event تکراری حذف می‌شود.
11. سیگنال، ژورنال، تقویم، سفارش و تیکت دارای Cursor Pagination، جست‌وجو و فیلتر Server-side هستند.
12. APIهای قدیمی `/api/dashboard` و `/api/action` از FastAPI و سرور fallback حذف شدند. فقط `/api/v1` پشتیبانی می‌شود.
13. Idempotency دارای Fingerprint درخواست، TTL، Replay، Conflict Detection و هماهنگی Redis بین Replicaها است. رکورد تراکنشی دیتابیس مرجع نهایی است.
14. Production Mini App به‌صورت پیش‌فرض Redis، دیتابیس پایدار و Receipt Storage پایدار را اجباری می‌کند.

## اصلاحات کیفیت P2

15. Design Tokenهای واحد برای Primary، Danger، Warning، Success و Surface اعمال شدند و Aliasهای ناقص CSS حذف شدند.
16. فایل‌های JavaScript، CSS و تصاویر برند با Content Hash سرو می‌شوند و Cache Immutable فقط برای فایل‌های Hash‌شده فعال است.

## کنترل کیفیت

- Schema دیتابیس: ۳۸
- API: FastAPI نسخه‌بندی‌شده
- Mini App: PWA دو زبانه، RTL/LTR و مستقل از ربات
- تست‌های رگرسیون اختصاصی برای ۱۶ مورد ممیزی اضافه شده است.
- بررسی زنده Telegram، Railway، Redis، PostgreSQL، Storage و Providerهای بازار پس از Deploy همچنان الزامی است.
