CREATE TABLE educational_organization (
    organization_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    address VARCHAR(200)
);

CREATE TABLE specialty (
    specialty_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    code VARCHAR(20) UNIQUE,
    organization_id INTEGER NOT NULL,

    FOREIGN KEY (organization_id)
        REFERENCES educational_organization(organization_id)
);

CREATE TABLE academic_year (
    academic_year_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,

    CHECK (end_date > start_date)
);

CREATE TABLE study_group (
    group_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    course INTEGER NOT NULL,
    specialty_id INTEGER NOT NULL,
    academic_year_id INTEGER NOT NULL,

    FOREIGN KEY (specialty_id)
        REFERENCES specialty(specialty_id),

    FOREIGN KEY (academic_year_id)
        REFERENCES academic_year(academic_year_id),

    UNIQUE (name, academic_year_id)
);

CREATE TABLE student (
    student_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    middle_name VARCHAR(100),
    birth_date DATE,
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(30)
);

CREATE TABLE expulsion_reason (
    reason_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE student_group (
    student_id INTEGER NOT NULL,
    group_id INTEGER NOT NULL,

    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    expulsion_reason_id INTEGER,

    created_by VARCHAR(150) NOT NULL,
    create_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    last_updated_by VARCHAR(150),
    last_update_date TIMESTAMP,

    PRIMARY KEY (student_id, group_id),

    FOREIGN KEY (student_id)
        REFERENCES student(student_id)
        ON DELETE CASCADE,

    FOREIGN KEY (group_id)
        REFERENCES study_group(group_id)
        ON DELETE CASCADE,

    FOREIGN KEY (expulsion_reason_id)
        REFERENCES expulsion_reason(reason_id),

    CHECK (
        end_date IS NULL
        OR end_date >= start_date
    ),

    CHECK (
        (end_date IS NULL AND expulsion_reason_id IS NULL)
        OR
        (end_date IS NOT NULL AND expulsion_reason_id IS NOT NULL)
    )
);

CREATE TABLE teacher (
    teacher_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    middle_name VARCHAR(100),
    position VARCHAR(100),
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(30)
);

CREATE TABLE subject (
    subject_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE,
    hours INTEGER CHECK (hours > 0),
    description TEXT
);

CREATE TABLE teacher_subject (
    teacher_id INTEGER NOT NULL,
    subject_id INTEGER NOT NULL,
    academic_year_id INTEGER NOT NULL,

    PRIMARY KEY (
        teacher_id,
        subject_id,
        academic_year_id
    ),

    FOREIGN KEY (teacher_id)
        REFERENCES teacher(teacher_id),

    FOREIGN KEY (subject_id)
        REFERENCES subject(subject_id),

    FOREIGN KEY (academic_year_id)
        REFERENCES academic_year(academic_year_id)
);

CREATE TABLE classroom (
    classroom_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    building VARCHAR(100) NOT NULL,
    number VARCHAR(20) NOT NULL,
    capacity INTEGER CHECK (capacity > 0),
    type VARCHAR(50),

    UNIQUE (building, number)
);

CREATE TABLE term (
    term_id INTEGER
	GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    academic_year_id INTEGER NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,

    FOREIGN KEY (academic_year_id)
        REFERENCES academic_year(academic_year_id),

    CHECK (end_date > start_date),

    UNIQUE (name, academic_year_id)
);

CREATE TABLE time_slot (
    slot_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    term_id INTEGER NOT NULL,
    day_of_week INTEGER NOT NULL
        CHECK (day_of_week BETWEEN 1 AND 7),
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,

    FOREIGN KEY (term_id)
        REFERENCES term(term_id),

    CHECK (end_time > start_time),

    UNIQUE (
        term_id,
        day_of_week,
        start_time,
        end_time
    )
);

CREATE TABLE lesson_type (
    lesson_type_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE schedule (
    schedule_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    group_id INTEGER NOT NULL,
    teacher_id INTEGER NOT NULL,
    subject_id INTEGER NOT NULL,
    academic_year_id INTEGER NOT NULL,
    classroom_id INTEGER NOT NULL,
    slot_id INTEGER NOT NULL,
    lesson_type_id INTEGER NOT NULL,

    FOREIGN KEY (group_id)
        REFERENCES study_group(group_id),

    FOREIGN KEY (
        teacher_id,
        subject_id,
        academic_year_id
    )
        REFERENCES teacher_subject(
            teacher_id,
            subject_id,
            academic_year_id
        ),

    FOREIGN KEY (classroom_id)
        REFERENCES classroom(classroom_id),

    FOREIGN KEY (slot_id)
        REFERENCES time_slot(slot_id),

    FOREIGN KEY (lesson_type_id)
        REFERENCES lesson_type(lesson_type_id),

    UNIQUE (group_id, slot_id),
    UNIQUE (classroom_id, slot_id),
    UNIQUE (teacher_id, slot_id)
);