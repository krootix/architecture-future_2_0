# Агрегаты — "Будущее 2.0"

## Обзор

Документ содержит описание ключевых агрегатов для каждого домена компании "Будущее 2.0". 
Для каждого агрегата определены границы, инварианты и ключевые идентификаторы.

---

## 1. Медицинский домен

### 1.1. Patient (Пациент)

| Аспект               | Описание                                |
|----------------------|-----------------------------------------|
| **Корневой агрегат** | Да                                      |
| **Границы**          | Управление всей информацией о пациенте  |
| **Идентификатор**    | patientId (UUID)                        |
| **Ключи**            | patientId (PK), email (UK), phone (UK)  |

#### Атрибуты

| Поле          | Тип                             | Описание                 |
|---------------|---------------------------------|--------------------------|
| patientId     | UUID                            | Уникальный идентификатор |
| firstName     | String                          | Имя                      |
| lastName      | String                          | Фамилия                  |
| middleName    | String                          | Отчество                 |
| dateOfBirth   | Date                            | Дата рождения            |
| gender        | Enum (MALE/FEMALE/OTHER)        | Пол                      |
| contactInfo   | ContactInfo                     | Контактная информация    |
| address       | Address                         | Адрес проживания         |
| insuranceInfo | InsuranceInfo                   | Информация о страховке   |
| status        | Enum (ACTIVE/INACTIVE/DECEASED) | Статус                   |
| createdAt     | DateTime                        | Дата создания            |
| updatedAt     | DateTime                        | Дата обновления          |
| createdBy     | String                          | Кто создал               |
| updatedBy     | String                          | Кто обновил              |

#### Инварианты

1. patientId не может быть null
2. firstName и lastName не могут быть пустыми
3. dateOfBirth должен быть в прошлом
4. contactInfo должен содержать email или телефон
5. email должен быть уникальным
6. phone должен быть уникальным
7. Статус не может быть изменен на ACTIVE после DEACTIVATED

#### Методы

| Метод               | Описание                         | Событие             |
|---------------------|----------------------------------|---------------------|
| register()          | Регистрация нового пациента      | PatientRegistered   |
| updateContactInfo() | Обновление контактной информации | PatientUpdated      |
| assignToDoctor()    | Назначение лечащего врача        | DoctorAssigned      |
| activateInsurance() | Активация страховки              | InsuranceActivated  |
| deactivate()        | Деактивация пациента             | PatientDeactivated  |

---

### 1.2. MedicalCard (Медицинская карта)

| Аспект               | Описание                                 |
|----------------------|------------------------------------------|
| **Корневой агрегат** | Да                                       |
| **Границы**          | Управление медицинской историей пациента |
| **Идентификатор**    | cardId (UUID)                            |
| **Ключи**            | cardId (PK), patientId (FK)              |

#### Атрибуты

| Поле            | Тип                         | Описание                   |
|-----------------|-----------------------------|----------------------------|
| cardId          | UUID                        | Уникальный идентификатор   |
| patientId       | UUID                        | ID пациента                |
| diagnoses       | List<Diagnosis>             | Список диагнозов           |
| treatments      | List<Treatment>             | История лечения            |
| allergies       | List<Allergy>               | Аллергии                   |
| chronicDiseases | List<ChronicDisease>        | Хронические заболевания    |
| bloodType       | String                      | Группа крови (A, B, AB, O) |
| rhesusFactor    | String                      | Резус-фактор (+/-)         |
| height          | Decimal                     | Рост (см)                  |
| weight          | Decimal                     | Вес (кг)                   |
| status          | Enum (OPEN/CLOSED/ARCHIVED) | Статус                     |
| createdAt       | DateTime                    | Дата создания              |
| updatedAt       | DateTime                    | Дата обновления            |

#### Инварианты

1. cardId не может быть null
2. patientId должен существовать в системе
3. Диагнозы должны иметь дату
4. Лечение должно быть назначено врачом
5. Аллергии не могут дублироваться
6. Карта не может быть закрыта с активным лечением

#### Методы

| Метод             | Описание            | Событие            |
|-------------------|---------------------|--------------------|
| create()          | Создание медкарты   | MedicalCardCreated |
| addDiagnosis()    | Добавление диагноза | DiagnosisAdded     |
| addTreatment()    | Добавление лечения  | TreatmentAdded     |
| updateAllergies() | Обновление аллергий | AllergiesUpdated   |
| close()           | Закрытие карты      | MedicalCardClosed  |

---

### 1.3. DiagnosticResult (Результат диагностики)

| Аспект               | Описание                                             |
|----------------------|------------------------------------------------------|
| **Корневой агрегат** | Да                                                   |
| **Границы**          | Управление результатами диагностических исследований |
| **Идентификатор**    | resultId (UUID)                                      |
| **Ключи**            | resultId (PK), patientId (FK), orderId (FK)          |

#### Атрибуты

| Поле           | Тип                              | Описание                              |
|----------------|----------------------------------|---------------------------------------|
| resultId       | UUID                             | Уникальный идентификатор              |
| patientId      | UUID                             | ID пациента                           |
| orderId        | UUID                             | ID заказа на диагностику              |
| testType       | String                           | Тип исследования                      |
| testCode       | String                           | Код исследования                      |
| resultData     | JSON                             | Данные результата                     |
| referenceRange | String                           | Референтные значения                  |
| performedAt    | DateTime                         | Дата проведения                       |
| performedBy    | String                           | Кто проводил                          |
| verifiedBy     | String                           | ID врача, верифицировавшего результат |
| verifiedAt     | DateTime                         | Дата верификации                      |
| status         | Enum (PENDING/VERIFIED/REJECTED) | Статус                                |
| medicalImageId | UUID                             | ID медицинского изображения           |
| notes          | String                           | Примечания                            |

#### Инварианты

1. resultId не может быть null
2. patientId должен существовать
3. testType должен быть из справочника
4. Статус не может быть VERIFIED без verifiedBy
5. Статус не может быть REJECTED без причины
6. resultData должен соответствовать testType

#### Методы

| Метод          | Описание                      | Событие                  |
|----------------|-------------------------------|--------------------------|
| addResult()    | Добавление результата         | DiagnosticResultAdded    |
| verify()       | Верификация результата врачом | DiagnosticResultVerified |
| reject()       | Отклонение результата         | DiagnosticResultRejected |
| attachImage()  | Прикрепление изображения      | ImageAttached            |

---

### 1.4. Treatment (Лечение)

| Аспект               | Описание                                            |
|----------------------|-----------------------------------------------------|
| **Корневой агрегат** | Да                                                  |
| **Границы**          | Управление процессом лечения                        |
| **Идентификатор**    | treatmentId (UUID)                                  |
| **Ключи**            | treatmentId (PK), patientId (FK), diagnosisId (FK)  |

#### Атрибуты

| Поле                | Тип                               | Описание                 |
|---------------------|-----------------------------------|--------------------------|
| treatmentId         | UUID                              | Уникальный идентификатор |
| patientId           | UUID                              | ID пациента              |
| diagnosisId         | UUID                              | ID диагноза (из карты)   |
| medications         | List<Medication>                  | Назначенные препараты    |
| procedures          | List<Procedure>                   | Назначенные процедуры    |
| startDate           | DateTime                          | Дата начала лечения      |
| endDate             | DateTime                          | Дата окончания           |
| status              | Enum (ACTIVE/COMPLETED/CANCELLED) | Статус                   |
| prescribingDoctorId | String                            | ID лечащего врача        |
| treatmentPlan       | String                            | План лечения             |
| outcome             | String                            | Результат лечения        |
| notes               | String                            | Примечания               |

#### Инварианты

1. treatmentId не может быть null
2. patientId должен существовать
3. startDate не может быть позже endDate
4. Хотя бы одно лекарство ИЛИ процедура должны быть назначены
5. Статус не может быть COMPLETED без outcome
6. Лекарства должны быть в наличии (проверка с инвентаризацией)

#### Методы

| Метод           | Описание             | Событие             |
|-----------------|----------------------|---------------------|
| prescribe()     | Назначение лечения   | TreatmentPrescribed |
| addMedication() | Добавление препарата | MedicationAdded     |
| complete()      | Завершение лечения   | TreatmentCompleted  |
| cancel()        | Отмена лечения       | TreatmentCancelled  |

---

## 2. Финтех-домен

### 2.1. Account (Финансовый счет)

| Аспект               | Описание                                           |
|----------------------|----------------------------------------------------|
| **Корневой агрегат** | Да                                                 |
| **Границы**          | Управление финансовыми счетами клиентов            |
| **Идентификатор**    | accountId (UUID)                                   |
| **Ключи**            | accountId (PK), clientId (FK), accountNumber (UK)  |

#### Атрибуты

| Поле               | Тип                           | Описание                   |
|--------------------|-------------------------------|----------------------------|
| accountId          | UUID                          | Уникальный идентификатор   |
| clientId           | UUID                          | ID клиента                 |
| accountNumber      | String                        | Номер счета                |
| accountType        | Enum (CURRENT/SAVINGS/CREDIT) | Тип счета                  |
| currency           | String                        | Валюта (RUB, USD, EUR)     |
| balance            | Decimal                       | Текущий баланс             |
| frozenAmount       | Decimal                       | Замороженная сумма         |
| availableBalance   | Decimal                       | Доступный баланс           |
| status             | Enum (ACTIVE/BLOCKED/CLOSED)  | Статус                     |
| openedAt           | DateTime                      | Дата открытия              |
| closedAt           | DateTime                      | Дата закрытия              |
| lastTransactionAt  | DateTime                      | Дата последней транзакции  |

#### Инварианты

1. accountId не может быть null
2. clientId должен существовать
3. accountNumber должен быть уникальным
4. balance >= 0
5. frozenAmount <= balance
6. availableBalance = balance - frozenAmount
7. Статус не может быть ACTIVE при negative balance

#### Методы

| Метод      | Описание          | Событие              |
|------------|-------------------|----------------------|
| open()     | Открытие счета    | AccountCreated       |
| deposit()  | Пополнение счета  | TransactionCompleted |
| withdraw() | Списание со счета | TransactionCompleted |
| block()    | Блокировка счета  | AccountBlocked       |
| close()    | Закрытие счета    | AccountClosed        |

---

### 2.2. CreditAgreement (Кредитный договор)

| Аспект               | Описание                                              |
|----------------------|-------------------------------------------------------|
| **Корневой агрегат** | Да                                                    |
| **Границы**          | Управление кредитными договорами                      |
| **Идентификатор**    | agreementId (UUID)                                    |
| **Ключи**            | agreementId (PK), clientId (FK), contractNumber (UK)  |

#### Атрибуты

| Поле             | Тип                                                       | Описание                    |
|------------------|-----------------------------------------------------------|-----------------------------|
| agreementId      | UUID                                                      | Уникальный идентификатор    |
| clientId         | UUID                                                      | ID клиента                  |
| contractNumber   | String                                                    | Номер договора              |
| amount           | Decimal                                                   | Сумма кредита               |
| rate             | Decimal                                                   | Процентная ставка (годовая) |
| termMonths       | Integer                                                   | Срок в месяцах              |
| monthlyPayment   | Decimal                                                   | Ежемесячный платеж          |
| status           | Enum (DRAFT/APPROVED/REJECTED/ACTIVE/COMPLETED/DEFAULTED) | Статус                      |
| approvedBy       | String                                                    | ID одобрившего              |
| approvedAt       | DateTime                                                  | Дата одобрения              |
| disbursedAt      | DateTime                                                  | Дата выдачи                 |
| nextPaymentDate  | DateTime                                                  | Дата следующего платежа     |
| remainingAmount  | Decimal                                                   | Остаток долга               |

#### Инварианты

1. agreementId не может быть null
2. clientId должен существовать
3. contractNumber должен быть уникальным
4. Сумма кредита должна быть > 0
5. Ставка должна быть >= 0
6. Срок должен быть > 0
7. Статус не может быть ACTIVE без approvedAt
8. remainingAmount >= 0

#### Методы

| Метод         | Описание             | Событие                   |
|---------------|----------------------|---------------------------|
| create()      | Создание договора    | CreditAgreementCreated    |
| approve()     | Одобрение договора   | CreditAgreementApproved   |
| reject()      | Отклонение договора  | CreditAgreementRejected   |
| disburse()    | Выдача кредита       | CreditDisbursed           |
| makePayment() | Внесение платежа     | PaymentReceived           |
| complete()    | Завершение договора  | CreditAgreementCompleted  |

---

### 2.3. Payment (Платеж)

| Аспект               | Описание                                              |
|----------------------|-------------------------------------------------------|
| **Корневой агрегат** | Да                                                    |
| **Границы**          | Управление платежами                                  |
| **Идентификатор**    | paymentId (UUID)                                      |
| **Ключи**            | paymentId (PK), transactionId (UK), agreementId (FK)  |

#### Атрибуты

| Поле                 | Тип                                                   | Описание                 |
|----------------------|-------------------------------------------------------|--------------------------|
| paymentId            | UUID                                                  | Уникальный идентификатор |
| sourceAccountId      | UUID                                                  | Счет источника           |
| destinationAccountId | UUID                                                  | Счет назначения          |
| agreementId          | UUID                                                  | ID кредитного договора   |
| amount               | Decimal                                               | Сумма                    |
| currency             | String                                                | Валюта                   |
| status               | Enum (INITIATED/PROCESSING/COMPLETED/FAILED/REVERSED) | Статус                   |
| type                 | Enum (DEBIT/CREDIT/TRANSFER)                          | Тип платежа              |
| description          | String                                                | Назначение платежа       |
| processedAt          | DateTime                                              | Дата обработки           |
| failedReason         | String                                                | Причина отказа           |
| reference            | String                                                | Внешний референс         |

#### Инварианты

1. paymentId не может быть null
2. sourceAccountId или destinationAccountId должны существовать
3. Сумма должна быть > 0
4. sourceAccountId != destinationAccountId (для TRANSFER)
5. Статус не может быть COMPLETED без processedAt
6. Статус не может быть FAILED без failedReason

#### Методы

| Метод      | Описание           | Событие          |
|------------|--------------------|------------------|
| initiate() | Инициация платежа  | PaymentInitiated |
| process()  | Обработка платежа  | PaymentProcessed |
| complete() | Завершение платежа | PaymentCompleted |
| fail()     | Отказ в платеже    | PaymentFailed    |
| reverse()  | Отмена платежа     | PaymentReversed  |

---

## 3. Домен клиник

### 3.1. Clinic (Клиника)

| Аспект               | Описание                                          |
|----------------------|---------------------------------------------------|
| **Корневой агрегат** | Да                                                |
| **Границы**          | Управление клиниками                              |
| **Идентификатор**    | clinicId (UUID)                                   |
| **Ключи**            | clinicId (PK), inn (UK), registrationNumber (UK)  |

#### Атрибуты

| Поле               | Тип                    | Описание                 |
|--------------------|------------------------|--------------------------|
| clinicId           | UUID                   | Уникальный идентификатор |
| name               | String                 | Название клиники         |
| inn                | String                 | ИНН                      |
| registrationNumber | String                 | Регистрационный номер    |
| address            | Address                | Адрес                    |
| phone              | String                 | Телефон                  |
| email              | String                 | Email                    |
| departments        | List<Department>       | Отделения                |
| status             | Enum (ACTIVE/INACTIVE) | Статус                   |
| openedAt           | DateTime               | Дата открытия            |
| licenseNumber      | String                 | Номер лицензии           |
| licenseExpiry      | Date                   | Срок действия лицензии   |

#### Инварианты

1. clinicId не может быть null
2. name не может быть пустым
3. inn должен быть уникальным
4. address должен быть заполнен
5. licenseNumber должен быть валидным
6. Статус не может быть ACTIVE без лицензии

#### Методы

| Метод           | Описание             | Событие            |
|-----------------|----------------------|--------------------|
| create()        | Создание клиники     | ClinicCreated      |
| update()        | Обновление данных    | ClinicUpdated      |
| addDepartment() | Добавление отделения | DepartmentAdded    |
| activate()      | Активация            | ClinicActivated    |
| deactivate()    | Деактивация          | ClinicDeactivated  |

---

### 3.2. InventoryItem (Товар на складе)

| Аспект               | Описание                                       |
|----------------------|------------------------------------------------|
| **Корневой агрегат** | Да                                             |
| **Границы**          | Управление товарными запасами                  |
| **Идентификатор**    | itemId (UUID)                                  |
| **Ключи**            | itemId (PK), barcode (UK), name+clinicId (UK)  |

#### Атрибуты

| Поле            | Тип                                | Описание                 |
|-----------------|------------------------------------|--------------------------|
| itemId          | UUID                               | Уникальный идентификатор |
| clinicId        | UUID                               | ID клиники               |
| name            | String                             | Название                 |
| barcode         | String                             | Штрих-код                |
| category        | String                             | Категория                |
| quantity        | Integer                            | Текущее количество       |
| unit            | String                             | Единица измерения        |
| price           | Decimal                            | Цена за единицу          |
| expiryDate      | Date                               | Дата истечения срока     |
| storageLocation | String                             | Место хранения           |
| minQuantity     | Integer                            | Минимальный остаток      |
| maxQuantity     | Integer                            | Максимальный остаток     |
| status          | Enum (AVAILABLE/EXPIRED/DEPLETED)  | Статус                   |

#### Инварианты

1. itemId не может быть null
2. clinicId должен существовать
3. quantity >= 0
4. minQuantity >= 0
5. maxQuantity >= minQuantity
6. price >= 0
7. Статус EXPIRED если expiryDate < today

#### Методы

| Метод                | Описание                      | Событие            |
|----------------------|-------------------------------|--------------------|
| addStock()           | Поступление товара            | InventoryAdded     |
| useStock()           | Использование товара          | InventoryUsed      |
| checkExpiry()        | Проверка срока годности       | InventoryExpired   |
| reorder()            | Заказ товара                  | ReorderRequested   |
| adjustMinQuantity()  | Корректировка min количества  | InventoryAdjusted  |

---

### 3.3. Drug (Лекарственный препарат)

| Аспект               | Описание                              |
|----------------------|---------------------------------------|
| **Корневой агрегат** | Да (наследует InventoryItem)          |
| **Границы**          | Управление лекарственными препаратами |
| **Идентификатор**    | drugId (UUID)                         |
| **Ключи**            | drugId (PK), registrationNumber (UK)  |

#### Атрибуты

| Поле                 | Тип     | Описание                 |
|----------------------|---------|--------------------------|
| drugId               | UUID    | Уникальный идентификатор |
| inventoryItemId      | UUID    | Ссылка на InventoryItem  |
| registrationNumber   | String  | Регистрационный номер    |
| activeSubstance      | String  | Действующее вещество     |
| dosage               | String  | Дозировка                |
| form                 | String  | Лекарственная форма      |
| manufacturer         | String  | Производитель            |
| prescriptionRequired | Boolean | Требуется рецепт         |
| storageConditions    | String  | Условия хранения         |
| sideEffects          | String  | Побочные эффекты         |

#### Инварианты

1. drugId не может быть null
2. registrationNumber должен быть уникальным
3. dosage не может быть пустым
4. activeSubstance не может быть пустым

#### Методы

| Метод               | Описание           | Событие             |
|---------------------|--------------------|---------------------|
| dispense()          | Отпуск лекарства   | DrugDispensed       |
| checkAvailability() | Проверка наличия   | AvailabilityChecked |
| updateBatch()       | Обновление партии  | BatchUpdated        |

---

## 4. Домен аналитики

### 4.1. DataMart (Витрина данных)

| Аспект               | Описание                    |
|----------------------|-----------------------------|
| **Корневой агрегат** | Да                          |
| **Границы**          | Управление витринами данных |
| **Идентификатор**    | martId (UUID)               |
| **Ключи**            | martId (PK), name (UK)      |

#### Атрибуты

| Поле            | Тип                                     | Описание                 |
|-----------------|-----------------------------------------|--------------------------|
| martId          | UUID                                    | Уникальный идентификатор |
| name            | String                                  | Название витрины         |
| description     | String                                  | Описание                 |
| type            | Enum (OPERATIONAL/ANALYTICAL/REPORTING) | Тип                      |
| dimensions      | List<Dimension>                         | Измерения                |
| facts           | List<Fact>                              | Факты                    |
| refreshSchedule | String                                  | Расписание обновления    |
| status          | Enum (ACTIVE/UPDATING/INACTIVE)         | Статус                   |
| lastRefreshedAt | DateTime                                | Последнее обновление     |
| rowCount        | Long                                    | Количество строк         |

#### Инварианты

1. martId не может быть null
2. name должен быть уникальным
3. type должен быть указан
4. refreshSchedule должен быть валидным
5. Статус не может быть ACTIVE при наличии ошибок

#### Методы

| Метод          | Описание           | Событие           |
|----------------|--------------------|-------------------|
| create()       | Создание витрины   | DataMartCreated   |
| refresh()      | Обновление витрины | DataMartRefreshed |
| updateSchema() | Обновление схемы   | DataMartUpdated   |
| delete()       | Удаление витрины   | DataMartDeleted   |

---

## 5. ИИ-домен

### 5.1. MLModel (Модель машинного обучения)

| Аспект               | Описание                         |
|----------------------|----------------------------------|
| **Корневой агрегат** | Да                               |
| **Границы**          | Управление моделями ИИ           |
| **Идентификатор**    | modelId (UUID)                   |
| **Ключи**            | modelId (PK), version+name (UK)  |

#### Атрибуты

| Поле        | Тип                                       | Описание                 |
|-------------|-------------------------------------------|--------------------------|
| modelId     | UUID                                      | Уникальный идентификатор |
| name        | String                                    | Название модели          |
| version     | String                                    | Версия модели            |
| type        | String                                    | Тип модели               |
| framework   | String                                    | Фреймворк                |
| metrics     | JSON                                      | Метрики качества         |
| status      | Enum (TRAINING/VALIDATED/PROD/DEPRECATED) | Статус                   |
| trainedAt   | DateTime                                  | Дата обучения            |
| validatedAt | DateTime                                  | Дата валидации           |
| deployedAt  | DateTime                                  | Дата деплоя              |
| accuracy    | Decimal                                   | Точность                 |
| recall      | Decimal                                   | Полнота                  |
| f1Score     | Decimal                                   | F1-мера                  |

#### Инварианты

1. modelId не может быть null
2. name + version должны быть уникальны
3. Метрики должны быть в [0, 1]
4. Статус не может быть PROD без validation
5. Статус не может быть DEPRECATED без причин

#### Методы

| Метод        | Описание         | Событие          |
|--------------|------------------|------------------|
| train()      | Обучение модели  | ModelTrained     |
| validate()   | Валидация модели | ModelValidated   |
| deploy()     | Деплой модели    | ModelDeployed    |
| deprecate()  | Отзыв модели     | ModelDeprecated  |

---

### 5.2. InferenceResult (Результат инференса)

| Аспект               | Описание                               |
|----------------------|----------------------------------------|
| **Корневой агрегат** | Да                                     |
| **Границы**          | Управление результатами ИИ-диагностики |
| **Идентификатор**    | inferenceId (UUID)                     |
| **Ключи**            | inferenceId (PK), imageId (FK)         |

#### Атрибуты

| Поле             | Тип                                        | Описание                    |
|------------------|--------------------------------------------|-----------------------------|
| inferenceId      | UUID                                       | Уникальный идентификатор    |
| modelId          | UUID                                       | ID использованной модели    |
| imageId          | UUID                                       | ID медицинского изображения |
| result           | JSON                                       | Результат инференса         |
| confidence       | Decimal                                    | Уверенность (0-1)           |
| processingTimeMs | Long                                       | Время обработки в мс        |
| status           | Enum (PENDING/PROCESSING/COMPLETED/FAILED) | Статус                      |
| performedAt      | DateTime                                   | Дата выполнения             |
| errorMessage     | String                                     | Сообщение об ошибке         |

#### Инварианты

1. inferenceId не может быть null
2. modelId должен существовать
3. imageId должен существовать
4. confidence должен быть в [0, 1]
5. Статус не может быть COMPLETED без result
6. Статус не может быть FAILED без errorMessage

#### Методы

| Метод      | Описание             | Событие               |
|------------|----------------------|-----------------------|
| process()  | Запуск инференса     | InferenceStarted      |
| complete() | Завершение инференса | AIDiagnosticCompleted |
| fail()     | Ошибка инференса     | InferenceFailed       |

---

## 6. Сводная таблица агрегатов

| Домен       | Агрегат          | Корневой | Ключи                       | Основные события       |
|-------------|------------------|----------|-----------------------------|------------------------|
| Медицинский | Patient          | Да       | patientId, email            | PatientRegistered      |
| Медицинский | MedicalCard      | Да       | cardId, patientId           | MedicalCardCreated     |
| Медицинский | DiagnosticResult | Да       | resultId, patientId         | DiagnosticResultAdded  |
| Медицинский | Treatment        | Да       | treatmentId, patientId      | TreatmentPrescribed    |
| Финтех      | Account          | Да       | accountId, accountNumber    | AccountCreated         |
| Финтех      | CreditAgreement  | Да       | agreementId, contractNumber | CreditAgreementCreated |
| Финтех      | Payment          | Да       | paymentId, transactionId    | PaymentProcessed       |
| Клиники     | Clinic           | Да       | clinicId, inn               | ClinicCreated          |
| Клиники     | InventoryItem    | Да       | itemId, barcode             | InventoryAdded         |
| Клиники     | Drug             | Да       | drugId, registrationNumber  | DrugDispensed          |
| Аналитика   | DataMart         | Да       | martId, name                | DataMartUpdated        |
| ИИ          | MLModel          | Да       | modelId, version            | ModelDeployed          |
| ИИ          | InferenceResult  | Да       | inferenceId, imageId        | AIDiagnosticCompleted  |

