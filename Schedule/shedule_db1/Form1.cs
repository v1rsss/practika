using Npgsql;
using NpgsqlTypes;
using System;
using System.Data;
using System.Windows.Forms;
using static System.Windows.Forms.VisualStyles.VisualStyleElement;

namespace schedule_db1
{
    public partial class Schedule : Form
    {
        private Schedule_repository repository;

        public Schedule()
        {
            InitializeComponent();

            repository = new Schedule_repository();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            try
            {
                string groupName =
                    textBoxGroup.Text.Trim();

                string teacherName =
                    textBox2.Text.Trim();

                string subjectName =
                    textBox3.Text.Trim();

                int? dayOfWeek = null;

                if (comboBox1.SelectedIndex != -1)
                {
                    dayOfWeek =
                        comboBox1.SelectedIndex + 1;
                }

                DataTable scheduleTable =
                    repository.GetSchedule(
                        groupName,
                        teacherName,
                        subjectName,
                        dayOfWeek);

                dataGridViewSchedule.DataSource =
                    scheduleTable;

                dataGridViewSchedule.AutoSizeColumnsMode =
                    DataGridViewAutoSizeColumnsMode.Fill;

                dataGridViewSchedule.ReadOnly = true;

                dataGridViewSchedule.AllowUserToAddRows =
                    false;

                if (scheduleTable.Rows.Count == 0)
                {
                    MessageBox.Show(
                        "Занятия не найдены.",
                        "Результат",
                        MessageBoxButtons.OK,
                        MessageBoxIcon.Information);
                }
            }
            catch (Exception exception)
            {
                MessageBox.Show(
                    "Ошибка загрузки расписания: " +
                    exception.Message,
                    "Ошибка",
                    MessageBoxButtons.OK,
                    MessageBoxIcon.Error);
            }
        }

        private void Form1_Load(object sender, EventArgs e)
        {
        }

        private void label1_Click(object sender, EventArgs e)
        {
        }

        private void True(object sender, EventArgs e)
        {
        }

        private void Fill(
            object sender,
            DataGridViewAutoSizeColumnsModeEventArgs e)
        {
        }

        private void FullRowSelect(
            object sender,
            EventArgs e)
        {
        }

        private void White(object sender, EventArgs e)
        {
        }

        private void Fixed3D(object sender, EventArgs e)
        {
        }

        private void None(object sender, EventArgs e)
        {
        }
    }
}