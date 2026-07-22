# برنامه Rollback — SENTINEL 8.1.0

1. قبل از Deploy، Backup رمزگذاری‌شده و Snapshot PostgreSQL تهیه و Verify شود.
2. Image/ZIP نسخه قبلی و Environment Variables قبلی نگهداری شود.
3. هنگام Incident، ابتدا Runtime Mode روی `maintenance` قرار گیرد تا Mutationها متوقف شوند.
4. اگر مشکل فقط کد است، نسخه قبلی Deploy و `/readyz` بررسی شود؛ Database Downgrade انجام نشود مگر Migration صریحاً Reversible باشد.
5. اگر Migration ناسازگار است، Service متوقف، Snapshot در Database جدا Restore و صحت شمارش‌ها بررسی شود.
6. پس از تأیید، Connection String به Database بازیابی‌شده تغییر کند.
7. Webhook با `getWebhookInfo` و یک Update آزمایشی بررسی شود.
8. Maintenance فقط پس از Smoke Test سیگنال، پرداخت و Permission غیرفعال شود.
9. Incident شامل زمان، علت، تغییرات، نسخه، مدیر و نتیجه در Audit ثبت شود.

## معیار Rollback فوری

- Readiness بیش از پنج دقیقه قرمز
- خطای Migration یا از دست‌رفتن داده
- فعال‌شدن VIP بدون پرداخت معتبر
- امکان جعل Session یا عبور از Permission
- Job تکراری مالی/اعلان گسترده
- عدم امکان Restore آخرین Backup معتبر
