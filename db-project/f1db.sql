CREATE TYPE finish_status_type AS ENUM ('Finished', 'DNF', 'DNS', 'DSQ'); -- статусы через енам: финишировал, сход, не стартовал, дисквалификация

CREATE TABLE countries (  
  country_id INT PRIMARY KEY,
  country_name VARCHAR(50) 
);

CREATE TABLE teams (
  team_id INT PRIMARY KEY,
  team_name VARCHAR(50),
  country_id INT,
  FOREIGN KEY (country_id) REFERENCES countries(country_id)
);

CREATE TABLE drivers (
  driver_id INT PRIMARY KEY,
  full_name VARCHAR(50),
  driver_number INT,
  team_id INT,
  FOREIGN KEY (team_id) REFERENCES teams(team_id)
);

CREATE TABLE circuits (
  circuit_id INT PRIMARY KEY,
  circuit_name VARCHAR(100),
  country_id INT,
  FOREIGN KEY (country_id) REFERENCES countries(country_id)
);

CREATE TABLE races (
  race_id INT PRIMARY KEY,
  race_name VARCHAR(50),
  race_date DATE,
  round_number INT,
  circuit_id INT,
  FOREIGN KEY (circuit_id) REFERENCES circuits(circuit_id)
);

CREATE TABLE results (
  result_id INT PRIMARY KEY,
  race_id INT,
  driver_id INT,
  finish_position INT,
  race_points INT,
  finish_status finish_status_type,
  FOREIGN KEY (race_id) REFERENCES races(race_id),
  FOREIGN KEY (driver_id) REFERENCES drivers(driver_id)
);

CREATE TABLE standings (
  standing_id INT PRIMARY KEY,
  driver_id INT,
  total_points INT,
  race_wins INT,
  championship_position INT,
  FOREIGN KEY (driver_id) REFERENCES drivers(driver_id)
);
INSERT INTO countries (country_id, country_name)
VALUES
(1, 'United Kingdom'),
(2, 'Germany'),
(3, 'Austria'),
(4, 'Italy'),
(5, 'United States'),
(6, 'France'),
(7, 'Australia'),
(8, 'China'),
(9, 'Japan'),
(10, 'Canada'),
(11, 'Monaco');

INSERT INTO teams (team_id, team_name, country_id)
VALUES
(1, 'McLaren', 1),
(2, 'Mercedes', 2),
(3, 'Red Bull Racing', 3),
(4, 'Ferrari', 4),
(5, 'Williams', 1),
(6, 'Racing Bulls', 4),
(7, 'Aston Martin', 1),
(8, 'Haas', 5),
(9, 'Audi', 2),
(10, 'Alpine', 6),
(11, 'Cadillac', 5);

INSERT INTO drivers
(driver_id, full_name, driver_number, team_id)
VALUES
(1, 'Lando Norris', 1, 1),
(2, 'Oscar Piastri', 81, 1),
(3, 'George Russell', 63, 2),
(4, 'Kimi Antonelli', 12, 2),
(5, 'Max Verstappen', 3, 3),
(6, 'Isack Hadjar', 6, 3),
(7, 'Charles Leclerc', 16, 4),
(8, 'Lewis Hamilton', 44, 4),
(9, 'Alexander Albon', 23, 5),
(10, 'Carlos Sainz', 55, 5),
(11, 'Liam Lawson', 30, 6),
(12, 'Arvid Lindblad', 41, 6),
(13, 'Fernando Alonso', 14, 7),
(14, 'Lance Stroll', 18, 7),
(15, 'Esteban Ocon', 31, 8),
(16, 'Oliver Bearman', 87, 8),
(17, 'Nico Hulkenberg', 27, 9),
(18, 'Gabriel Bortoleto', 5, 9),
(19, 'Pierre Gasly', 10, 10),
(20, 'Franco Colapinto', 43, 10),
(21, 'Sergio Perez', 11, 11),
(22, 'Valtteri Bottas', 77, 11);

INSERT INTO circuits
(circuit_id, circuit_name, country_id)
VALUES
(1, 'Albert Park Grand Prix Circuit', 7),
(2, 'Shanghai International Circuit', 8),
(3, 'Suzuka International Racing Course', 9),
(4, 'Miami International Autodrome', 5),
(5, 'Circuit Gilles-Villeneuve', 10),
(6, 'Circuit de Monaco', 11);

INSERT INTO races
(race_id, race_name, race_date, round_number, circuit_id)
VALUES
(1, 'Australian Grand Prix', '2026-03-08', 1, 1),
(2, 'Chinese Grand Prix', '2026-03-15', 2, 2),
(3, 'Japanese Grand Prix', '2026-03-29', 3, 3),
(4, 'Miami Grand Prix', '2026-05-03', 4, 4),
(5, 'Canadian Grand Prix', '2026-05-24', 5, 5),
(6, 'Monaco Grand Prix', '2026-06-07', 6, 6);

INSERT INTO results
(result_id, race_id, driver_id, finish_position, race_points, finish_status)
VALUES
(1, 1, 3, 1, 25, 'Finished'),
(2, 1, 4, 2, 18, 'Finished'),
(3, 1, 7, 3, 15, 'Finished'),
(4, 1, 8, 4, 12, 'Finished'),
(5, 1, 1, 5, 10, 'Finished'),
(6, 1, 5, 6, 8, 'Finished'),
(7, 1, 16, 7, 6, 'Finished'),
(8, 1, 12, 8, 4, 'Finished'),
(9, 1, 18, 9, 2, 'Finished'),
(10, 1, 19, 10, 1, 'Finished'),
(11, 1, 15, 11, 0, 'Finished'),
(12, 1, 9, 12, 0, 'Finished'),
(13, 1, 11, 13, 0, 'Finished'),
(14, 1, 20, 14, 0, 'Finished'),
(15, 1, 10, 15, 0, 'Finished'),
(16, 1, 21, 16, 0, 'Finished'),
(17, 1, 14, NULL, 0, 'DNF'),
(18, 1, 13, NULL, 0, 'DNF'),
(19, 1, 22, NULL, 0, 'DNF'),
(20, 1, 6, NULL, 0, 'DNF'),
(21, 1, 2, NULL, 0, 'DNS'),
(22, 1, 17, NULL, 0, 'DNS'),
(23, 2, 4, 1, 25, 'Finished'),
(24, 2, 3, 2, 18, 'Finished'),
(25, 2, 8, 3, 15, 'Finished'),
(26, 2, 7, 4, 12, 'Finished'),
(27, 2, 16, 5, 10, 'Finished'),
(28, 2, 19, 6, 8, 'Finished'),
(29, 2, 11, 7, 6, 'Finished'),
(30, 2, 6, 8, 4, 'Finished'),
(31, 2, 10, 9, 2, 'Finished'),
(32, 2, 20, 10, 1, 'Finished'),
(33, 2, 17, 11, 0, 'Finished'),
(34, 2, 12, 12, 0, 'Finished'),
(35, 2, 22, 13, 0, 'Finished'),
(36, 2, 15, 14, 0, 'Finished'),
(37, 2, 21, 15, 0, 'Finished'),
(38, 2, 5, NULL, 0, 'DNF'),
(39, 2, 13, NULL, 0, 'DNF'),
(40, 2, 14, NULL, 0, 'DNF'),
(41, 2, 2, NULL, 0, 'DNS'),
(42, 2, 1, NULL, 0, 'DNS'),
(43, 2, 18, NULL, 0, 'DNS'),
(44, 2, 9, NULL, 0, 'DNS'),
(45, 3, 4, 1, 25, 'Finished'),
(46, 3, 2, 2, 18, 'Finished'),
(47, 3, 7, 3, 15, 'Finished'),
(48, 3, 3, 4, 12, 'Finished'),
(49, 3, 1, 5, 10, 'Finished'),
(50, 3, 8, 6, 8, 'Finished'),
(51, 3, 19, 7, 6, 'Finished'),
(52, 3, 5, 8, 4, 'Finished'),
(53, 3, 11, 9, 2, 'Finished'),
(54, 3, 15, 10, 1, 'Finished'),
(55, 3, 17, 11, 0, 'Finished'),
(56, 3, 6, 12, 0, 'Finished'),
(57, 3, 18, 13, 0, 'Finished'),
(58, 3, 12, 14, 0, 'Finished'),
(59, 3, 10, 15, 0, 'Finished'),
(60, 3, 20, 16, 0, 'Finished'),
(61, 3, 21, 17, 0, 'Finished'),
(62, 3, 13, 18, 0, 'Finished'),
(63, 3, 22, 19, 0, 'Finished'),
(64, 3, 9, 20, 0, 'Finished'),
(65, 3, 14, NULL, 0, 'DNF'),
(66, 3, 16, NULL, 0, 'DNF'),
(67, 4, 4, 1, 25, 'Finished'),
(68, 4, 1, 2, 18, 'Finished'),
(69, 4, 2, 3, 15, 'Finished'),
(70, 4, 3, 4, 12, 'Finished'),
(71, 4, 5, 5, 10, 'Finished'),
(72, 4, 8, 6, 8, 'Finished'),
(73, 4, 20, 7, 6, 'Finished'),
(74, 4, 7, 8, 4, 'Finished'),
(75, 4, 10, 9, 2, 'Finished'),
(76, 4, 9, 10, 1, 'Finished'),
(77, 4, 16, 11, 0, 'Finished'),
(78, 4, 18, 12, 0, 'Finished'),
(79, 4, 15, 13, 0, 'Finished'),
(80, 4, 12, 14, 0, 'Finished'),
(81, 4, 13, 15, 0, 'Finished'),
(82, 4, 21, 16, 0, 'Finished'),
(83, 4, 14, 17, 0, 'Finished'),
(84, 4, 22, 18, 0, 'Finished'),
(85, 4, 17, NULL, 0, 'DNF'),
(86, 4, 11, NULL, 0, 'DNF'),
(87, 4, 19, NULL, 0, 'DNF'),
(88, 4, 6, NULL, 0, 'DNF'),
(89, 5, 4, 1, 25, 'Finished'),
(90, 5, 8, 2, 18, 'Finished'),
(91, 5, 5, 3, 15, 'Finished'),
(92, 5, 7, 4, 12, 'Finished'),
(93, 5, 6, 5, 10, 'Finished'),
(94, 5, 20, 6, 8, 'Finished'),
(95, 5, 11, 7, 6, 'Finished'),
(96, 5, 19, 8, 4, 'Finished'),
(97, 5, 10, 9, 2, 'Finished'),
(98, 5, 16, 10, 1, 'Finished'),
(99, 5, 2, 11, 0, 'Finished'),
(100, 5, 17, 12, 0, 'Finished'),
(101, 5, 18, 13, 0, 'Finished'),
(102, 5, 15, 14, 0, 'Finished'),
(103, 5, 14, 15, 0, 'Finished'),
(104, 5, 22, 16, 0, 'Finished'),
(105, 5, 21, NULL, 0, 'DNF'),
(106, 5, 1, NULL, 0, 'DNF'),
(107, 5, 3, NULL, 0, 'DNF'),
(108, 5, 13, NULL, 0, 'DNF'),
(109, 5, 9, NULL, 0, 'DNF'),
(110, 5, 12, NULL, 0, 'DNS'),
(111, 6, 4, 1, 25, 'Finished'),
(112, 6, 8, 2, 18, 'Finished'),
(113, 6, 6, 3, 15, 'Finished'),
(114, 6, 2, 4, 12, 'Finished'),
(115, 6, 11, 5, 10, 'Finished'),
(116, 6, 12, 6, 8, 'Finished'),
(117, 6, 19, 7, 6, 'Finished'),
(118, 6, 9, 8, 4, 'Finished'),
(119, 6, 15, 9, 2, 'Finished'),
(120, 6, 13, 10, 1, 'Finished'),
(121, 6, 18, 11, 0, 'Finished'),
(122, 6, 3, 12, 0, 'Finished'),
(123, 6, 17, 13, 0, 'Finished'),
(124, 6, 20, 14, 0, 'Finished'),
(125, 6, 21, 15, 0, 'Finished'),
(126, 6, 10, 16, 0, 'Finished'),
(127, 6, 7, NULL, 0, 'DNF'),
(128, 6, 14, NULL, 0, 'DNF'),
(129, 6, 1, NULL, 0, 'DNF'),
(130, 6, 16, NULL, 0, 'DNF'),
(131, 6, 22, NULL, 0, 'DNF'),
(132, 6, 5, NULL, 0, 'DNF');

INSERT INTO standings
(standing_id, driver_id, total_points, race_wins, championship_position)
VALUES
(1, 4, 143, 5, 1),
(2, 8, 79, 0, 2),
(3, 3, 67, 1, 3),
(4, 7, 58, 0, 4),
(5, 2, 45, 0, 5),
(6, 1, 38, 0, 6),
(7, 5, 37, 0, 7),
(8, 6, 29, 0, 8),
(9, 19, 25, 0, 9),
(10, 11, 24, 0, 10),
(11, 16, 17, 0, 11),
(12, 20, 15, 0, 12),
(13, 12, 12, 0, 13),
(14, 10, 6, 0, 14),
(15, 9, 5, 0, 15),
(16, 15, 3, 0, 16),
(17, 18, 2, 0, 17),
(18, 13, 1, 0, 18),
(19, 21, 0, 0, 19),
(20, 14, 0, 0, 20),
(21, 17, 0, 0, 21),
(22, 22, 0, 0, 22);

-- Найти пилота, который выиграл больше всего гонок
SELECT d.full_name, s.race_wins 
FROM standings s
JOIN drivers d ON s.driver_id = d.driver_id
WHERE s.race_wins = (
  SELECT MAX(race_wins)
  FROM standings
);
-- Посчитать количество команд у каждой страны
SELECT c.country_name, COUNT(t.team_id) AS team_count 
FROM countries c
JOIN teams t ON c.country_id = t.country_id
GROUP BY c.country_id, c.country_name
ORDER BY team_count DESC;
-- Найти среднюю позицию в гонках у каждого из пилотов
SELECT d.full_name, AVG(r.finish_position) AS average_position
FROM drivers d
JOIN results r ON d.driver_id = r.driver_id
GROUP BY d.driver_id, d.full_name
ORDER BY average_position ASC;
-- Найти самую результативную команду
SELECT t.team_name, SUM(r.race_points) AS total_points
FROM teams t
JOIN drivers d ON t.team_id = d.team_id
JOIN results r ON d.driver_id = r.driver_id
GROUP BY t.team_id, t.team_name
ORDER BY total_points DESC
LIMIT 1;
-- Успешные и неуспешные заезды у каждого пилота
SELECT d.full_name, COUNT(DISTINCT r1.result_id) AS successful_races, COUNT(DISTINCT r2.result_id) AS unsuccessful_races
FROM drivers d
LEFT JOIN results r1 ON d.driver_id = r1.driver_id AND r1.finish_status = 'Finished'
LEFT JOIN results r2 ON d.driver_id = r2.driver_id AND r2.finish_status IN ('DNF', 'DNS', 'DSQ')
GROUP BY d.driver_id, d.full_name
ORDER BY d.full_name;
