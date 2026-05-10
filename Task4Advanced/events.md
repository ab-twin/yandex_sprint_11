# Доменные события (Domain Events)

## Общие принципы

Все доменные события строятся по единому шаблону и включают следующие поля:

- **EventId** — уникальный идентификатор события
- **EventType** — тип события
- **AggregateId** — идентификатор исходного агрегата
- **AggregateType** — тип исходного агрегата
- **Timestamp** — временная метка возникновения события
- **Version** — версия агрегата на момент события
- **Data** — основное содержимое события
- **Metadata** — дополнительные сведения (источник, идентификатор корреляции и пр.)

## 1. Медицинский домен (Patient Care Context)

### PatientRegistered
**Источник:** Агрегат Patient  
**Описание:** В системе зарегистрирован новый пациент

**Полезная нагрузка:**
```json
{
  "patientId": "uuid",
  "personalInfo": {
    "firstName": "string",
    "lastName": "string",
    "dateOfBirth": "date",
    "gender": "enum"
  },
  "contactInfo": {
    "phone": "string",
    "email": "string",
    "address": "object"
  },
  "registrationDate": "datetime"
}
```
**Подписчики:**
- Финтех-домен (открытие счёта)
- Платформа данных (аналитика)

### AppointmentScheduled
**Источник:** Агрегат Appointment  
**Описание:** Создана запись на приём

**Полезная нагрузка:**
```json
{
  "appointmentId": "uuid",
  "patientId": "uuid",
  "doctorId": "uuid",
  "appointmentDate": "datetime",
  "duration": "integer",
  "appointmentType": "enum",
  "clinicId": "uuid"
}
```
**Подписчики:**
- Домен оборудования (резервирование техники)
- AI-домен (подготовка данных для анализа)
- Платформа данных (аналитика)

### TreatmentStarted
**Источник:** Агрегат Treatment  
**Описание:** Начато лечение пациента

**Полезная нагрузка:**
```json
{
  "treatmentId": "uuid",
  "patientId": "uuid",
  "doctorId": "uuid",
  "diagnosis": "string",
  "treatmentPlan": "object",
  "startDate": "datetime",
  "estimatedDuration": "integer"
}
```
**Подписчики:**
- Фармацевтический домен (формирование рецептов)
- Домен оборудования (фиксация использования техники)
- Финтех-домен (выставление счёта)
- AI-домен (анализ хода лечения)

### PrescriptionCreated
**Источник:** Агрегат Treatment  
**Описание:** Врач выписал рецепт

**Полезная нагрузка:**
```json
{
  "prescriptionId": "uuid",
  "treatmentId": "uuid",
  "patientId": "uuid",
  "doctorId": "uuid",
  "medications": [
    {
      "drugId": "uuid",
      "dosage": "string",
      "frequency": "string",
      "duration": "integer"
    }
  ],
  "createdDate": "datetime",
  "validUntil": "date"
}
```
**Подписчики:**
- Фармацевтический домен (обработка рецепта)
- AI-домен (проверка лекарственных взаимодействий)

### MedicalRecordUpdated
**Источник:** Агрегат MedicalRecord  
**Описание:** В медицинскую карту внесены изменения

**Полезная нагрузка:**
```json
{
  "recordId": "uuid",
  "patientId": "uuid",
  "doctorId": "uuid",
  "updateType": "enum",
  "changes": "object",
  "updateDate": "datetime",
  "version": "integer"
}
```
**Подписчики:**
- AI-домен (обновление данных для машинного обучения)
- Платформа данных (синхронизация информации)

## 2. Финтех-домен (Financial Services Context)

### AccountCreated
**Источник:** Агрегат Account  
**Описание:** Открыт банковский счёт

**Полезная нагрузка:**
```json
{
  "accountId": "uuid",
  "customerId": "uuid",
  "accountType": "enum",
  "currency": "string",
  "initialBalance": "decimal",
  "createdDate": "datetime",
  "status": "enum"
}
```
**Подписчики:**
- Медицинский домен (привязка к пациенту)
- Платформа данных (финансовая аналитика)

### PaymentProcessed
**Источник:** Агрегат Payment  
**Описание:** Платёж успешно обработан

**Полезная нагрузка:**
```json
{
  "paymentId": "uuid",
  "accountId": "uuid",
  "amount": "decimal",
  "currency": "string",
  "recipient": "object",
  "paymentMethod": "enum",
  "status": "enum",
  "processedDate": "datetime",
  "reference": "string"
}
```
**Подписчики:**
- Медицинский домен (подтверждение оплаты услуг)
- Фармацевтический домен (подтверждение оплаты лекарств)
- Платформа данных (финансовая аналитика)

### CreditApproved
**Источник:** Агрегат Credit  
**Описание:** Одобрена выдача кредита

**Полезная нагрузка:**
```json
{
  "creditId": "uuid",
  "customerId": "uuid",
  "amount": "decimal",
  "interestRate": "decimal",
  "term": "integer",
  "approvedDate": "datetime",
  "approvedBy": "uuid",
  "conditions": "object"
}
```
**Подписчики:**
- Медицинский домен (уведомление о доступности кредитных средств)
- Платформа данных (кредитная аналитика)

### TransactionCompleted
**Источник:** Агрегат Account  
**Описание:** Завершена финансовая транзакция

**Полезная нагрузка:**
```json
{
  "transactionId": "uuid",
  "accountId": "uuid",
  "amount": "decimal",
  "transactionType": "enum",
  "description": "string",
  "balance": "decimal",
  "completedDate": "datetime"
}
```
**Подписчики:**
- Платформа данных (аналитика по транзакциям)

## 3. AI-сервисы домен (Intelligent Diagnostics Context)

### ModelTrained
**Источник:** Агрегат Model  
**Описание:** Выполнено обучение ML-модели

**Полезная нагрузка:**
```json
{
  "modelId": "uuid",
  "modelType": "enum",
  "version": "string",
  "trainingDataSize": "integer",
  "metrics": {
    "accuracy": "decimal",
    "precision": "decimal",
    "recall": "decimal",
    "f1Score": "decimal"
  },
  "trainingDate": "datetime",
  "trainingDuration": "integer"
}
```
**Подписчики:**
- Платформа данных (регистрация модели)
- Медицинский домен (уведомление о готовности)

### PredictionGenerated
**Источник:** Агрегат Prediction  
**Описание:** Сгенерировано предсказание на основе модели

**Полезная нагрузка:**
```json
{
  "predictionId": "uuid",
  "modelId": "uuid",
  "patientId": "uuid",
  "inputData": "object",
  "prediction": "object",
  "confidence": "decimal",
  "generatedDate": "datetime",
  "explanation": "object"
}
```
**Подписчики:**
- Медицинский домен (получение результатов анализа)
- Платформа данных (сбор метрик использования)

### DiagnosisCompleted
**Источник:** Агрегат Diagnosis  
**Описание:** Завершена AI-диагностика

**Полезная нагрузка:**
```json
{
  "diagnosisId": "uuid",
  "patientId": "uuid",
  "modelId": "uuid",
  "condition": "string",
  "confidence": "decimal",
  "evidence": "array",
  "recommendations": "array",
  "completedDate": "datetime"
}
```
**Подписчики:**
- Медицинский домен (получение результатов диагностики)
- Фармацевтический домен (рекомендации по лекарственным препаратам)

### ModelDriftDetected
**Источник:** Агрегат Model  
**Описание:** Зафиксирован дрейф характеристик модели

**Полезная нагрузка:**
```json
{
  "modelId": "uuid",
  "driftType": "enum",
  "driftScore": "decimal",
  "affectedFeatures": "array",
  "detectedDate": "datetime",
  "recommendation": "string"
}
```
**Подписчики:**
- Платформа данных (мониторинг качества)
- Медицинский домен (уведомление о необходимости переобучения)

## 4. Фармацевтический домен (Pharmaceutical Management Context)

### DrugAdded
**Источник:** Агрегат Drug  
**Описание:** Лекарственный препарат добавлен в каталог

**Полезная нагрузка:**
```json
{
  "drugId": "uuid",
  "drugName": "string",
  "activeSubstance": "string",
  "dosageForm": "enum",
  "strength": "string",
  "manufacturer": "string",
  "addedDate": "datetime",
  "interactions": "array"
}
```
**Подписчики:**
- AI-домен (обновление базы лекарственных взаимодействий)
- Платформа данных (ведение каталога лекарств)

### InventoryUpdated
**Источник:** Агрегат Inventory  
**Описание:** Обновлены сведения о складских запасах

**Полезная нагрузка:**
```json
{
  "inventoryId": "uuid",
  "drugId": "uuid",
  "pharmacyId": "uuid",
  "quantity": "integer",
  "expiryDate": "date",
  "batchNumber": "string",
  "updatedDate": "datetime",
  "updateType": "enum"
}
```
**Подписчики:**
- Медицинский домен (информация о доступности лекарств)
- Платформа данных (аналитика запасов)

### PrescriptionFilled
**Источник:** Агрегат Prescription  
**Описание:** Рецепт выполнен (лекарства отпущены)

**Полезная нагрузка:**
```json
{
  "prescriptionId": "uuid",
  "patientId": "uuid",
  "pharmacyId": "uuid",
  "medications": "array",
  "filledDate": "datetime",
  "pharmacistId": "uuid",
  "totalAmount": "decimal"
}
```
**Подписчики:**
- Медицинский домен (подтверждение исполнения рецепта)
- Финтех-домен (выставление счёта)
- Платформа данных (аналитика продаж)

### StockLow
**Источник:** Агрегат Inventory  
**Описание:** Уровень запаса лекарственного средства опустился ниже нормы

**Полезная нагрузка:**
```json
{
  "inventoryId": "uuid",
  "drugId": "uuid",
  "pharmacyId": "uuid",
  "currentQuantity": "integer",
  "minimumQuantity": "integer",
  "alertDate": "datetime",
  "urgency": "enum"
}
```
**Подписчики:**
- Сервис закупок (автоматическое формирование заказа)
- Платформа данных (аналитика движения запасов)

## 5. Оборудование домен (Medical Equipment Context)

### EquipmentRegistered
**Источник:** Агрегат Equipment  
**Описание:** Медицинское оборудование зарегистрировано в системе

**Полезная нагрузка:**
```json
{
  "equipmentId": "uuid",
  "serialNumber": "string",
  "equipmentType": "enum",
  "manufacturer": "string",
  "model": "string",
  "location": "object",
  "registeredDate": "datetime",
  "status": "enum"
}
```
**Подписчики:**
- Медицинский домен (сведения о доступной технике)
- Платформа данных (реестр оборудования)

### MaintenanceScheduled
**Источник:** Агрегат Maintenance  
**Описание:** Запланировано техническое обслуживание

**Полезная нагрузка:**
```json
{
  "maintenanceId": "uuid",
  "equipmentId": "uuid",
  "maintenanceType": "enum",
  "scheduledDate": "datetime",
  "estimatedDuration": "integer",
  "technicianId": "uuid",
  "priority": "enum"
}
```
**Подписчики:**
- Медицинский домен (корректировка графика использования)
- Платформа данных (планирование обслуживания)

### AnomalyDetected
**Источник:** Агрегат Telemetry  
**Описание:** Выявлена аномалия в работе оборудования

**Полезная нагрузка:**
```json
{
  "anomalyId": "uuid",
  "equipmentId": "uuid",
  "anomalyType": "enum",
  "severity": "enum",
  "detectedMetrics": "object",
  "detectedDate": "datetime",
  "recommendation": "string"
}
```
**Подписчики:**
- Сервис обслуживания (планирование ремонта)
- Медицинский домен (уведомление о недоступности)
- Платформа данных (аналитика отказов)

### EquipmentFailure
**Источник:** Агрегат Incident  
**Описание:** Произошёл отказ оборудования

**Полезная нагрузка:**
```json
{
  "incidentId": "uuid",
  "equipmentId": "uuid",
  "failureType": "enum",
  "severity": "enum",
  "description": "string",
  "reportedDate": "datetime",
  "reportedBy": "uuid",
  "impact": "object"
}
```
**Подписчики:**
- Медицинский домен (уведомление о недоступности техники)
- Сервис обслуживания (внеплановый ремонт)
- Платформа данных (аналитика отказов)

## 6. Платформа данных (Data Platform Context)

### DataProductCreated
**Источник:** Агрегат DataProduct  
**Описание:** Создан новый продукт данных

**Полезная нагрузка:**
```json
{
  "dataProductId": "uuid",
  "productName": "string",
  "domain": "enum",
  "owner": "uuid",
  "description": "string",
  "schema": "object",
  "sla": "object",
  "createdDate": "datetime"
}
```
**Подписчики:**
- Портал самообслуживания (доступность для аналитики)
- Каталог данных (регистрация метаданных)

### EventPublished
**Источник:** Агрегат Event  
**Описание:** Опубликовано событие

**Полезная нагрузка:**
```json
{
  "eventId": "uuid",
  "eventType": "string",
  "sourceDomain": "enum",
  "aggregateId": "uuid",
  "aggregateType": "string",
  "data": "object",
  "publishedDate": "datetime",
  "version": "integer"
}
```
**Подписчики:**
- Все домены (подписка на события)
- Data Lakehouse (архивация событий)

### PipelineCompleted
**Источник:** Агрегат DataProduct  
**Описание:** Завершён пайплайн обработки данных

**Полезная нагрузка:**
```json
{
  "pipelineId": "uuid",
  "dataProductId": "uuid",
  "executionId": "uuid",
  "status": "enum",
  "processedRecords": "integer",
  "executionTime": "integer",
  "completedDate": "datetime",
  "metrics": "object"
}
```
**Подписчики:**
- Портал самообслуживания (обновление данных)
- Каталог данных (обновление метаданных)

## 7. Портал самообслуживания (Self-Service Analytics Context)

### DashboardCreated
**Источник:** Агрегат Dashboard  
**Описание:** Создан новый дашборд

**Полезная нагрузка:**
```json
{
  "dashboardId": "uuid",
  "dashboardName": "string",
  "ownerId": "uuid",
  "description": "string",
  "widgets": "array",
  "layout": "object",
  "createdDate": "datetime",
  "permissions": "object"
}
```
**Подписчики:**
- Платформа данных (регистрация фактов использования)

### ReportGenerated
**Источник:** Агрегат Report  
**Описание:** Сформирован отчёт

**Полезная нагрузка:**
```json
{
  "reportId": "uuid",
  "reportName": "string",
  "ownerId": "uuid",
  "reportType": "enum",
  "parameters": "object",
  "executionTime": "integer",
  "generatedDate": "datetime",
  "fileSize": "integer"
}
```
**Подписчики:**
- Платформа данных (аналитика использования)

### QueryExecuted
**Источник:** Агрегат Query  
**Описание:** Выполнен аналитический запрос

**Полезная нагрузка:**
```json
{
  "queryId": "uuid",
  "userId": "uuid",
  "queryText": "string",
  "executionTime": "integer",
  "resultSize": "integer",
  "executedDate": "datetime",
  "performance": "object"
}
```
**Подписчики:**
- Платформа данных (мониторинг производительности запросов)

## События интеграции между доменами

| Отправитель | Получатель | Событие | Назначение |
|-------------|------------|---------|-------------|
| Медицинский домен | Финтех-домен | TreatmentCompleted → PaymentRequired | Инициирование оплаты за лечение |
| Финтех-домен | Медицинский домен | PaymentProcessed → TreatmentConfirmed | Подтверждение лечения после оплаты |
| Медицинский домен | Фармацевтический домен | PrescriptionCreated → InventoryCheck | Проверка наличия лекарств |
| Медицинский домен | Домен оборудования | EquipmentRequested → AvailabilityCheck | Проверка доступности оборудования |
| Медицинский домен | AI-домен | PatientDataUpdated → ModelRetrain | Запуск переобучения моделей |
| Домен оборудования | Сервис обслуживания | AnomalyDetected → MaintenanceRequired | Запрос на техническое обслуживание |

## Схемы событий

Все события должны соответствовать схеме Apache Avro для обеспечения совместимости версий:

```json
{
  "type": "record",
  "name": "DomainEvent",
  "namespace": "com.future.architecture.events",
  "fields": [
    {"name": "eventId", "type": "string"},
    {"name": "eventType", "type": "string"},
    {"name": "aggregateId", "type": "string"},
    {"name": "aggregateType", "type": "string"},
    {"name": "timestamp", "type": "long"},
    {"name": "version", "type": "int"},
    {"name": "data", "type": "string"},
    {"name": "metadata", "type": "map", "values": "string"}
  ]
}
```