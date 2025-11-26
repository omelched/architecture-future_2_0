# Технологический радар

## Архитектурные практики

| Название                                     | Статус | Обоснование                                          |
| -------------------------------------------- | ------ | ---------------------------------------------------- |
| Event-Driven Architecture (EDA)              | ADOPT  | Основа интеграции доменов, поддержка near-real-time. |
| Domain-Driven Design (DDD, Bounded Contexts) | ADOPT  | Новая бизнес-архитектура на основе доменов.          |
| Lakehouse Architecture                       | ADOPT  | Nessie + Dremio, единый слой данных.                 |
| CDC (Change Data Capture)                    | ADOPT  | Основной источник событий в Kafka.                   |
| Zero Trust                                   | ASSESS | Требование финтех и медицины, внедрение поэтапно.    |
| CQRS + Event Sourcing                        | ASSESS | Возможны в отдельных доменах (финтех).               |
| API Gateway Pattern                          | ADOPT  | Внутренние и внешние API, OAuth2.0, RBAC.            |
| Streaming ETL                                | TRIAL  | Flink/Spark замещают batch-трансформации.            |
| Self-service BI                              | ADOPT  | Основная цель проекта – витрина данных.              |

## Платформы

| Название      | Статус | Обоснование                               |
| ------------- | ------ | ----------------------------------------- |
| Kafka         | ADOPT  | Основа EDA.                               |
| Kubernetes    | ADOPT  | Оркестрация сервисов.                     |
| Nessie        | TRIAL  | Версионируемое хранилище Data Lakehouse.  |
| Dremio        | TRIAL  | Основной query engine и UI над lakehouse. |
| Airflow       | ADOPT  | ETL/ELT оркестрация.                      |
| PostgreSQL    | ADOPT  | Базы доменных сервисов.                   |
| S3-aaSF       | ADOPT  | Объектное хранилище Data Lake.            |
| OpenTelemetry | TRIAL  | Трассировка микросервисов.                |
| Keycloak      | ADOPT  | OAuth2.0, OpenID Connect.                 |
| AD FS         | HOLD   | Только поддержка, отказ после миграции.   |

## Инструменты

| Название                    | Статус | Обоснование                 |
| --------------------------- | ------ | --------------------------- |
| DataLens                    | ASSESS | Аналитика поверх Lakehouse. |
| Terraform                   | ADOPT  | IaC, GitOps.                |
| Jenkins                     | TRIAL  | CD доменных сервисов.       |
| Grafana / Loki / Prometheus | ADOPT  | Observability.              |
| SQL Server DWH              | HOLD   | Read-only после миграции.   |

## Языки и фреймворки

| Название         | Статус | Обоснование                                |
| ---------------- | ------ | ------------------------------------------ |
| Python (FastAPI) | ADOPT  | Быстрое создание сервисов.                 |
| Go               | ADOPT  | Продуктивность в финтех-домене.            |
| Vue.js / React   | ADOPT  | UI порталов.                               |
| Spark            | TRIAL  | Stream processing.                         |
| Camel            | HOLD   | Поддержка только как "мост совместимости". |
