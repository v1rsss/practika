CREATE VIEW schedule_with_weekday AS
SELECT
    schedule.schedule_id AS "Номер занятия",
    study_group.name AS "Группа",

    teacher.last_name || ' ' ||
    teacher.first_name || ' ' ||
    COALESCE(teacher.middle_name, '') AS "Преподаватель",

    subject.name AS "Предмет",
    classroom.building AS "Здание",
    classroom.number AS "Аудитория",

    CASE time_slot.day_of_week
        WHEN 1 THEN 'Понедельник'
        WHEN 2 THEN 'Вторник'
        WHEN 3 THEN 'Среда'
        WHEN 4 THEN 'Четверг'
        WHEN 5 THEN 'Пятница'
        WHEN 6 THEN 'Суббота'
        WHEN 7 THEN 'Воскресенье'
    END AS "День недели",

    time_slot.start_time AS "Время начала",
    time_slot.end_time AS "Время окончания",
    lesson_type.name AS "Тип занятия"

FROM schedule

JOIN study_group
    ON schedule.group_id = study_group.group_id

JOIN teacher
    ON schedule.teacher_id = teacher.teacher_id

JOIN subject
    ON schedule.subject_id = subject.subject_id

JOIN classroom
    ON schedule.classroom_id = classroom.classroom_id

JOIN time_slot
    ON schedule.slot_id = time_slot.slot_id

JOIN lesson_type
    ON schedule.lesson_type_id = lesson_type.lesson_type_id;