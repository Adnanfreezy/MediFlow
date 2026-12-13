-- Run once against an empty MySQL 8.0.16+ schema.
SET NAMES utf8mb4;
SET time_zone = '+00:00';
CREATE TABLE users (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
 username VARCHAR(80) NOT NULL UNIQUE, email VARCHAR(190) NOT NULL UNIQUE,
 full_name VARCHAR(150) NOT NULL, password_hash VARCHAR(255) NOT NULL,
 role ENUM('patient','receptionist','doctor','department_staff','admin') NOT NULL,
 is_active BOOLEAN NOT NULL DEFAULT TRUE,
 created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
 updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE patients (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, user_id BIGINT UNSIGNED UNIQUE,
 patient_reference VARCHAR(64) NOT NULL UNIQUE, full_name VARCHAR(150) NOT NULL,
 date_of_birth DATE NOT NULL, gender VARCHAR(30), phone VARCHAR(25),
 registered_by BIGINT UNSIGNED NOT NULL, request_key VARCHAR(64) NOT NULL,
 created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
 updated_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
 UNIQUE (registered_by,request_key), INDEX(full_name),
 FOREIGN KEY (user_id) REFERENCES users(id), FOREIGN KEY (registered_by) REFERENCES users(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE departments (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, department_code VARCHAR(12) NOT NULL UNIQUE,
 department_name VARCHAR(80) NOT NULL, description VARCHAR(200), is_open BOOLEAN NOT NULL DEFAULT TRUE,
 average_service_minutes SMALLINT UNSIGNED NOT NULL CHECK (average_service_minutes>0),
 busy_threshold SMALLINT UNSIGNED NOT NULL CHECK (busy_threshold>0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE staff_assignments (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, user_id BIGINT UNSIGNED NOT NULL,
 department_id BIGINT UNSIGNED NOT NULL, assigned_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
 UNIQUE(user_id,department_id), FOREIGN KEY(user_id) REFERENCES users(id),
 FOREIGN KEY(department_id) REFERENCES departments(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE visits (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, patient_id BIGINT UNSIGNED NOT NULL,
 registered_by BIGINT UNSIGNED NOT NULL, request_key VARCHAR(64) NOT NULL,
 visit_reference VARCHAR(64) NOT NULL UNIQUE, status ENUM('active','completed','cancelled') NOT NULL,
 created_at DATETIME(6) NOT NULL, completed_at DATETIME(6),
 UNIQUE(registered_by,request_key), INDEX(patient_id,created_at), INDEX(status,created_at),
 FOREIGN KEY(patient_id) REFERENCES patients(id), FOREIGN KEY(registered_by) REFERENCES users(id),
 CHECK ((status='completed')=(completed_at IS NOT NULL)), CHECK (completed_at>=created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE referrals (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, visit_id BIGINT UNSIGNED NOT NULL,
 from_department_id BIGINT UNSIGNED NOT NULL, to_department_id BIGINT UNSIGNED NOT NULL,
 referred_by BIGINT UNSIGNED NOT NULL, assigned_staff_id BIGINT UNSIGNED,
 request_key VARCHAR(64) NOT NULL, service_request VARCHAR(200) NOT NULL,
 return_to_opd BOOLEAN NOT NULL DEFAULT FALSE,
 status ENUM('pending','accepted','in_progress','completed','cancelled') NOT NULL,
 created_at DATETIME(6) NOT NULL, accepted_at DATETIME(6), completed_at DATETIME(6),
 active_destination BIGINT UNSIGNED GENERATED ALWAYS AS
 (CASE WHEN status IN ('pending','accepted','in_progress') THEN to_department_id END) STORED,
 UNIQUE(visit_id,active_destination), UNIQUE(referred_by,request_key), UNIQUE(id,visit_id),
 INDEX(to_department_id,status), FOREIGN KEY(visit_id) REFERENCES visits(id),
 FOREIGN KEY(from_department_id) REFERENCES departments(id), FOREIGN KEY(to_department_id) REFERENCES departments(id),
 FOREIGN KEY(referred_by) REFERENCES users(id), FOREIGN KEY(assigned_staff_id) REFERENCES users(id),
 CHECK(from_department_id<>to_department_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE queue_entries (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, visit_id BIGINT UNSIGNED NOT NULL,
 department_id BIGINT UNSIGNED NOT NULL, referral_id BIGINT UNSIGNED, handled_by BIGINT UNSIGNED,
 queue_date DATE NOT NULL, token_number INT UNSIGNED NOT NULL CHECK(token_number>0),
 stage_kind ENUM('initial','service','return') NOT NULL,
 status ENUM('waiting','called','in_service','completed','skipped','cancelled') NOT NULL,
 created_at DATETIME(6) NOT NULL, called_at DATETIME(6), started_at DATETIME(6), completed_at DATETIME(6),
 active_visit_id BIGINT UNSIGNED GENERATED ALWAYS AS
 (CASE WHEN status IN ('waiting','called','in_service') THEN visit_id END) STORED,
 UNIQUE(active_visit_id), UNIQUE(department_id,queue_date,token_number),
 INDEX(department_id,status,queue_date,token_number),
 FOREIGN KEY(visit_id) REFERENCES visits(id), FOREIGN KEY(department_id) REFERENCES departments(id),
 FOREIGN KEY(referral_id,visit_id) REFERENCES referrals(id,visit_id), FOREIGN KEY(handled_by) REFERENCES users(id),
 CHECK((stage_kind='initial')=(referral_id IS NULL)),
 CHECK(called_at>=created_at), CHECK(started_at>=called_at), CHECK(completed_at>=started_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE visit_events (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, visit_id BIGINT UNSIGNED NOT NULL,
 department_id BIGINT UNSIGNED, actor_user_id BIGINT UNSIGNED NOT NULL,
 event_type VARCHAR(48) NOT NULL, event_description VARCHAR(200) NOT NULL, created_at DATETIME(6) NOT NULL,
 INDEX(visit_id,created_at,id), FOREIGN KEY(visit_id) REFERENCES visits(id),
 FOREIGN KEY(department_id) REFERENCES departments(id), FOREIGN KEY(actor_user_id) REFERENCES users(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
CREATE TABLE feedback (
 id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, visit_id BIGINT UNSIGNED NOT NULL UNIQUE,
 rating TINYINT UNSIGNED NOT NULL CHECK(rating BETWEEN 1 AND 5), comment VARCHAR(500),
 created_at DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6), FOREIGN KEY(visit_id) REFERENCES visits(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
