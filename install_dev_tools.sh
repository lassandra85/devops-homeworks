#!/bin/bash

set -e

echo "=== Оновлення списку пакетів ==="
sudo apt-get update -y

# 1. Перевірка та встановлення Docker
if command -v docker &> /dev/null; then
    echo "[OK] Docker вже встановлено: $(docker --version)"
else
    echo "[INSTALL] Встановлюємо Docker..."
    sudo apt-get install -y ca-certificates curl gnupg
    sudo install -m 0755 -d /etc/apt/keyrings
    curl -fsSL https://docker.com | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
    sudo chmod a+r /etc/apt/keyrings/docker.gpg
    echo \
      "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://docker.com \
      $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
      sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
    sudo apt-get update -y
    sudo apt-get install -y docker-ce docker-ce-cli containerd.io
    echo "[DONE] Docker успішно встановлено."
fi

# 2. Перевірка та встановлення Docker Compose
if docker compose version &> /dev/null || command -v docker-compose &> /dev/null; then
    echo "[OK] Docker Compose вже встановлено."
else
    echo "[INSTALL] Встановлюємо Docker Compose..."
    sudo apt-get install -y docker-compose-plugin
    echo "[DONE] Docker Compose успішно встановлено."
fi

# 3. Перевірка та встановлення Python (3.9+) та pip
if command -v python3 &> /dev/null; then
    PYTHON_VER=$(python3 -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")')
    echo "[OK] Python вже встановлено (версія $PYTHON_VER)."
else
    echo "[INSTALL] Встановлюємо Python 3..."
    sudo apt-get install -y python3 python3-pip
    echo "[DONE] Python встановлено."
fi

if ! command -v pip3 &> /dev/null; then
    echo "[INSTALL] Встановлюємо pip..."
    sudo apt-get install -y python3-pip
fi

# 4. Перевірка та встановлення Django
if python3 -m django --version &> /dev/null; then
    echo "[OK] Django вже встановлено: $(python3 -m django --version)"
else
    echo "[INSTALL] Встановлюємо Django..."
    pip3 install django --break-system-packages 2>/dev/null || pip3 install django
    echo "[DONE] Django встановлено."
fi

echo "=== Перевірка завершена! ==="
