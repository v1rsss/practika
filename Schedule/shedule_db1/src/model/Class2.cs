using System;

namespace schedule_db1
{
    public class Class2
    {
        public int teacherId;
        public string lastName;
        public string firstName;
        public string middleName;

        public Class2()
        {
            teacherId = 0;
            lastName = "";
            firstName = "";
            middleName = "";
        }

        public Class2(
            int id,
            string surname,
            string name,
            string patronymic)
        {
            teacherId = id;
            lastName = surname;
            firstName = name;
            middleName = patronymic;
        }

        public void ShowInfo()
        {
            Console.WriteLine("ID преподавателя: " + teacherId);
            Console.WriteLine("Фамилия: " + lastName);
            Console.WriteLine("Имя: " + firstName);
            Console.WriteLine("Отчество: " + middleName);
        }
    }
}