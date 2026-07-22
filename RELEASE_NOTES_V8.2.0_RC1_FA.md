# یادداشت انتشار SENTINEL 8.2.0-rc1

## Build و Railway

- اصلاح Allowlist فایل‌های `.dockerignore`
- وابسته‌شدن Runtime Stage به Quality Stage
- حذف Start Command جایگزین Railway
- تثبیت Python 3.12.11 و ابزارهای Packaging
- Build بدون Cache و Attestation در CI
- تست non-root، Entry Point، Permission و `umask 077`

## Release Gate

- Fingerprint کامل سورس، تست‌ها، Workflow، Build و تنظیمات
- دو کانال Candidate و Production
- ثبت JUnit، Coverage XML/JSON، Python، Pip، Commit و Image Digest
- جلوگیری از Production با Deferred Validation
- جلوگیری از Production با Lock ناقص یا بدون Hash

## Runtime و امنیت

- Secretهای مستقل و Rotation نسخه‌دار
- Backup Rotation با کلیدهای قبلی
- HTTPS و Encryption اجباری S3 خارجی
- سهمیه و Retention رسید
- PostgreSQL Pool، Timeout و Advisory Migration Lock
- Redis Pool، Timeout و Fail-closed برای Lockهای توزیع‌شده
- Bounded Thread Pool برای I/O هم‌زمان‌نشده
- محدودیت SSE، Heartbeat و Cleanup
- Logging ساختاریافته، Correlation ID و Redaction
- Retention خودکار Audit، Event، Command و Log

## وضعیت پذیرش

این نسخه Release Candidate است. Docker، Telegram، PostgreSQL و Redis واقعی در محیط فعلی اجرا نشده‌اند و Coverage فعلی زیر آستانه Production است.
