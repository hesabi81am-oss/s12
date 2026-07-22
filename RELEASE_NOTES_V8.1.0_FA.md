# یادداشت انتشار SENTINEL 8.1.0

## اصلاحات حیاتی

- ادغام Telegram Webhook با FastAPI روی یک Port عمومی Railway
- شروع Health/Mini App پیش از اتصال Telegram
- Fail-closed برای Secretهای نمونه، کوتاه یا مشترک
- اجباری‌شدن رمزگذاری داده حساس و Backup در Production
- Readiness واقعی برای Telegram، Database، Redis و Receipt Storage

## امنیت و پرداخت

- مسدودسازی تمام Mutationها در Maintenance/Read-only
- Audit با Request ID و شناسه ناشناس Session/Client
- اعتبارسنجی MIME، پسوند، ابعاد و محتوای واقعی رسید
- حذف Blob یتیم در صورت شکست ثبت دیتابیس
- قفل دقیق Dependencyها و Docker Quality Stage

## عملکرد و Mini App

- نسخه‌گذاری 8.1.0 و Assetهای Hashشده جدید
- Cache Busting پویا برای Service Worker
- فشرده‌سازی Lossless تصویر سیگنال بدون تغییر ابعاد یا پیکسل‌های قالب تأییدشده
- Coverage رسمی گسترده‌تر شامل Runtime، Handler، Job و UI

## عملیات

- ابزار تولید Secret مستقل
- Preflight رمزنگاری، Storage، Redis و Webhook
- چک‌لیست Production، Migration Guide و Rollback Plan
