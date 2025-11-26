# Домены и их bounded contexts

## Медицинский домен (основной домен)

### Контекст "Управление расписанием"

Агрегат "запись на прием":

- appointmentId - идентификатор записи
- patientId - идентификатор пациента
- doctorId - идентификатор врача
- timeSlot - временной слот
- status - статус записи

Агрегат "Врач":

- doctorId - идентификатор врача
- specialisationId - идентификатор специализации врача
- description - описание врача
- education - образование врача
- experience - опыт врача

События:

- appointmentCreated
- appointmentStarted
- appointmentEnded
- appointmentCancelled

PatientConsentUpdated

### Контекст "Хранение медицинской истории"

Агрегат "пациент":

- patientId - идентификатор пациента
- age - возраст
- sex - пол

Агрегат "Результаты анализов":

- patientId - идентификатор пациента
- analysisTypeId - идентификатор типа анализа
- resultFile - результат анализов (файл)

События:

- clientCreated
- analysisResultCreated
- analysisResultUpdated

## Домен "Финтех"

Агрегат "счет":

- paymentOrderId - идентификатор счета на оплату
- patientId - идентификатор пациента
- serviceID - идентификатор услуги
- amount - кол-во к оплате
- state - состояние счета на оплату

Агрегат "Платеж":

- paymentOrderId - идентификатор счета на оплату
- amount - кол-во оплачено
- paymentType - тип оплаты

События:

- paymentOrderCreated
- paymentExecuted
- paymentOrderPaidInFull
