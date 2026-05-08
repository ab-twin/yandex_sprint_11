# Задание 2. Интеграция с CI/CD и удалённое хранение состояния

Terraform-конфигурация, которая разворачивает инфраструктуру с тремя ключевыми возможностями: удалённым бэкендом для state-файла, пайплайном в GitLab CI и переиспользуемым модулем для создания ВМ.

## Что сделано

Реализованы три основные вещи:

1. **Бэкенд типа `s3`**  
   Файл состояния Terraform уезжает из локальной папки в S3-совместимое хранилище — подойдёт MinIO, Yandex Object Storage или AWS S3.

2. **CI/CD пайплайн**  
   В `.gitlab-ci.yml` прописаны этапы:
    - проверка форматирования (`fmt`),
    - инициализация и валидация (`init` + `validate`),
    - построение плана (`plan`),
    - ручное применение изменений (`apply`).

3. **Модульная структура**  
   Корневая конфигурация подключает модуль `modules/vm`, который создаёт ВМ, дополнительный диск, сетевую карту и настраивает SSH.

## Что за что отвечает

- **`backend.tf`** — объявляет бэкенд `s3`, но без конкретных параметров (они передаются отдельно при инициализации).
- **`providers.tf`** — подключает провайдера `yandex-cloud/yandex`.
- **`main.tf`** — вызывает модуль `modules/vm` с нужными аргументами.
- **`variables.tf`** — описывает переменные для облачных кредов, параметров ВМ, сети и дисков.
- **`outputs.tf`** — возвращает ID ВМ, имена, IP-адреса и ID диска данных.
- **`terraform.tfvars.example`** — пример файла с переменными для локальных запусков.
- **`.gitlab-ci.yml`** — описывает поведение CI/CD.

## Механизм удалённого бэкенда

Сам бэкенд прописан как `s3`, но без жёстких настроек — они подтягиваются во время `terraform init` через флаги `-backend-config`.

Пример команды инициализации:
```bash
terraform init -reconfigure \
-backend-config="bucket=<bucket>" \
-backend-config="key=<key>" \
-backend-config="region=<region>" \
-backend-config="access_key=<access_key>" \
-backend-config="secret_key=<secret_key>" \
-backend-config="endpoint=<endpoint>" \
-backend-config="skip_region_validation=true" \
-backend-config="skip_credentials_validation=true" \
-backend-config="skip_requesting_account_id=true" \
-backend-config="force_path_style=true"
```

В CI/CD для этого используются переменные окружения с префиксом `TF_STATE_*`, например:
- `TF_STATE_BUCKET`
- `TF_STATE_KEY`
- `TF_STATE_REGION`
- `TF_STATE_ENDPOINT`
- `TF_STATE_ACCESS_KEY`
- `TF_STATE_SECRET_KEY`

## Переменные для инфраструктуры

В Terraform-конфигурации используется много переменных для провайдера и ресурсов. В CI/CD они задаются с префиксом `TF_VAR_`:

- `TF_VAR_yc_token`
- `TF_VAR_cloud_id`
- `TF_VAR_folder_id`
- `TF_VAR_zone`
- `TF_VAR_vm_name`
- `TF_VAR_platform_id`
- `TF_VAR_cores`
- `TF_VAR_memory_gb`
- `TF_VAR_subnet_id`
- `TF_VAR_ssh_user`
- `TF_VAR_ssh_public_key`
- `TF_VAR_image_id`
- `TF_VAR_boot_disk_size_gb`
- `TF_VAR_boot_disk_type`
- `TF_VAR_data_disk_size_gb`
- `TF_VAR_data_disk_type`
- `TF_VAR_assign_public_ip`

Terraform сам подхватывает переменные с таким префиксом из окружения.

## Как устроен пайплайн

Пайплайн разбит на четыре этапа:

**1. `fmt`** — автоформат кода  
Запускается `terraform fmt -check -recursive`. Если код отформатирован не единообразно — пайплайн падает.

**2. `validate`** — проверка корректности  
Инициализируется бэкенд, скачиваются провайдеры, выполняется `terraform validate`. Убеждаемся, что конфигурация в принципе работоспособна.

**3. `plan`** — построение плана  
Выполняется `terraform plan -out=plan.tfplan`, план сохраняется в виде артефакта и дублируется в текстовый файл `plan.txt`. Этот этап ничего не меняет в инфраструктуре, только показывает, что произойдёт.

**4. `apply`** — применение изменений  
Запускается **вручную** (с пометкой `when: manual`) и только для основной ветки. Использует ранее сохранённый `plan.tfplan` для точного применения.

## Локальный запуск (для отладки)

1. Подставить реальные значения в переменные (токен, cloud_id, folder_id, subnet_id, image_id, SSH-ключ).
2. Инициализировать бэкенд командой из примера выше.
3. Проверить форматирование и валидность: `terraform fmt -check -recursive` и `terraform validate`.
4. Сформировать план: `terraform plan`.
5. Применить: `terraform apply`.

## Про безопасность

В решении учтены стандартные практики:
- ни токены, ни ключи доступа не лежат в репозитории;
- локальные `.tfstate` файлы игнорируются;
- доступ к облаку задаётся через переменные окружения в CI/CD;
- критическое действие (`apply`) не происходит автоматически — только по нажатию кнопки.

