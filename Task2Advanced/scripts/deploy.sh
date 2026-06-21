#!/bin/bash
# Универсальный скрипт для развертывания любого окружения

set -e

ENVIRONMENT=$1
ENV_DIR="envs/${ENVIRONMENT}"

if [ -z "${ENVIRONMENT}" ]; then
    echo "❌ Использование: $0 <dev|stage|prod>"
    echo "Пример: $0 dev"
    exit 1
fi

if [ ! -d "${ENV_DIR}" ]; then
    echo "❌ Окружение ${ENVIRONMENT} не найдено!"
    exit 1
fi

echo "🚀 Развертывание окружения: ${ENVIRONMENT}"
echo "📁 Директория: ${ENV_DIR}"

cd "${ENV_DIR}"

# Проверка наличия переменных окружения
if [ -z "${YC_TOKEN}" ] || [ -z "${YC_CLOUD_ID}" ] || [ -z "${YC_FOLDER_ID}" ]; then
    echo "❌ Отсутствуют необходимые переменные окружения!"
    echo "Требуются: YC_TOKEN, YC_CLOUD_ID, YC_FOLDER_ID"
    exit 1
fi

# Экспорт переменных для Terraform
export TF_VAR_yc_token="${YC_TOKEN}"
export TF_VAR_cloud_id="${YC_CLOUD_ID}"
export TF_VAR_folder_id="${YC_FOLDER_ID}"
export TF_VAR_access_key="${YC_ACCESS_KEY}"
export TF_VAR_secret_key="${YC_SECRET_KEY}"

echo "🔧 Инициализация Terraform..."
terraform init \
    -backend-config="access_key=${YC_ACCESS_KEY}" \
    -backend-config="secret_key=${YC_SECRET_KEY}"

echo "📋 План изменений..."
terraform plan -var-file="terraform.tfvars" -out=plan.tfplan

echo "✅ Применение изменений..."
terraform apply -auto-approve plan.tfplan

echo "📊 Вывод информации о ВМ..."
terraform output

echo "✅ Развертывание ${ENVIRONMENT} завершено успешно!"