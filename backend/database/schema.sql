-- Schema do Dashboard de Saúde (TCC)
-- Banco: MariaDB
-- Execução: mysql -u senai -p -P 3307 < database/schema.sql
-- (ou rode `npm run db:migrate`, que executa este arquivo automaticamente)

CREATE DATABASE IF NOT EXISTS dashboard_saude
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE dashboard_saude;

-- ---------------------------------------------------------------------
-- Usuários
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  email VARCHAR(180) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  avatar_initials VARCHAR(4) DEFAULT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Atividade (Movimento / Exercício / Em Pé)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS activity_entries (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  entry_date DATE NOT NULL,
  movement_cal DECIMAL(6,1) NOT NULL DEFAULT 0,
  movement_goal DECIMAL(6,1) NOT NULL DEFAULT 500,
  exercise_min INT NOT NULL DEFAULT 0,
  exercise_goal INT NOT NULL DEFAULT 30,
  stand_hours DECIMAL(4,1) NOT NULL DEFAULT 0,
  stand_goal DECIMAL(4,1) NOT NULL DEFAULT 12,
  recorded_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  UNIQUE KEY uq_activity_user_date (user_id, entry_date)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Acompanhamento de Ciclo
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS cycle_entries (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  entry_date DATE NOT NULL,
  cycle_day INT DEFAULT NULL,
  phase VARCHAR(60) DEFAULT NULL,
  symptoms VARCHAR(255) DEFAULT NULL,
  recorded_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  UNIQUE KEY uq_cycle_user_date (user_id, entry_date)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Níveis de exposição sonora (fones de ouvido)
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS audio_entries (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  entry_date DATE NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'OK',
  exposure_label VARCHAR(60) DEFAULT 'Exposição de 7 Dias',
  levels_json JSON NOT NULL,
  recorded_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  UNIQUE KEY uq_audio_user_date (user_id, entry_date)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Frequência cardíaca em repouso
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS heart_rate_entries (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  entry_date DATE NOT NULL,
  value_bpm INT NOT NULL,
  series_json JSON DEFAULT NULL,
  recorded_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  UNIQUE KEY uq_heart_user_date (user_id, entry_date)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Sono
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS sleep_entries (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  entry_date DATE NOT NULL,
  hours INT NOT NULL DEFAULT 0,
  minutes INT NOT NULL DEFAULT 0,
  stages_json JSON DEFAULT NULL,
  recorded_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  UNIQUE KEY uq_sleep_user_date (user_id, entry_date)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Estado emocional
-- ---------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS emotional_entries (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  entry_date DATE NOT NULL,
  headline VARCHAR(120) NOT NULL,
  tags_json JSON DEFAULT NULL,
  recorded_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  UNIQUE KEY uq_emotional_user_date (user_id, entry_date)
) ENGINE=InnoDB;
