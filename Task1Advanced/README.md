# Terraform VM Module

## Описание

Модуль `vm_module` создаёт виртуальную машину и подключаемый диск в выбранной подсети.  
Подходит для разных окружений (dev, stage, prod) через передачу параметров через `.tfvars`.

## Параметры

| Параметр  | Тип    | Описание          |
| --------- | ------ | ----------------- |
| cpu       | number | Кол-во ядер       |
| memory    | number | Память в GB       |
| disk_size | number | Размер диска в GB |
| subnet_id | string | ID подсети        |
| ssh_key   | string | SSH ключ          |

---

## Выходы

| Выход   | Описание           |
| ------- | ------------------ |
| vm_id   | ID ВМ              |
| vm_name | Имя ВМ             |
| vm_ip   | Публичный IP-адрес |
| disk_id | ID диска           |

## Запуск

```bash
cd envs/${окружение}
terraform init
terraform apply -var-file=".tfvars"
```
