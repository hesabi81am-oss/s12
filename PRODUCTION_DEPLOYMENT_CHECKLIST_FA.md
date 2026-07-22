# چک‌لیست انتشار Production — SENTINEL 8.1.0

## ۱. Secrets و هویت

- [ ] `BOT_TOKEN` واقعی و متعلق به Bot موردنظر است.
- [ ] `ADMIN_IDS` فقط شامل مدیران قطعی است.
- [ ] پنج Secret مستقل با `python scripts/generate_secrets.py` تولید شده‌اند.
- [ ] Secretها در Git، ZIP، Log یا Screenshot قرار ندارند.
- [ ] `WEBAPP_SESSION_SECRET`، `SENSITIVE_DATA_KEY` و `BACKUP_ENCRYPTION_KEY` مستقل‌اند.
- [ ] در Webhook، `WEBHOOK_SECRET_TOKEN` تنظیم شده است.

## ۲. زیرساخت

- [ ] PostgreSQL متصل و Migration روی Database خالی و کپی Staging اجرا شده است.
- [ ] Redis متصل و Readiness آن `healthy=true` نشان می‌دهد.
- [ ] Volume دائمی روی `/data` متصل است یا S3 برای رسیدها تنظیم شده است.
- [ ] Backup در Storage مستقل از Container ذخیره می‌شود.
- [ ] `REQUIRE_PERSISTENT_STORAGE=true` و `STRICT_SHARED_STATE=true` هستند.

## ۳. حالت اجرا

- [ ] Polling فقط با یک Replica اجرا می‌شود.
- [ ] Webhook روی همان دامنه/PORT FastAPI تنظیم شده است.
- [ ] `getWebhookInfo` همان URL نهایی را نشان می‌دهد.
- [ ] `/healthz` پاسخ 200 و `/readyz` پاسخ 200 می‌دهد.
- [ ] `/metrics` بدون Token پاسخ 403 می‌دهد.

## ۴. Smoke Test تلگرام

- [ ] `/start` و انتخاب زبان فارسی/انگلیسی
- [ ] منوی کاربر، Back و Cancel تمام Conversationها
- [ ] ارسال BUY و SELL، ویرایش، لغو، TP، SL و Partial Close
- [ ] تصویر سیگنال و Caption در کانال آزمایشی
- [ ] عضویت اجباری، Broadcast و اعلان
- [ ] دسترسی کاربر عادی به عملیات Admin رد می‌شود.
- [ ] حذف Permission مدیر فوراً در درخواست بعدی اعمال می‌شود.

## ۵. پرداخت و VIP

- [ ] ایجاد Quote و انقضا
- [ ] آپلود JPG/PNG/WebP معتبر
- [ ] رد MIME/پسوند جعلی و فایل بیش‌ازحد بزرگ
- [ ] تأیید/رد رسید و جلوگیری از Approval یا TXID تکراری
- [ ] فعال‌سازی، تمدید و انقضای VIP
- [ ] شمارش فروش فقط از سفارش Approved
- [ ] تست هم‌زمانی تأیید رسید توسط دو مدیر

## ۶. ریسک و سیگنال

- [ ] BUY/SELL، Entry تکی/Range/چند Entry و چند TP
- [ ] حداقل R:R، سقف ریسک باز و روزانه
- [ ] سه ضرر متوالی، سیگنال مخالف و همبستگی
- [ ] خبر مهم/خیلی مهم، منطقه زمانی و Fail-closed Provider
- [ ] تطبیق اعداد پنج داشبورد ریسک با Ledger

## ۷. Backup، Monitoring و Rollback

- [ ] Backup رمزگذاری‌شده ساخته، Verify و در محیط جدا Restore شده است.
- [ ] هش و تعداد کاربران/سیگنال‌ها/سفارش‌ها بعد از Restore تطبیق دارد.
- [ ] Sentry/Alert مقصد عملیاتی دارد.
- [ ] هشدار Database، Redis، Receipt Storage، Backup و Job Failure آزمایش شده است.
- [ ] نسخه قبلی Image/ZIP و Migration rollback-safe در دسترس است.
- [ ] Rollback Drill پیش از لانچ اجرا شده است.

## شرط Go/No-Go

انتشار فقط زمانی مجاز است که Quality Gate، Docker Quality Stage، Staging Smoke و تمام موارد حیاتی بالا سبز باشند. هر وضعیت `readiness=false` یا Backup بازیابی‌نشده، No-Go است.
