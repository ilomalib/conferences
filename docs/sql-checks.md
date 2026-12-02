# Проверка базы данных «Конференции.РФ»

## 1. Проверка справочников

```sql
SELECT id, name FROM statuses;
SELECT id, name FROM rooms;
SELECT id, name FROM payment_methods;
```
Результат: справочники заполнены корректно.

- Помещения: Аудитория, Коворкинг, Кинозал.
- Оплата: При очном посещении, Переводом по СБП.
- Статусы: Новая, Мероприятие назначено, Завершено.

## 2. Проверка администратора

```sql
SELECT u.login, r.name AS role
FROM users u
JOIN roles r ON r.id = u.role_id;
```

Результат: Conf2027 имеет роль admin.

### Проверка хеша пароля

```sql
SELECT id, login, password_hash FROM users;
```

Результат: пароль хранится в виде bcrypt-хеша.

## 3. Проверка внешнего ключа

```sql
INSERT INTO bookings
    (user_id, room_id, start_date, payment_method_id)
VALUES (9999, 1, '2027-03-01', 1);
```

Результат: ERROR 1452 (23000).

Внешний ключ fk_bookings_user не позволяет создать
заявку для несуществующего пользователя.

## 4. Проверка статуса по умолчанию

```sql
INSERT INTO bookings
    (user_id, room_id, start_date, payment_method_id)
VALUES (1, 1, '2027-03-01', 1);

SELECT b.id, s.name AS status
FROM bookings b
JOIN statuses s ON s.id = b.status_id;
```

Результат: заявка получила статус «Новая».

## 5. Проверка объединения таблиц

```sql
SELECT b.id, u.login, rm.name AS room,
       b.start_date, pm.name AS payment, s.name AS status
FROM bookings b
JOIN users u ON u.id = b.user_id
JOIN rooms rm ON rm.id = b.room_id
JOIN payment_methods pm ON pm.id = b.payment_method_id
JOIN statuses s ON s.id = b.status_id
ORDER BY b.created_at DESC;
```

Результат:

| id | login | room | start_date | payment | status |
|---|---|---|---|---|---|
| 2 | Conf2027 | Аудитория | 2027-03-01 | При очном посещении | Новая |

## 6. Проверка повторного создания администратора

```sql
SELECT COUNT(*) AS admin_count
FROM users
WHERE login = 'Conf2027';
```

Результат: admin_count = 1.

Повторный запуск скрипта не создаёт дубликатов.