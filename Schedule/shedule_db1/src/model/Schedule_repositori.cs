using Npgsql;
using NpgsqlTypes;
using System;
using System.Data;

namespace schedule_db1
{
    public class Schedule_repository
    {
        private readonly string connectionString =
            "Host=localhost;Port=5433;Database=Schedule_db;Username=postgres;Password=Parol2006";

        public DataTable GetSchedule(
            string groupName,
            string teacherName,
            string subjectName,
            int? dayOfWeek)
        {
            DataTable scheduleTable = new DataTable();

            string query = @"
                SELECT
                    study_group.name AS ""Группа"",

                    teacher.last_name || ' ' ||
                    teacher.first_name || ' ' ||
                    COALESCE(teacher.middle_name, '')
                    AS ""Преподаватель"",

                    subject.name AS ""Предмет"",

                    classroom.building AS ""Здание"",

                    classroom.number AS ""Аудитория"",

                    CASE time_slot.day_of_week
                        WHEN 1 THEN 'Понедельник'
                        WHEN 2 THEN 'Вторник'
                        WHEN 3 THEN 'Среда'
                        WHEN 4 THEN 'Четверг'
                        WHEN 5 THEN 'Пятница'
                        WHEN 6 THEN 'Суббота'
                        WHEN 7 THEN 'Воскресенье'
                    END AS ""День недели"",

                    time_slot.start_time AS ""Начало"",

                    time_slot.end_time AS ""Окончание"",

                    lesson_type.name AS ""Тип занятия""

                FROM schedule AS schedule_record

                JOIN study_group AS study_group
                    ON schedule_record.group_id =
                       study_group.group_id

                JOIN teacher AS teacher
                    ON schedule_record.teacher_id =
                       teacher.teacher_id

                JOIN subject AS subject
                    ON schedule_record.subject_id =
                       subject.subject_id

                JOIN classroom AS classroom
                    ON schedule_record.classroom_id =
                       classroom.classroom_id

                JOIN time_slot AS time_slot
                    ON schedule_record.slot_id =
                       time_slot.slot_id

                JOIN lesson_type AS lesson_type
                    ON schedule_record.lesson_type_id =
                       lesson_type.lesson_type_id

                WHERE
                    (@group_name IS NULL OR
                     study_group.name ILIKE
                     '%' || @group_name || '%')

                    AND
                    (@teacher_name IS NULL OR
                     teacher.last_name ILIKE
                     '%' || @teacher_name || '%')

                    AND
                    (@subject_name IS NULL OR
                     subject.name ILIKE
                     '%' || @subject_name || '%')

                    AND
                    (@day_of_week IS NULL OR
                     time_slot.day_of_week =
                     @day_of_week)

                ORDER BY
                    time_slot.day_of_week,
                    time_slot.start_time;
            ";

            try
            {
                using (NpgsqlConnection connection =
                    new NpgsqlConnection(connectionString))
                {
                    connection.Open();

                    using (NpgsqlCommand command =
                        new NpgsqlCommand(query, connection))
                    {
                        object groupValue =
                            string.IsNullOrWhiteSpace(groupName)
                            ? DBNull.Value
                            : groupName.Trim();

                        object teacherValue =
                            string.IsNullOrWhiteSpace(teacherName)
                            ? DBNull.Value
                            : teacherName.Trim();

                        objectsubjectValue =
                            string.IsNullOrWhiteSpace(subjectName)
                            ? DBNull.Value
                            : subjectName.Trim();

                        object dayValue =
                            dayOfWeek.HasValue
                            ? (object)dayOfWeek.Value
                            : DBNull.Value;

                        command.Parameters.Add(
                            "@group_name",
                            NpgsqlDbType.Varchar).Value =
                            groupValue;

                        command.Parameters.Add(
                            "@teacher_name",
                            NpgsqlDbType.Varchar).Value =
                            teacherValue;

                        command.Parameters.Add(
                            "@subject_name",
                            NpgsqlDbType.Varchar).Value =
                            subjectValue;

                        command.Parameters.Add(
                            "@day_of_week",
                            NpgsqlDbType.Integer).Value =
                            dayValue;

                        using (NpgsqlDataReader dataReader =
                            command.ExecuteReader())
                        {
                            scheduleTable.Load(dataReader);
                        }
                    }
                }
            }
            catch (Exception exception)
            {
                throw new Exception(
                    "Ошибка получения расписания: " +
                    exception.Message);
            }

            return scheduleTable;
        }
    }
}