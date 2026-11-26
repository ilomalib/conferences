# Проектирование базы данных «Конференции.РФ»

## 1. Основные сущности

- users — пользователи портала.
- bookings — заявки на бронирование.
- reviews — отзывы о мероприятиях.

## 2. Справочники

- roles — роли пользователей.
- rooms — помещения.
- payment_methods — способы оплаты.
- statuses — статусы заявок.


## 3. Поля таблиц

### users — пользователи

| Поле | Тип данных | Ограничения |
|---|---|---|
| id | INT UNSIGNED | PK, AUTO_INCREMENT |
| login | VARCHAR(50) | UNIQUE, NOT NULL |
| password_hash | VARCHAR(255) | NOT NULL |
| full_name | VARCHAR(150) | NOT NULL |
| phone | VARCHAR(20) | NOT NULL |
| email | VARCHAR(100) | NOT NULL |
| role_id | TINYINT UNSIGNED | FK -> roles.id, NOT NULL |



### roles — роли пользователей

| Поле | Тип данных | Ограничения |
|---|---|---|
| id | TINYINT UNSIGNED | PK, AUTO_INCREMENT |
| name | VARCHAR(20) | UNIQUE, NOT NULL |

### rooms — помещения

| Поле | Тип данных | Ограничения |
|---|---|---|
| id | INT UNSIGNED | PK, AUTO_INCREMENT |
| name | VARCHAR(100) | UNIQUE, NOT NULL |

### payment_methods — способы оплаты

| Поле | Тип данных | Ограничения |
|---|---|---|
| id | TINYINT UNSIGNED | PK, AUTO_INCREMENT |
| name | VARCHAR(100) | UNIQUE, NOT NULL |

### statuses — статусы заявок

| Поле | Тип данных | Ограничения |
|---|---|---|
| id | TINYINT UNSIGNED | PK, AUTO_INCREMENT |
| name | VARCHAR(50) | UNIQUE, NOT NULL |


### bookings — заявки на бронирование

| Поле | Тип данных | Ограничения |
|---|---|---|
| id | INT UNSIGNED | PK, AUTO_INCREMENT |
| user_id | INT UNSIGNED | FK -> users.id, NOT NULL |
| room_id | INT UNSIGNED | FK -> rooms.id, NOT NULL |
| payment_method_id | TINYINT UNSIGNED | FK -> payment_methods.id, NOT NULL |
| status_id | TINYINT UNSIGNED | FK -> statuses.id, NOT NULL, DEFAULT 1 |
| start_date | DATE | NOT NULL |
| created_at | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP |


### reviews — отзывы

| Поле | Тип данных | Ограничения |
|---|---|---|
| id | INT UNSIGNED | PK, AUTO_INCREMENT |
| booking_id | INT UNSIGNED | FK -> bookings.id, UNIQUE, NOT NULL |
| text | TEXT | NOT NULL |
| created_at | DATETIME | NOT NULL, DEFAULT CURRENT_TIMESTAMP |






## 4. Связи между таблицами

- roles -> users (1:N): users.role_id -> roles.id.
- users -> bookings (1:N): bookings.user_id -> users.id.
- rooms -> bookings (1:N): bookings.room_id -> rooms.id.
- payment_methods -> bookings (1:N): bookings.payment_method_id -> payment_methods.id.
- statuses -> bookings (1:N): bookings.status_id -> statuses.id.
- bookings -> reviews (1:0..1): reviews.booking_id -> bookings.id.

## 5. Нормализация

- Каждое поле содержит одно значение.
- ФИО пользователя хранится только в users.
- Название помещения хранится только в rooms.
- Название статуса хранится только в statuses.
- Таблица bookings ссылается на связанные таблицы через внешние ключи.
- Ограничение UNIQUE для reviews.booking_id запрещает повторные отзывы.




## 6. Схема связей

```text
roles (1) -------- (N) users
                         |
                        (1)
                         |
                        (N)
rooms (1) -------- (N) bookings
                         |
payment_methods (1) ---- (N)
                         |
statuses (1) ----------- (N)
                         |
                        (1)
                         |
                      (0..1)
                       reviews
```





## 7. Дополнительное задание «Салон красоты»

### Шаг 1. Сущности

Клиент, мастер, услуга, запись, статус, роль.

### Шаг 2. Таблицы

Основные таблицы:
- users — клиенты.
- masters — мастера.
- appointments — записи клиентов.

Справочники:
- roles — роли пользователей.
- services — услуги салона.
- statuses — статусы записей.

### Шаг 3. Поля таблиц

- users: id, login, password_hash, full_name, phone, role_id.
- masters: id, full_name.
- appointments: id, user_id, master_id, service_id,
  status_id, appointment_at.
- roles: id, name.
- services: id, name, price, duration.
- statuses: id, name.

### Шаг 4. Справочники

- roles: клиент, администратор.
- services: стрижка, окрашивание, маникюр.
- statuses: новая, подтверждена, завершена.

### Шаг 5. Связи

- roles -> users (1:N): users.role_id.
- users -> appointments (1:N): appointments.user_id.
- masters -> appointments (1:N): appointments.master_id.
- services -> appointments (1:N): appointments.service_id.
- statuses -> appointments (1:N): appointments.status_id.