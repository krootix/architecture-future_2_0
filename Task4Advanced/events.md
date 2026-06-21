# Каталог доменных событий — "Будущее 2.0"

## Обзор

Документ содержит каталог всех доменных событий, включая название, контекст-источник, семантику и минимальный контракт.

**Версия:** 1.0
**Дата:** Июнь 2026
**Статус:** Утверждена

---

## 1. Медицинский домен

### 1.1. PatientRegistered

| Аспект                | Описание                                                      |
|-----------------------|---------------------------------------------------------------|
| **Контекст-источник** | Медицинские карты                                             |
| **Семантика**         | Событие публикуется при регистрации нового пациента в системе |
| **Версия**            | 1.0                                                           |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440000",
  "eventType": "PatientRegistered",
  "timestamp": "2026-06-16T10:00:00Z",
  "source": "medical-card-service",
  "version": "1.0",
  "data": {
    "patientId": "550e8400-e29b-41d4-a716-446655440001",
    "firstName": "Иван",
    "lastName": "Петров",
    "middleName": "Иванович",
    "dateOfBirth": "1985-05-15",
    "gender": "MALE",
    "contactInfo": {
      "email": "ivan.petrov@example.com",
      "phone": "+7 (999) 123-45-67"
    },
    "address": {
      "country": "Россия",
      "city": "Москва",
      "street": "ул. Ленина",
      "house": "10",
      "apartment": "15"
    },
    "registeredAt": "2026-06-16T10:00:00Z",
    "registeredBy": "doctor-123"
  }
}
```

---

### 1.2. MedicalCardCreated

| Аспект                | Описание                                                    |
|-----------------------|-------------------------------------------------------------|
| **Контекст-источник** | Медицинские карты                                           |
| **Семантика**         | Событие публикуется при создании медицинской карты пациента |
| **Версия**            | 1.0                                                         |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440002",
  "eventType": "MedicalCardCreated",
  "timestamp": "2026-06-16T10:01:00Z",
  "source": "medical-card-service",
  "version": "1.0",
  "data": {
    "cardId": "550e8400-e29b-41d4-a716-446655440003",
    "patientId": "550e8400-e29b-41d4-a716-446655440001",
    "createdAt": "2026-06-16T10:01:00Z",
    "createdBy": "doctor-123",
    "bloodType": "A",
    "rhesusFactor": "+"
  }
}
```

---

### 1.3. AppointmentScheduled

| Аспект                | Описание                                                 |
|-----------------------|----------------------------------------------------------|
| **Контекст-источник** | Расписание                                               |
| **Семантика**         | Событие публикуется при записи пациента на прием к врачу |
| **Версия**            | 1.0                                                      |

**Контракт:**

```json

{
  "eventId": "550e8400-e29b-41d4-a716-446655440004",
  "eventType": "AppointmentScheduled",
  "timestamp": "2026-06-16T10:02:00Z",
  "source": "scheduling-service",
  "version": "1.0",
  "data": {
    "appointmentId": "550e8400-e29b-41d4-a716-446655440005",
    "patientId": "550e8400-e29b-41d4-a716-446655440001",
    "doctorId": "doctor-456",
    "clinicId": "clinic-789",
    "datetime": "2026-06-20T14:30:00Z",
    "durationMinutes": 30,
    "reason": "Боль в спине",
    "scheduledAt": "2026-06-16T10:02:00Z"
  }
}
```

---

### 1.4. AppointmentCompleted

| Аспект                | Описание                                           |
|-----------------------|----------------------------------------------------|
| **Контекст-источник** | Расписание                                         |
| **Семантика**         | Событие публикуется при завершении приема пациента |
| **Версия**            | 1.0                                                |

**Контракт:**

```json

{
  "eventId": "550e8400-e29b-41d4-a716-446655440006",
  "eventType": "AppointmentCompleted",
  "timestamp": "2026-06-20T15:00:00Z",
  "source": "scheduling-service",
  "version": "1.0",
  "data": {
    "appointmentId": "550e8400-e29b-41d4-a716-446655440005",
    "patientId": "550e8400-e29b-41d4-a716-446655440001",
    "doctorId": "doctor-456",
    "completedAt": "2026-06-20T15:00:00Z",
    "diagnosis": "Остеохондроз",
    "recommendations": "ЛФК, массаж"
  }
}
```

---

### 1.5. DiagnosticStarted

| Аспект                | Описание                                                     |
|-----------------------|--------------------------------------------------------------|
| **Контекст-источник** | Диагностика                                                  |
| **Семантика**         | Событие публикуется при начале диагностического исследования |
| **Версия**            | 1.0                                                          |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440007",
  "eventType": "DiagnosticStarted",
  "timestamp": "2026-06-16T10:03:00Z",
  "source": "diagnostic-service",
  "version": "1.0",
  "data": {
    "diagnosticId": "550e8400-e29b-41d4-a716-446655440008",
    "patientId": "550e8400-e29b-41d4-a716-446655440001",
    "testType": "MRI",
    "testCode": "MRI-001",
    "orderedBy": "doctor-456",
    "orderedAt": "2026-06-16T10:03:00Z"
  }
}
```

---

### 1.6. DiagnosticResultAdded

| Аспект                | Описание                                                  |
|-----------------------|-----------------------------------------------------------|
| **Контекст-источник** | Диагностика                                               |
| **Семантика**         | Событие публикуется при добавлении результата диагностики |
| **Версия**            | 1.0                                                       |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440009",
  "eventType": "DiagnosticResultAdded",
  "timestamp": "2026-06-16T10:04:00Z",
  "source": "diagnostic-service",
  "version": "1.0",
  "data": {
    "resultId": "550e8400-e29b-41d4-a716-446655440010",
    "patientId": "550e8400-e29b-41d4-a716-446655440001",
    "diagnosticId": "550e8400-e29b-41d4-a716-446655440008",
    "testType": "MRI",
    "resultData": {
      "findings": "Дегенеративные изменения",
      "conclusion": "Остеохондроз"
    },
    "performedAt": "2026-06-16T10:04:00Z",
    "performedBy": "radiologist-789"
  }
}
```

---

### 1.7. DiagnosticResultVerified

| Аспект                | Описание                                              |
|-----------------------|-------------------------------------------------------|
| **Контекст-источник** | Диагностика                                           |
| **Семантика**         | Событие публикуется при верификации результата врачом |
| **Версия**            | 1.0                                                   |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440011",
  "eventType": "DiagnosticResultVerified",
  "timestamp": "2026-06-16T10:05:00Z",
  "source": "diagnostic-service",
  "version": "1.0",
  "data": {
    "resultId": "550e8400-e29b-41d4-a716-446655440010",
    "patientId": "550e8400-e29b-41d4-a716-446655440001",
    "verifiedBy": "doctor-456",
    "verifiedAt": "2026-06-16T10:05:00Z",
    "status": "VERIFIED",
    "notes": "Диагноз подтвержден"
  }
}
```

---

### 1.8. TreatmentPrescribed

| Аспект                | Описание                                            |
|-----------------------|-----------------------------------------------------|
| **Контекст-источник** | Лечение                                             |
| **Семантика**         | Событие публикуется при назначении лечения пациенту |
| **Версия**            | 1.0                                                 |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440012",
  "eventType": "TreatmentPrescribed",
  "timestamp": "2026-06-16T10:06:00Z",
  "source": "treatment-service",
  "version": "1.0",
  "data": {
    "treatmentId": "550e8400-e29b-41d4-a716-446655440013",
    "patientId": "550e8400-e29b-41d4-a716-446655440001",
    "diagnosisId": "550e8400-e29b-41d4-a716-446655440010",
    "medications": [
      {
        "drugId": "drug-001",
        "name": "Ибупрофен",
        "dosage": "400 мг",
        "frequency": "2 раза в день",
        "duration": "7 дней"
      }
    ],
    "procedures": [
      {
        "procedureId": "proc-001",
        "name": "ЛФК",
        "frequency": "Ежедневно",
        "duration": "14 дней"
      }
    ],
    "startDate": "2026-06-16T10:06:00Z",
    "endDate": "2026-06-30T23:59:59Z",
    "prescribingDoctor": "doctor-456"
  }
}
```

---

### 1.9. TreatmentCompleted

| Аспект                | Описание                                   |
|-----------------------|--------------------------------------------|
| **Контекст-источник** | Лечение                                    |
| **Семантика**         | Событие публикуется при завершении лечения |
| **Версия**            | 1.0                                        |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440014",
  "eventType": "TreatmentCompleted",
  "timestamp": "2026-06-30T10:00:00Z",
  "source": "treatment-service",
  "version": "1.0",
  "data": {
    "treatmentId": "550e8400-e29b-41d4-a716-446655440013",
    "patientId": "550e8400-e29b-41d4-a716-446655440001",
    "completedAt": "2026-06-30T10:00:00Z",
    "outcome": "Улучшение состояния",
    "completedBy": "doctor-456"
  }
}
```

---

### 1.10. ImageUploaded

| Аспект                | Описание                                                  |
|-----------------------|-----------------------------------------------------------|
| **Контекст-источник** | Медицинские изображения                                   |
| **Семантика**         | Событие публикуется при загрузке медицинского изображения |
| **Версия**            | 1.0                                                       |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440015",
  "eventType": "ImageUploaded",
  "timestamp": "2026-06-16T10:04:30Z",
  "source": "imaging-service",
  "version": "1.0",
  "data": {
    "imageId": "550e8400-e29b-41d4-a716-446655440016",
    "patientId": "550e8400-e29b-41d4-a716-446655440001",
    "imageType": "MRI",
    "url": "https://storage.yandexcloud.net/images/mri-001.dcm",
    "fileSize": 10485760,
    "format": "DICOM",
    "uploadedAt": "2026-06-16T10:04:30Z",
    "uploadedBy": "radiologist-789"
  }
}
```

---

## 2. ИИ-домен

### 2.1. AIDiagnosticCompleted

| Аспект                | Описание                                                      |
|-----------------------|---------------------------------------------------------------|
| **Контекст-источник** | ИИ-диагностика                                                |
| **Семантика**         | Событие публикуется при завершении ИИ-диагностики изображения |
| **Версия**            | 1.0                                                           |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440017",
  "eventType": "AIDiagnosticCompleted",
  "timestamp": "2026-06-16T10:05:00Z",
  "source": "ai-diagnostic-service",
  "version": "1.0",
  "data": {
    "inferenceId": "550e8400-e29b-41d4-a716-446655440018",
    "imageId": "550e8400-e29b-41d4-a716-446655440016",
    "patientId": "550e8400-e29b-41d4-a716-446655440001",
    "modelId": "model-001",
    "modelVersion": "2.3.1",
    "result": {
      "diagnosis": "Остеохондроз",
      "confidence": 0.94,
      "probability": 0.87,
      "findings": {
        "spine": "Дегенеративные изменения дисков",
        "vertebrae": "Остеофиты в поясничном отделе"
      }
    },
    "processingTimeMs": 1245,
    "completedAt": "2026-06-16T10:05:00Z",
    "status": "COMPLETED"
  }
}
```

---

### 2.2. ImageProcessed

| Аспект                | Описание                                         |
|-----------------------|--------------------------------------------------|
| **Контекст-источник** | ИИ-диагностика                                   |
| **Семантика**         | Событие публикуется при обработке изображения ИИ |
| **Версия**            | 1.0                                              |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440019",
  "eventType": "ImageProcessed",
  "timestamp": "2026-06-16T10:04:50Z",
  "source": "ai-diagnostic-service",
  "version": "1.0",
  "data": {
    "imageId": "550e8400-e29b-41d4-a716-446655440016",
    "patientId": "550e8400-e29b-41d4-a716-446655440001",
    "processingStatus": "SUCCESS",
    "processingTimeMs": 4520,
    "modelId": "model-001",
    "preprocessedImageUrl": "https://storage.yandexcloud.net/images/mri-001-processed.dcm"
  }
}
```

---

## 3. Финтех-домен

### 3.1. AccountCreated

| Аспект                | Описание                                                  |
|-----------------------|-----------------------------------------------------------|
| **Контекст-источник** | Платежи и счета                                           |
| **Семантика**         | Событие публикуется при открытии нового финансового счета |
| **Версия**            | 1.0                                                       |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440020",
  "eventType": "AccountCreated",
  "timestamp": "2026-06-16T10:07:00Z",
  "source": "account-service",
  "version": "1.0",
  "data": {
    "accountId": "550e8400-e29b-41d4-a716-446655440021",
    "clientId": "550e8400-e29b-41d4-a716-446655440001",
    "accountNumber": "40817810000000000001",
    "accountType": "CURRENT",
    "currency": "RUB",
    "balance": 0.00,
    "openedAt": "2026-06-16T10:07:00Z",
    "status": "ACTIVE"
  }
}
```

---

### 3.2. AccountBlocked

| Аспект                | Описание                                 |
|-----------------------|------------------------------------------|
| **Контекст-источник** | Платежи и счета                          |
| **Семантика**         | Событие публикуется при блокировке счета |
| **Версия**            | 1.0                                      |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440022",
  "eventType": "AccountBlocked",
  "timestamp": "2026-06-16T10:08:00Z",
  "source": "account-service",
  "version": "1.0",
  "data": {
    "accountId": "550e8400-e29b-41d4-a716-446655440021",
    "clientId": "550e8400-e29b-41d4-a716-446655440001",
    "reason": "Подозрительная активность",
    "blockedAt": "2026-06-16T10:08:00Z",
    "blockedBy": "compliance-officer-001",
    "status": "BLOCKED"
  }
}
```

---

### 3.3. CreditAgreementCreated

| Аспект                | Описание                                             |
|-----------------------|------------------------------------------------------|
| **Контекст-источник** | Кредитование                                         |
| **Семантика**         | Событие публикуется при создании кредитного договора |
| **Версия**            | 1.0                                                  |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440023",
  "eventType": "CreditAgreementCreated",
  "timestamp": "2026-06-16T10:09:00Z",
  "source": "credit-service",
  "version": "1.0",
  "data": {
    "agreementId": "550e8400-e29b-41d4-a716-446655440024",
    "clientId": "550e8400-e29b-41d4-a716-446655440001",
    "contractNumber": "CR-2026-001",
    "amount": 1000000.00,
    "rate": 15.5,
    "termMonths": 24,
    "monthlyPayment": 48600.00,
    "status": "DRAFT",
    "createdAt": "2026-06-16T10:09:00Z",
    "createdBy": "credit-officer-001"
  }
}
```

---

### 3.4. CreditAgreementApproved

| Аспект                | Описание                                              |
|-----------------------|-------------------------------------------------------|
| **Контекст-источник** | Кредитование                                          |
| **Семантика**         | Событие публикуется при одобрении кредитного договора |
| **Версия**            | 1.0                                                   |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440025",
  "eventType": "CreditAgreementApproved",
  "timestamp": "2026-06-16T10:10:00Z",
  "source": "credit-service",
  "version": "1.0",
  "data": {
    "agreementId": "550e8400-e29b-41d4-a716-446655440024",
    "clientId": "550e8400-e29b-41d4-a716-446655440001",
    "contractNumber": "CR-2026-001",
    "approvedBy": "credit-officer-001",
    "approvedAt": "2026-06-16T10:10:00Z",
    "status": "APPROVED",
    "comments": "Клиент платежеспособен"
  }
}
```

---

### 3.5. PaymentProcessed

| Аспект                | Описание                                  |
|-----------------------|-------------------------------------------|
| **Контекст-источник** | Платежи и счета                           |
| **Семантика**         | Событие публикуется при обработке платежа |
| **Версия**            | 1.0                                       |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440026",
  "eventType": "PaymentProcessed",
  "timestamp": "2026-06-16T10:11:00Z",
  "source": "payment-service",
  "version": "1.0",
  "data": {
    "paymentId": "550e8400-e29b-41d4-a716-446655440027",
    "sourceAccountId": "550e8400-e29b-41d4-a716-446655440021",
    "destinationAccountId": "550e8400-e29b-41d4-a716-446655440028",
    "amount": 15000.00,
    "currency": "RUB",
    "type": "DEBIT",
    "description": "Оплата лечения",
    "status": "COMPLETED",
    "processedAt": "2026-06-16T10:11:00Z",
    "reference": "PAY-2026-06-16-001"
  }
}
```

---

### 3.6. ClientVerified

| Аспект                | Описание                                             |
|-----------------------|------------------------------------------------------|
| **Контекст-источник** | KYC/AML                                              |
| **Семантика**         | Событие публикуется при успешной верификации клиента |
| **Версия**            | 1.0                                                  |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440029",
  "eventType": "ClientVerified",
  "timestamp": "2026-06-16T10:12:00Z",
  "source": "kyc-service",
  "version": "1.0",
  "data": {
    "clientId": "550e8400-e29b-41d4-a716-446655440001",
    "verifiedAt": "2026-06-16T10:12:00Z",
    "verifiedBy": "compliance-officer-001",
    "verificationMethod": "PASSPORT",
    "status": "VERIFIED",
    "riskLevel": "LOW"
  }
}
```

---

### 3.7. InsurancePolicyIssued

| Аспект                | Описание                                          |
|-----------------------|---------------------------------------------------|
| **Контекст-источник** | Страхование                                       |
| **Семантика**         | Событие публикуется при выпуске страхового полиса |
| **Версия**            | 1.0                                               |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440030",
  "eventType": "InsurancePolicyIssued",
  "timestamp": "2026-06-16T10:13:00Z",
  "source": "insurance-service",
  "version": "1.0",
  "data": {
    "policyId": "550e8400-e29b-41d4-a716-446655440031",
    "clientId": "550e8400-e29b-41d4-a716-446655440001",
    "policyNumber": "INS-2026-001",
    "type": "MEDICAL",
    "coverage": 1000000.00,
    "premium": 15000.00,
    "startDate": "2026-06-16T10:13:00Z",
    "endDate": "2027-06-16T23:59:59Z",
    "status": "ACTIVE"
  }
}
```

---

### 3.8. TransactionCompleted

| Аспект                | Описание                                                 |
|-----------------------|----------------------------------------------------------|
| **Контекст-источник** | Платежи и счета                                          |
| **Семантика**         | Событие публикуется при завершении финансовой транзакции |
| **Версия**            | 1.0                                                      |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440032",
  "eventType": "TransactionCompleted",
  "timestamp": "2026-06-16T10:14:00Z",
  "source": "account-service",
  "version": "1.0",
  "data": {
    "transactionId": "550e8400-e29b-41d4-a716-446655440033",
    "accountId": "550e8400-e29b-41d4-a716-446655440021",
    "amount": -15000.00,
    "currency": "RUB",
    "type": "DEBIT",
    "balance": 85000.00,
    "previousBalance": 100000.00,
    "completedAt": "2026-06-16T10:14:00Z",
    "reference": "TXN-2026-06-16-001"
  }
}
```

---

## 4. Домен клиник

### 4.1. DoctorHired

| Аспект                | Описание                                       |
|-----------------------|------------------------------------------------|
| **Контекст-источник** | Управление персоналом                          |
| **Семантика**         | Событие публикуется при приеме на работу врача |
| **Версия**            | 1.0                                            |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440034",
  "eventType": "DoctorHired",
  "timestamp": "2026-06-16T10:15:00Z",
  "source": "staff-service",
  "version": "1.0",
  "data": {
    "doctorId": "doctor-456",
    "clinicId": "clinic-789",
    "firstName": "Анна",
    "lastName": "Смирнова",
    "specialization": "Терапевт",
    "hireDate": "2026-06-16T10:15:00Z",
    "status": "ACTIVE",
    "licenseNumber": "LIC-2026-001"
  }
}
```

---

### 4.2. DrugDispensed

| Аспект                | Описание                                           |
|-----------------------|----------------------------------------------------|
| **Контекст-источник** | Инвентаризация                                     |
| **Семантика**         | Событие публикуется при отпуске лекарства пациенту |
| **Версия**            | 1.0                                                |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440035",
  "eventType": "DrugDispensed",
  "timestamp": "2026-06-16T10:16:00Z",
  "source": "inventory-service",
  "version": "1.0",
  "data": {
    "dispenseId": "550e8400-e29b-41d4-a716-446655440036",
    "drugId": "drug-001",
    "drugName": "Ибупрофен",
    "patientId": "550e8400-e29b-41d4-a716-446655440001",
    "treatmentId": "550e8400-e29b-41d4-a716-446655440013",
    "prescriptionId": "550e8400-e29b-41d4-a716-446655440037",
    "quantity": 20,
    "unit": "таблетки",
    "dispensedAt": "2026-06-16T10:16:00Z",
    "dispensedBy": "pharmacist-001",
    "clinicId": "clinic-789",
    "remainingStock": 80
  }
}
```

---

### 4.3. InventoryUsed

| Аспект                | Описание                                               |
|-----------------------|--------------------------------------------------------|
| **Контекст-источник** | Инвентаризация                                         |
| **Семантика**         | Событие публикуется при использовании товара со склада |
| **Версия**            | 1.0                                                    |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440038",
  "eventType": "InventoryUsed",
  "timestamp": "2026-06-16T10:17:00Z",
  "source": "inventory-service",
  "version": "1.0",
  "data": {
    "itemId": "550e8400-e29b-41d4-a716-446655440039",
    "itemName": "Шприцы 5 мл",
    "clinicId": "clinic-789",
    "quantityUsed": 10,
    "unit": "шт",
    "usedFor": "Пациент #001",
    "usedAt": "2026-06-16T10:17:00Z",
    "usedBy": "nurse-002",
    "remainingStock": 90
  }
}
```

---

### 4.4. ScheduleCreated

| Аспект                | Описание                                          |
|-----------------------|---------------------------------------------------|
| **Контекст-источник** | Расписание                                        |
| **Семантика**         | Событие публикуется при создании расписания врача |
| **Версия**            | 1.0                                               |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440040",
  "eventType": "ScheduleCreated",
  "timestamp": "2026-06-16T10:18:00Z",
  "source": "scheduling-service",
  "version": "1.0",
  "data": {
    "scheduleId": "550e8400-e29b-41d4-a716-446655440041",
    "doctorId": "doctor-456",
    "clinicId": "clinic-789",
    "date": "2026-06-20",
    "timeSlots": [
      {
        "startTime": "09:00",
        "endTime": "09:30",
        "status": "AVAILABLE"
      },
      {
        "startTime": "09:30",
        "endTime": "10:00",
        "status": "AVAILABLE"
      }
    ],
    "createdAt": "2026-06-16T10:18:00Z",
    "createdBy": "admin-001"
  }
}
```

---

## 5. Домен аналитики

### 5.1. DataMartUpdated

| Аспект                | Описание                                          |
|-----------------------|---------------------------------------------------|
| **Контекст-источник** | Витрины данных                                    |
| **Семантика**         | Событие публикуется при обновлении витрины данных |
| **Версия**            | 1.0                                               |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440042",
  "eventType": "DataMartUpdated",
  "timestamp": "2026-06-16T10:19:00Z",
  "source": "datamart-service",
  "version": "1.0",
  "data": {
    "martId": "550e8400-e29b-41d4-a716-446655440043",
    "martName": "Пациентская аналитика",
    "updateType": "INCREMENTAL",
    "rowsAffected": 150,
    "updatedAt": "2026-06-16T10:19:00Z",
    "status": "SUCCESS"
  }
}
```

---

### 5.2. ReportGenerated

| Аспект                | Описание                                 |
|-----------------------|------------------------------------------|
| **Контекст-источник** | Отчетность                               |
| **Семантика**         | Событие публикуется при генерации отчета |
| **Версия**            | 1.0                                      |

**Контракт:**

```json
{
  "eventId": "550e8400-e29b-41d4-a716-446655440044",
  "eventType": "ReportGenerated",
  "timestamp": "2026-06-16T10:20:00Z",
  "source": "report-service",
  "version": "1.0",
  "data": {
    "reportId": "550e8400-e29b-41d4-a716-446655440045",
    "reportName": "Отчет по пациентам",
    "reportType": "PDF",
    "generatedAt": "2026-06-16T10:20:00Z",
    "generatedBy": "analyst-001",
    "url": "https://storage.yandexcloud.net/reports/report-001.pdf",
    "size": 1048576,
    "status": "SUCCESS"
  }
}
```

---

## 6. Сводная таблица событий

| #  | Событие                  | Контекст-источник       | Версия |
|----|--------------------------|-------------------------|--------|
| 1  | PatientRegistered        | Медицинские карты       | 1.0    |
| 2  | MedicalCardCreated       | Медицинские карты       | 1.0    |
| 3  | AppointmentScheduled     | Расписание              | 1.0    |
| 4  | AppointmentCompleted     | Расписание              | 1.0    |
| 5  | DiagnosticStarted        | Диагностика             | 1.0    |
| 6  | DiagnosticResultAdded    | Диагностика             | 1.0    |
| 7  | DiagnosticResultVerified | Диагностика             | 1.0    |
| 8  | TreatmentPrescribed      | Лечение                 | 1.0    |
| 9  | TreatmentCompleted       | Лечение                 | 1.0    |
| 10 | ImageUploaded            | Медицинские изображения | 1.0    |
| 11 | AIDiagnosticCompleted    | ИИ-диагностика          | 1.0    |
| 12 | ImageProcessed           | ИИ-диагностика          | 1.0    |
| 13 | AccountCreated           | Платежи и счета         | 1.0    |
| 14 | AccountBlocked           | Платежи и счета         | 1.0    |
| 15 | CreditAgreementCreated   | Кредитование            | 1.0    |
| 16 | CreditAgreementApproved  | Кредитование            | 1.0    |
| 17 | PaymentProcessed         | Платежи и счета         | 1.0    |
| 18 | ClientVerified           | KYC/AML                 | 1.0    |
| 19 | InsurancePolicyIssued    | Страхование             | 1.0    |
| 20 | TransactionCompleted     | Платежи и счета         | 1.0    |
| 21 | DoctorHired              | Управление персоналом   | 1.0    |
| 22 | DrugDispensed            | Инвентаризация          | 1.0    |
| 23 | InventoryUsed            | Инвентаризация          | 1.0    |
| 24 | ScheduleCreated          | Расписание              | 1.0    |
| 25 | DataMartUpdated          | Витрины данных          | 1.0    |
| 26 | ReportGenerated          | Отчетность              | 1.0    |
