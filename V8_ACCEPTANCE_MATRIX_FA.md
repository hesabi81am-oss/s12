# ماتریس پذیرش P0 / P1 / P2 — SENTINEL v8.0.0

وضعیت «کامل‌شده» در این سند یعنی کد، معیار پذیرش و تست آفلاین وجود دارد. موارد وابسته به سرویس خارجی با عنوان «نیازمند Smoke زنده پس از Deploy» مشخص شده‌اند و به‌عنوان تست زنده موفق اعلام نشده‌اند.

## P0 — حیاتی

| مورد | وضعیت | معیار پذیرش و شاهد |
|---|---|---|
| حذف Full-State Write از جریان مالی | کامل‌شده | Repository سطری و تراکنش مستقل؛ تست هم‌زمانی پوزیشن/رسید/سفارش |
| Idempotency اجباری | کامل‌شده | Request ID اجباری برای Mutation؛ Replay/Conflict/Ownership تست شده |
| Rule Engine دقیق پراپ | کامل‌شده | قالب نسخه‌دار، Hard/Soft، Partial PNL، Daily Snapshot و تست نقض حد |
| Origin/Proxy/Session | کامل‌شده | Canonical Origin، Secret مستقل، HSTS و Trusted Proxy محدود |
| مسیرهای API | کامل‌شده | API قدیمی 410، ناشناخته 404 JSON و تست HTTP |
| پرداخت و معامله هم‌زمان | کامل‌شده آفلاین | تست‌های Threaded و CI Integration؛ PostgreSQL/Redis واقعی در CI |
| Source/Freshness داده | کامل‌شده | source/confidence/observed_at و Broker Snapshot فقط‌خواندنی |

## P1 — مقیاس و نگهداری

| مورد | وضعیت | معیار پذیرش و شاهد |
|---|---|---|
| Query و Repository سطری | کامل‌شده | Read-only Transaction و فیلتر مستقیم SQL |
| Keyset Pagination | کامل‌شده | Cursor رمزگذاری‌شده `created_at + id` و تست بدون Gap/Duplicate |
| Redis Streams و SSE | کامل‌شده | Cursor پایدار، user isolation، Last-Event-ID، gap resync و refresh هدفمند |
| شکستن bot.py | کامل‌شده | Facade کمتر از ۱۲۰ خط؛ مالکیت Feature در `bot_runtime` |
| Dispatcher ماژولار | کامل‌شده | Registry و Handler مجزا در `services/actions_v2` |
| Quality Gate | کامل‌شده | Pytest، Coverage، Ruff، Bandit، Build، Smoke و JS Check |
| Monitoring | کامل‌شده | API/DB/Action/SSE/Event Lag/Gap Metric و Sentry اختیاری |
| Load/Multi-replica | کامل‌شده آفلاین | Load Smoke و CI PostgreSQL/Redis؛ نیازمند Smoke زنده Railway پس از Deploy |

## P2 — کیفیت محصول

| مورد | وضعیت | معیار پذیرش و شاهد |
|---|---|---|
| Correlation واقعی | کامل‌شده | Rolling Pearson و نمایش Confidence/Freshness |
| Frontend ماژولار | کامل‌شده | Source جدا برای Core، Signal، Risk، Commerce، Shell و Bootstrap |
| Accessibility | کامل‌شده در کد | Dialog semantics، Focus Trap، BackButton، 44px touch، reduced-motion؛ تست دستگاه واقعی پس از Deploy |
| Prop Templates | کامل‌شده | Engine، Table، Admin Action و UI ساخت قالب |
| Broker/MT5 Read-only | کامل‌شده در کد | HMAC GET snapshot، کنترل Freshness و رد Capability معامله؛ نیازمند Bridge واقعی |
| Data Confidence | کامل‌شده | Source/Provider/Observed-at/TTL/Confidence در Risk OS |
| Disaster Recovery | کامل‌شده آفلاین | DR Drill با Integrity Check و تست Restore مستقل |

## کنترل عدم بازگشت نقص

- هر Release باید `scripts/quality_gate.py` را اجرا کند.
- Build Release پس از هر تغییر Source Proof را با Hash کنترل می‌کند.
- تست‌های PostgreSQL/Redis در CI جداگانه اجرا می‌شوند.
- فایل نهایی پس از Extract دوباره با Release Gate بررسی می‌شود.
