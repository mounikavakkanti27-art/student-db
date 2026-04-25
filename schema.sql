-- "studentDB".students definition

-- Drop table

-- DROP TABLE "studentDB".students;

CREATE TABLE "studentDB".students (
	student_id int4 NOT NULL,
	first_name varchar(255) NOT NULL,
	last_name varchar(255) NOT NULL,
	address varchar(255) NOT NULL,
	city varchar(255) NOT NULL,
	monitered_by varchar(255) NOT NULL,
	CONSTRAINT students_pkey PRIMARY KEY (student_id)
);


-- "studentDB"."class" definition

-- Drop table information

-- DROP TABLE "studentDB"."class";

CREATE TABLE "studentDB"."class" (
	class_id int4 NOT NULL,
	student_id int4 NULL,
	class_name varchar(255) NOT NULL,
	"session" varchar(255) NOT NULL,
	is_active varchar(255) NOT NULL,
	admission_date varchar(255) NOT NULL,
	end_date varchar(255) NOT NULL,
	monitered_by varchar(255) NOT NULL,
	CONSTRAINT class_pkey PRIMARY KEY (class_id),
	CONSTRAINT class_student_id_fkey FOREIGN KEY (student_id) REFERENCES "studentDB".students(student_id)
);