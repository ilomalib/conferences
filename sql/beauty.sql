CREATE DATABASE IF NOT EXISTS beauty
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE beauty;

CREATE TABLE roles (
    id TINYINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE statuses (
    id TINYINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE services (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    duration INT UNSIGNED NOT NULL
);



CREATE TABLE users (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    login VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(150) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL,
    role_id TINYINT UNSIGNED NOT NULL DEFAULT 1,

    CONSTRAINT fk_beauty_users_role
        FOREIGN KEY (role_id) REFERENCES roles(id)
);

CREATE TABLE masters (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    specialization VARCHAR(100) NOT NULL
);

CREATE TABLE appointments (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id INT UNSIGNED NOT NULL,
    master_id INT UNSIGNED NOT NULL,
    service_id INT UNSIGNED NOT NULL,
    appointment_date DATETIME NOT NULL,
    status_id TINYINT UNSIGNED NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_appointments_user
        FOREIGN KEY (user_id) REFERENCES users(id),

    CONSTRAINT fk_appointments_master
        FOREIGN KEY (master_id) REFERENCES masters(id),

    CONSTRAINT fk_appointments_service
        FOREIGN KEY (service_id) REFERENCES services(id),

    CONSTRAINT fk_appointments_status
        FOREIGN KEY (status_id) REFERENCES statuses(id)
);


INSERT INTO roles (name) VALUES
    ('Клиент'),
    ('Администратор');

INSERT INTO statuses (name) VALUES
    ('Новая'),
    ('Подтверждена'),
    ('Завершена');

INSERT INTO services (name, price, duration) VALUES
    ('Стрижка', 1500.00, 60),
    ('Окрашивание', 3500.00, 120),
    ('Маникюр', 2000.00, 90);