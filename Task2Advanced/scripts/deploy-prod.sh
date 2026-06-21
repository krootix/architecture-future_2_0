#!/bin/bash
# Специализированный скрипт для prod окружения (с усиленным контролем)

set -e

echo "🚀 Deploy PRODUCTION environment"
echo "================================"
echo "⚠️  ВНИМАНИЕ! Это ПРОИЗВОДСТВЕННОЕ окружение!"
echo ""

cd envs/prod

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

# Многоуровневое подтверждение
echo "📋 Текущая конфигурация:"
echo "  - CPU: $(grep cpu_cores terraform.tfvars | cut -d'=' -f2)"
echo "  - RAM: $(grep ram_mb terraform.tfvars | cut -d'=' -f2) MB"
echo "  - Disk: $(grep additional_disk_size terraform.tfvars | cut -d'=' -f2) GB"
echo "  - Zone: $(grep zone terraform.tfvars | cut -d'=' -f2)"
echo ""

echo "✅ Проверьте конфигурацию перед продолжением!"
echo ""
read -p "Продолжить развертывание в PRODUCTION? (y/N) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "❌ Развертывание отменено."
    exit 1
fi

echo ""
echo "🔴 ВТОРОЕ ПОДТВЕРЖДЕНИЕ!"
read -p "Вы уверены, что хотите развернуть в PRODUCTION? (yes/no) " confirmation
if [ "$confirmation" != "yes" ]; then
    echo "❌ Развертывание отменено."
    exit 1
fi

terraform init \
    -backend-config="access_key=${TF_VAR_access_key}" \
    -backend-config="secret_key=${TF_VAR_secret_key}"

terraform plan -var-file="terraform.tfvars" -out=plan.tfplan

echo ""
echo "🔴 ФИНАЛЬНОЕ ПОДТВЕРЖДЕНИЕ!"
echo "Просмотрите план выше и подтвердите применение."
read -p "Применить изменения в PRODUCTION? (yes/no) " apply_confirm
if [ "$apply_confirm" != "yes" ]; then
    echo "❌ Применение отменено."
    exit 1
fi

terraform apply -auto-approve plan.tfplan

echo ""
echo "✅ PRODUCTION environment deployed successfully!"
echo "📡 VM IP: $(terraform output -json prod_vm_details | jq -r '.value.public_ip')"
echo "🔒 Static IP: $(terraform output -json prod_vm_details | jq -r '.value.static_ip')"