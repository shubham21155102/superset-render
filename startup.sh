#!/bin/bash
set -e

# Write superset config from env vars
cat > /app/superset_config.py << 'EOF'
import os

SQLALCHEMY_DATABASE_URI = os.environ.get("SUPERSET_SQLALCHEMY_DATABASE_URI", "sqlite:////app/superset_home/superset.db")
SECRET_KEY = os.environ.get("SUPERSET_SECRET_KEY", "CHANGE_ME")
EOF

export SUPERSET_CONFIG_PATH=/app/superset_config.py

echo "==> Running database migrations..."
superset db upgrade

echo "==> Initializing Superset..."
superset init

echo "==> Starting server..."
exec /usr/bin/run-server.sh
