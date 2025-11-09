#!/bin/bash
set -e

cd ~/projects/petro-export/backend
echo '🔹 وارد مسیر پروژه شد...'

source venv/bin/activate
echo '🔹 محیط مجازی فعال شد.'

# اصلاح env.py در صورت نیاز
if ! grep -q 'from app.database import Base' alembic/env.py; then
  echo '🔧 در حال اصلاح env.py...'
  sed -i '/from alembic import context/a import sys; import os; sys.path.append(os.path.join(os.path.dirname(__file__), 
