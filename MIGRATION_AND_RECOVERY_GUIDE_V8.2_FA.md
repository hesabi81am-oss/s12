# Migration و Recovery نسخه 8.2

## PostgreSQL

- قبل از اولین Migration یک Backup معتبر تهیه کنید.
- مرجع Backup را در `MIGRATION_BACKUP_REFERENCE` ثبت کنید.
- Pre-deploy Command، Schema و Migration را در یک Process اجرا می‌کند.
- Advisory Lock مانع اجرای هم‌زمان چند Replica می‌شود.
- Stateهای `pending/running/failed/complete` در Metadata ثبت می‌شوند.
- `/readyz` تا تکمیل Migration آماده نمی‌شود.

## SQLite

- قبل از Migration، Backup عملیاتی رمزگذاری‌شده ساخته می‌شود.
- File Lock مانع اجرای هم‌زمان می‌شود.
- عملیات Upsert/Unique برای Restart و اجرای مجدد Idempotent است.

## Recovery

1. Maintenance Mode را فعال کنید.
2. سرویس‌های نویسنده را متوقف کنید.
3. Backup و Metadata Hash را بررسی کنید.
4. Restore را در محیط ایزوله اجرا کنید.
5. Schema، سفارش‌ها، Entitlement، Signals و Audit را مقایسه کنید.
6. پس از `/readyz` موفق، ترافیک را باز کنید.
