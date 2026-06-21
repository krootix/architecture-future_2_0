# Event Storming — "Будущее 2.0"

## Обзор

Документ содержит Event Storming-диаграмму, отражающую ключевые события, публикуемые доменами компании "Будущее 2.0". Диаграмма показывает источники событий и их подписчиков.

**Версия:** 1.0  
**Дата:** Июнь 2026  
**Статус:** Утверждена

---

## 1. Event Storming Диаграмма (PlantUML)

Диаграмма доступна в файле `event-storming.puml`.

---

## 2. Основные потоки событий

### 2.1. Поток: Регистрация пациента

```mermaid
sequenceDiagram
    participant M as Медицинский домен
    participant C as Домен клиник
    participant F as Финтех-домен
    participant AI as ИИ-домен
    participant A as Домен аналитики

    Note over M: Пациент регистрируется
    M->>A: PatientRegistered
    M->>C: PatientRegistered
    M->>F: PatientRegistered

    Note over M: Создается медицинская карта
    M->>A: MedicalCardCreated
    M->>AI: MedicalCardCreated