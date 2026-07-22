# یادداشت انتشار SENTINEL v7.1.0 — Trading & Risk OS

## هدف نسخه

نسخه 7.1.0 پاسخ مستقیم به ممیزی‌های چهارمرحله‌ای محصول، Mini App و کد است. تمرکز این نسخه افزودن منوهای نمایشی نبوده؛ بلکه تکمیل زنجیره واقعی زیر بوده است:

```text
Signal → Decision → Actual Execution → Risk Check → Position → Journal → Result → Analytics
```

## اصلاحات حیاتی P0

- مدل مستقل و مرجع `user_positions` برای ذخیره اجرای واقعی معامله کاربر.
- محاسبه ریسک باز و روزانه از پوزیشن واقعی، نه درصد عمومی سیگنال.
- محاسبه روز معاملاتی بر اساس `opened_at` و Timezone حساب.
- محدودیت سخت ریسک روزانه، ریسک باز و تعداد معاملات؛ Override نمی‌تواند سقف‌های سخت را دور بزند.
- Modal اجرای واقعی شامل حساب، Entry واقعی، Stop واقعی، حجم، درصد ریسک و تأیید صریح.
- پشتیبانی ساختاریافته از Entry Range و Planned/Actual Fill.
- تغییر Taken به Skipped/Watching باعث Void شدن پوزیشن و ژورنال مرتبط می‌شود؛ رکورد حذف نمی‌شود و Audit Trail باقی می‌ماند.
- بستن کامل و بخشی پوزیشن با همگام‌سازی ژورنال، هزینه، کمیسیون و Swap.
- Quote قطعی و زمان‌دار برای کارت و USDT، اتصال سفارش به Quote و جلوگیری از استفاده دوباره.
- بارگذاری رسید با `multipart/form-data`، بررسی واقعی تصویر با Pillow، حذف EXIF، Re-encode و محدودیت امن حجم.
- لغو سفارش Pending، مشاهده دلیل رد و ارسال مجدد فقط با Quote تازه.

## معماری و امنیت P1

- مهاجرت Mini App API به FastAPI.
- API تفکیک‌شده و نسخه‌دار `/api/v1/...` برای Overview، Signals، Risk، Journal، Market، Calendar، Orders، Tickets و Track Record.
- Session امضاشده در Cookie امن و HttpOnly پس از اعتبارسنجی کوتاه‌مدت Telegram initData.
- CSRF Token برای تمام عملیات تغییردهنده.
- پاسخ خطای ساختاریافته، Request ID، GZip و CSP سخت‌گیرانه.
- SSE برای تغییرات سیگنال، پوزیشن، سفارش و تیکت؛ Polling فقط Fallback است.
- Assetهای نسخه‌دار و Cache امن Service Worker.
- حذف Assetهای قدیمی و استفاده از WebP برای کاهش بار اولیه.
- ناوبری پنج‌گانه خواناتر و Touch Target استاندارد.

## تجربه معامله‌گری

- Signal Decision Center با همه Entryها، Targetها، R/R، Session، Revision و قیمت فعلی.
- Pre-Trade Safety Gate سه‌حالته سبز/زرد/قرمز با دلایل شفاف.
- Late Entry Calculator با R/R جدید، فاصله تا Entry و حجم اصلاح‌شده.
- Multi-Account Risk OS برای حساب شخصی، Demo، Prop Challenge و Funded.
- What-if Simulator، Prop Firm Snapshot و Correlation Concentration.
- Signal Revision Inbox و تأیید تغییرات مهم.
- Verified Track Record Explorer با Average R، Drawdown، Sample Size و Evidence Hash.
- Signal Replay & Post-Mortem با Timeline انتشار، ویرایش و نتیجه.
- Market Regime Engine با طبقه‌بندی شفاف و عملکرد هر رژیم.
- کارت اشتراک عمومی شفاف که زیان را مخفی نمی‌کند و Evidence Hash دارد.

## ژورنال و تحلیل رفتاری

- Journal Autopilot برای پوزیشن‌های واقعی.
- ژورنال Immutable با Void/Archive به‌جای حذف تاریخچه.
- Partial Close، هزینه‌ها، MAE/MFE و خروجی CSV.
- ورود گزارش MT4/MT5/بروکر با جلوگیری از Ticket تکراری.
- Smart Journal Review شامل Slippage، Late-entry loss rate و الگوهای رفتاری.

## تجربه کاربر و رشد

- Smart Onboarding با سطح تجربه، بازار، اندازه حساب، تحمل ریسک و هدف.
- تنظیم خودکار حساب پیش‌فرض و Risk Plan بر اساس Onboarding.
- تقویم اقتصادی Native با ارزها، اهمیت، Reminder و Actual Alert.
- Smart Notification Center، Search سراسری و Deep Link داخلی.
- فارسی و انگلیسی مستقل، RTL/LTR و Labelهای واقعی فرم.
- Admin Operations Console جدا از حساب کاربر.
- Shift Handoff با State Machine و تاریخچه قابل ممیزی.
- Daily Operations Brief برای سفارش، تیکت، رخداد، تسک و کمپین.
- Experiment Lab با Holdout، تخصیص پایدار، Conversion Window، Minimum Sample، Stop-loss و Incremental Conversion.

## مواردی که عمداً فعال نشده‌اند

- Auto Trading و Copy Trading مستقیم.
- شبکه اجتماعی داخلی.
- چت‌بات AI عمومی بدون کاربرد تخصصی.
- White-label چندمستاجری کامل؛ فقط متغیر پایه رزرو شده و تا جداسازی واقعی Tenant/Data فعال نمی‌شود.

این موارد مطابق ممیزی، در این مرحله ریسک و پیچیدگی بیشتری از ارزش ایجاد می‌کنند.

## نسخه دیتابیس

```text
Schema Version: 36
Application Version: 7.1.0
```

مهاجرت داده هنگام شروع برنامه به‌صورت خودکار انجام می‌شود؛ با این حال پیش از Deploy از دیتابیس نسخه 7.0 بکاپ بگیرید.
