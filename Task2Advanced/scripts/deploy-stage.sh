#!/bin/bash
# Специализированный скрипт для stage окружения

set -e

echo "🚀 Deploy STAGE environment"
echo "============================"

cd envs/stage

# Проверка наличия файла с переменными
if [ ! -f "terraform.tfvars" ]; then
    echo "❌ terraform.tfvars not found!"
    echo "Создайте файл с необходимыми переменными."
    exit 1
fi

# Экспорт переменных
export TF_VAR_yc_token="${YC_TOKEN:-$(yc iam create-token)}"
export TF_VAR_cloud_id="${YC_CLOUD_ID:-$(yc config get cloud-id)}"
export TF_VAR_folder_id="${YC_FOLDER_ID:-$(yc config get folder-id)}"
export TF_VAR_access_key="${YC_ACCESS_KEY}"
export TF_VAR_secret_key="${YC_SECRET_KEY}"

# Проверка наличия ключей доступа
if [ -z "${TF_VAR_access_key}" ] || [ -z "${TF_VAR_secret_key}" ]; then
    echo "❌ Отсутствуют ключи доступа к Object Storage!"
    echo "Установите YC_ACCESS_KEY и YC_SECRET_KEY"
    exit 1
fi

# Подтверждение перед деплоем в stage
echo "⚠️  ВНИМАНИЕ! Это стейджинг окружение!"
read -p "Продолжить? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "❌ Отменено."
    exit 1
fi

terraform init \
    -backend-config="access_key=${TF_VAR_access_key}" \
    -backend-config="secret_key=${TF_VAR_secret_key}"

terraform plan -var-file="terraform.tfvars" -out=plan.tfplan
terraform apply -auto-approve plan.tfplan

echo "✅ STAGE environment deployed successfully!"
echo "📡 VM IP: $(terraform output -json stage_vm_details | jq -r '.value.public_ip')"