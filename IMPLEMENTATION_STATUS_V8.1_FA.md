# وضعیت اصلاحات 8.1.0

## انجام‌شده در کد

- معماری Webhook یک‌پورتی Railway
- Fail-closed Secret و URL نمونه
- اجبار Encryption در Production
- Health زودهنگام و Readiness وابستگی‌ها
- Maintenance/Read-only مرکزی
- Audit Context ناشناس
- Receipt hardening و orphan cleanup
- Dependency lock، Python 3.12 Docker Quality Stage
- Versioned Mini App assets و Service Worker
- بهینه‌سازی تصویر سیگنال
- توسعه محدوده Coverage و تست‌های Regression جدید
- مستندات Deployment، Migration، Backup و Rollback

## از قبل موجود و بازبینی‌شده

- PostgreSQL/Redis repositories، Idempotency و Distributed Job leases
- Atomic checkout/receipt/entitlement
- Permission layer و Admin audit
- Backup encryption/verification/restore drills
- Security headers، CSRF، Origin validation و HttpOnly session
- Campaign preview/confirmation، Queue/Retry/Dead-letter
- Retention، Incident Center، Monitoring و Feature flags
- پنج داشبورد ریسک، Prop rules و Partial-close ledger

## نیازمند تأیید در محیط واقعی مالک

این موارد قابل جعل یا ادعای آفلاین نیستند و باید با Credential/Service واقعی اجرا شوند:

- Telegram Bot/Channel smoke test
- PostgreSQL و Redis شبکه‌ای روی Railway
- Multi-replica webhook/load test
- S3/Volume واقعی و Restore خارج از Container
- Providerهای Market/News/Broker
- تست Android/iOS/Desktop روی Telegram واقعی

وجود این بخش به معنی نقص کد نیست؛ شرط نهایی Go-Live و مسئولیت عملیاتی محیط است.
