using System;

namespace schedule_db1
{
    public class Class1
    {
        public int groupId;
        public string groupName;

        public Class1()
        {
            groupId = 0;
            groupName = "";
        }

        public Class1(int id, string name)
        {
            groupId = id;
            groupName = name;
        }

        public void ShowInfo()
        {
            Console.WriteLine("Номер группы: " + groupId);
            Console.WriteLine("Название группы: " + groupName);
        }
    }
}