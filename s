#!/bin/bash
set -e

echo "=== MikroTik CHR 7.20.8 installer ==="

echo "[1/6] apt update..."
apt update -q

echo "[2/6] Устанавливаем unzip..."
apt install -y unzip

echo "[3/6] Скачиваем образ..."
cd /tmp
wget https://download.mikrotik.com/routeros/7.20.8/chr-7.20.8.img.zip

echo "[4/6] Распаковываем..."
unzip -o chr-7.20.8.img.zip

echo "[5/6] Определяем диск..."
fdisk -l
DISK=$(lsblk -d -o NAME,TYPE | grep disk | awk '{print $1}' | head -1)
echo "Диск: /dev/$DISK"
sleep 5

echo "[6/6] Записываем образ..."
dd if=/tmp/chr-7.20.8.img of=/dev/$DISK bs=4M oflag=sync status=progress

echo "Перезагружаем..."
echo 1 > /proc/sys/kernel/sysrq
echo b > /proc/sysrq-trigger
