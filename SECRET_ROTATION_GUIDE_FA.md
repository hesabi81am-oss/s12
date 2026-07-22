# راهنمای Rotation کلیدها

## Session

1. مقدار فعلی را با نسخه‌اش به `WEBAPP_SESSION_PREVIOUS_KEYS` منتقل کنید: `v1:OLD_SECRET`.
2. `WEBAPP_SESSION_SECRET` جدید و مستقل بسازید.
3. `WEBAPP_SESSION_KEY_VERSION=v2` تنظیم کنید.
4. Deploy و ورود/خروج را تست کنید.
5. پس از پایان TTL تمام Sessionهای قدیمی، کلید قبلی را حذف کنید.

## Backup

1. کلید قبلی را به `BACKUP_PREVIOUS_KEYS` اضافه کنید.
2. `BACKUP_ENCRYPTION_KEY` جدید تنظیم کنید.
3. `BACKUP_KEY_VERSION` را افزایش دهید.
4. بازیابی یک Backup قدیمی و یک Backup جدید را تست کنید.
5. کلید قبلی را تا پایان Retention Backupهای وابسته نگه دارید.

## ممنوعیت‌ها

- سه کلید Session، Sensitive Data و Backup نباید یکسان باشند.
- Secret نمونه، کوتاه، قابل حدس یا ذخیره‌شده در ZIP/Git ممنوع است.
- Rotation بدون Restore Drill مجاز نیست.
