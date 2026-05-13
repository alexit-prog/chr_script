#!/bin/bash
set -e

echo "=== MikroTik CHR 7.20.8 installer ==="

# Скачать образ
echo "[1/4] Скачиваем образ..."
wget -q https://download.mikrotik.com/routeros/7.20.8/chr-7.20.8.img.zip -O /tmp/chr.zip

# Распаковать
echo "[2/4] Распаковываем..."
unzip -o /tmp/chr.zip -d /tmp/
CHR_IMG=$(ls /tmp/chr-*.img)

# Определить диск автоматически
DISK=$(lsblk -d -o NAME,TYPE | grep disk | awk '{print $1}' | head -1)
echo "[3/4] Записываем на /dev/$DISK..."
echo "ВНИМАНИЕ: все данные на /dev/$DISK будут уничтожены!"
sleep 5

dd if=$CHR_IMG of=/dev/$DISK bs=4M status=progress

# Синхронизировать
sync
echo "[4/4] Готово! Перезагружаем..."
sleep 2
reboot
