#!/bin/bash
# Скрипт для удаления ресурсов

set -e

ENVIRONMENT=$1

if [ -z "${ENVIRONMENT}" ]; then
    echo "❌ Использование: $0 <dev|stage|prod>"
    echo "Пример: $0 dev"
    exit 1
fi

ENV_DIR="envs/${ENVIRONMENT}"

if [ ! -d "${ENV_DIR}" ]; then
    echo "❌ Окружение ${ENVIRONMENT} не найдено!"
    exit 1
fi

echo "🗑️  Удаление окружения: ${ENVIRONMENT}"
echo "⚠️  ВНИМАНИЕ! Это действие необратимо!"
read -p "Продолжить? (y/N) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "❌ Отменено."
    exit 1
fi

cd "${ENV_DIR}"

# Экспорт переменных
export TF_VAR_yc_token="${YC_TOKEN:-$(yc iam create-token)}"
export TF_VAR_cloud_id="${YC_CLOUD_ID:-$(yc config get cloud-id)}"
export TF_VAR_folder_id="${YC_FOLDER_ID:-$(yc config get folder-id)}"
export TF_VAR_access_key="${YC_ACCESS_KEY}"
export TF_VAR_secret_key="${YC_SECRET_KEY}"

terraform init \
    -backend-config="access_key=${TF_VAR_access_key}" \
    -backend-config="secret_key=${TF_VAR_secret_key}"

terraform destroy -auto-approve -var-file="terraform.tfvars"

echo "✅ Окружение ${ENVIRONMENT} удалено!"