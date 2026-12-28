#!/bin/bash

set -e

# Функція для підключення офіційного репозиторію Docker (працює для Ubuntu та Debian)
setup_docker_repo() {
    sudo apt-get update -y
    sudo apt-get install -y ca-certificates curl gnupg
    sudo install -m 0755 -d /etc/apt/keyrings
    DISTRO=$(. /etc/os-release && echo "$ID")
    CODENAME=$(. /etc/os-release && echo "$VERSION_CODENAME")
    curl -fsSL "https://download.docker.com/linux/${DISTRO}/gpg" | sudo gpg --dearmor --yes -o /etc/apt/keyrings/docker.gpg
    sudo chmod a+r /etc/apt/keyrings/docker.gpg
    echo \
      "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/${DISTRO} \
      ${CODENAME} stable" | \
      sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
    sudo apt-get update -y
}

echo "=== Оновлення списку пакетів ==="
sudo apt-get update -y

# 1. Перевірка та встановлення Docker
if command -v docker &> /dev/null; then
    echo "[OK] Docker вже встановлено: $(docker --version)"
else
    echo "[INSTALL] Встановлюємо Docker..."
    setup_docker_repo
    sudo apt-get install -y docker-ce docker-ce-cli containerd.io
    echo "[DONE] Docker успішно встановлено."
fi

# 2. Перевірка та встановлення Docker Compose
if docker compose version &> /dev/null || command -v docker-compose &> /dev/null; then
    echo "[OK] Docker Compose вже встановлено."
else
    echo "[INSTALL] Встановлюємо Docker Compose..."
    if ! apt-cache show docker-compose-plugin &> /dev/null; then
        setup_docker_repo
    fi
    sudo apt-get install -y docker-compose-plugin
    echo "[DONE] Docker Compose успішно встановлено."
fi

# 3. Перевірка та встановлення Python (3.9 або новішого) та pip
NEED_PYTHON=true
if command -v python3 &> /dev/null; then
    PYTHON_VER=$(python3 -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")')
    IS_VALID=$(python3 -c 'import sys; print(1 if sys.version_info >= (3, 9) else 0)')
    if [ "$IS_VALID" -eq 1 ]; then
        echo "[OK] Python вже встановлено (версія $PYTHON_VER >= 3.9)."
        NEED_PYTHON=false
    else
        echo "[WARN] Знайдено Python $PYTHON_VER, але потрібна версія 3.9 або новіша. Оновлюємо..."
    fi
fi

if [ "$NEED_PYTHON" = true ]; then
    echo "[INSTALL] Встановлюємо Python 3 (3.9+) та pip..."
    sudo apt-get install -y python3 python3-pip
    echo "[DONE] Python успішно встановлено: $(python3 --version)"
fi

if ! command -v pip3 &> /dev/null; then
    echo "[INSTALL] Встановлюємо pip..."
    sudo apt-get install -y python3-pip
    echo "[DONE] pip успішно встановлено."
fi

# 4. Перевірка та встановлення Django через pip
if python3 -m django --version &> /dev/null; then
    echo "[OK] Django вже встановлено: $(python3 -m django --version)"
else
    echo "[INSTALL] Встановлюємо Django..."
    if pip3 install --help | grep -q "break-system-packages"; then
        pip3 install django --break-system-packages
    else
        pip3 install django
    fi
    echo "[DONE] Django успішно встановлено: $(python3 -m django --version)"
fi

echo "=== Перевірка та налаштування всіх інструментів завершені! ==="
