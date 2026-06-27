#!/bin/bash
# Скрипт для настройки CI/CD переменных

set -e

echo "🔧 Настройка CI/CD переменных для GitLab"

# Создание бакетов
for env in dev stage prod; do
    yc storage bucket create \
        --name "terraform-state-${env}" \
        --default-storage-class standard \
        --public-read || echo "Bucket terraform-state-${env} already exists"
done

# Создание таблиц для блокировки состояния
for env in dev stage prod; do
    yc serverless container deploy \
        --name "terraform-state-lock-${env}" \
        --folder-id $(yc config get folder-id) \
        --memory 256MB \
        --concurrency 1 \
        --execution-timeout 5s \
        --public-url "https://docapi.serverless.yandexcloud.net/ru-central1" \
        || echo "Container already exists"
done

echo "✅ Настройка завершена!"