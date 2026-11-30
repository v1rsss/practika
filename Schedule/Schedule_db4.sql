INSERT INTO educational_organization (name, address)
VALUES
('Колледж информационных технологий', 'ул. Центральная, 10');

INSERT INTO specialty (name, code, organization_id)
VALUES
('Информационные системы', 'ИС', 1),
('Программирование', 'ПР', 1);

INSERT INTO academic_year (name, start_date, end_date)
VALUES
('2026-2027', '2026-09-01', '2027-06-30');

INSERT INTO study_group
(name, course, specialty_id, academic_year_id)
VALUES
('ИС-21', 2, 1, 1),
('ПР-11', 1, 2, 1);

INSERT INTO student
(last_name, first_name, middle_name, birth_date, email, phone)
VALUES
('Иванов', 'Иван', 'Сергеевич', '2006-05-15',
 'ivanov@mail.ru', '+79001111111'),

('Петрова', 'Анна', 'Александровна', '2007-03-20',
 'petrova@mail.ru', '+79002222222'),

('Сидоров', 'Максим', 'Андреевич', '2005-11-10',
 'sidorov@mail.ru', '+79003333333');

INSERT INTO expulsion_reason (name, description)
VALUES
('По собственному желанию', 'Студент самостоятельно решил прекратить обучение'),
('Перевод', 'Переход в другое учебное заведение');

INSERT INTO student_group
(student_id, group_id, start_date, end_date,
 expulsion_reason_id, created_by)
VALUES
(1, 1, '2026-09-01', NULL, NULL, 'admin'),

(2, 1, '2026-09-01', NULL, NULL, 'admin'),

(3, 2, '2026-09-01', NULL, NULL, 'admin');

INSERT INTO teacher
(last_name, first_name, middle_name, position, email, phone)
VALUES
('Смирнов', 'Алексей', 'Игоревич',
 'Преподаватель', 'smirnov@mail.ru', '+79004444444'),

('Кузнецова', 'Елена', 'Владимировна',
 'Старший преподаватель', 'kuznetsova@mail.ru', '+79005555555');

INSERT INTO subject (name, hours, description)
VALUES
('Базы данных', 72, 'Изучение реляционных баз данных'),
('Программирование', 90, 'Основы программирования');

INSERT INTO teacher_subject
(teacher_id, subject_id, academic_year_id)
VALUES
(1, 1, 1),
(2, 2, 1);

INSERT INTO classroom (building, number, capacity, type)
VALUES
('Корпус №1', '101', 30, 'Компьютерный класс'),
('Корпус №2', '205', 25, 'Лекционная');

INSERT INTO term
(name, academic_year_id, start_date, end_date)
VALUES
('Первый семестр', 1, '2026-09-01', '2026-12-31'),
('Второй семестр', 1, '2027-02-01', '2027-06-30');

INSERT INTO time_slot
(term_id, day_of_week, start_time, end_time)
VALUES
(1, 1, '09:00', '10:30'),
(1, 1, '10:45', '12:15'),
(1, 2, '09:00', '10:30');

INSERT INTO lesson_type (name, description)
VALUES
('Лекция', 'Теоретическое занятие'),
('Практическое занятие', 'Практическая работа студентов'),
('Лабораторная работа', 'Выполнение лабораторных заданий');

INSERT INTO schedule
(group_id, teacher_id, subject_id, academic_year_id,
 classroom_id, slot_id, lesson_type_id)
VALUES
(1, 1, 1, 1, 1, 1, 1),

(1, 1, 1, 1, 1, 2, 2),

(2, 2, 2, 1, 2, 3, 1);