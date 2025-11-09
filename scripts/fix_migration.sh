#!/bin/bash
set -e

cd ~/projects/petro-export/backend
echo "🔹 وارد مسیر پروژه شد..."
source venv/bin/activate
echo "🔹 محیط مجازی فعال شد."

# اصلاح فایل env.py برای metadata
if ! grep -q "from app.database import Base" alembic/env.py; then
  echo "🔧 در حال اصلاح env.py..."
  sed -i "/from alembic import context/a import sys; import os; sys.path.append(os.path.join(os.path.dirname(__file__), '..')); from app.database import Base" alembic/env.py
  sed -i "s/^target_metadata = None/target_metadata = Base.metadata/" alembic/env.py
  echo "✅ فایل env.py اصلاح شد."
else
  echo "ℹ️ فایل env.py از قبل تنظیم شده بود."
fi

# اجرای مایگریشن
alembic revision --autogenerate -m 'auto migration fix'
alembic upgrade head
echo "✅ مایگریشن با موفقیت انجام شد."

# تست اتصال دیتابیس
PGPASSWORD='StrongPass123!' psql -U postgres -d petrodb -c '\dt' || echo "⚠️ بررسی اتصال به دیتابیس انجام نشد."

