# چک‌لیست متغیرهای Railway

- BOT_TOKEN
- ADMIN_IDS
- PUBLIC_CHANNEL_ID
- PRIVATE_CHANNEL_ID
- WEBAPP_URL
- WEBHOOK_URL
- WEBHOOK_SECRET_TOKEN
- WEBAPP_SESSION_SECRET
- WEBAPP_SESSION_KEY_VERSION
- SENSITIVE_DATA_KEY
- BACKUP_ENCRYPTION_KEY
- BACKUP_KEY_VERSION
- DATABASE_URL
- REDIS_URL
- RECEIPT_STORAGE_BACKEND=s3
- RECEIPT_S3_BUCKET
- RECEIPT_S3_ENDPOINT=https://...
- RECEIPT_S3_SERVER_SIDE_ENCRYPTION
- MIGRATION_BACKUP_REFERENCE
- REQUIRE_PERSISTENT_STORAGE=true
- REQUIRE_REDIS_FOR_PRODUCTION=true
- SENTINEL_ENV=production
- RELEASE_BUILD_NUMBER
- RELEASE_COMMIT_SHA
- RELEASE_IMAGE_DIGEST


## Build نسخه 8.3.4

- Builder باید `DOCKERFILE` باشد.
- Dockerfile Path باید `Dockerfile` باشد.
- Start Command را خالی بگذارید.
- `Dockerfile.quality` فقط برای GitHub Actions/CI است و نباید در Railway انتخاب شود.
- در Build Logs باید نصب Runtime و سپس `RELEASE GATE OK` و `main.py --check` دیده شود؛ اجرای Pytest/Coverage در Railway طبیعی نیست.
