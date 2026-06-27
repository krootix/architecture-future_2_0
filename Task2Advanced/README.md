## CI/CD Автоматизация

### GitLab CI Pipeline

Проект использует GitLab CI для автоматизации развертывания инфраструктуры.

#### Этапы пайплайна

1. **Validate** — проверка синтаксиса Terraform
2. **Plan** — создание плана изменений для каждого окружения
3. **Deploy** — применение изменений (с ручным подтверждением для prod)

#### Триггеры

| Событие               | Действие                  | Окружение      |
|-----------------------|---------------------------|----------------|
| Merge Request         | Terraform Validate + Plan | Все            |
| Push to main          | Terraform Plan            | Все            |
| Push to main          | Terraform Apply           | Dev (авто)     |
| Push to main (manual) | Terraform Apply           | Stage (ручной) |
| Tag (manual)          | Terraform Apply           | Prod (ручной)  |

#### Переменные CI/CD

Для работы пайплайна настройте следующие переменные:

```bash
# В GitLab CI → Settings → CI/CD → Variables
YC_TOKEN           # OAuth токен Yandex Cloud
YC_CLOUD_ID        # ID облака
YC_FOLDER_ID       # ID папки
YC_ACCESS_KEY      # Access Key для Object Storage
YC_SECRET_KEY      # Secret Key для Object Storage
```

### Для ручного развертывания используйте скрипты:

#### Развертывание dev

```
./scripts/deploy-dev.sh
```

#### Развертывание stage

```
./scripts/deploy-stage.sh
```

#### Развертывание prod

```
./scripts/deploy-prod.sh
```

#### Удаление окружения

```
./scripts/destroy.sh dev
```








