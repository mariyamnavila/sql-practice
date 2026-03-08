-- Active: 1743491384358@@127.0.0.1@5432@ph
CREATE TABLE varsity_students (
    id SERIAL PRIMARY KEY,
    student_name VARCHAR(50),
    roll INT UNIQUE,
    age INT,
    department CHAR(3),
    score INT,
    status VARCHAR(10),
    last_login DATE
);

INSERT INTO
    varsity_students (
        roll,
        student_name,
        age,
        department,
        score,
        status,
        last_login
    )
VALUES (
        101,
        'Ayesha Rahman',
        20,
        'CSE',
        85,
        'passed',
        '2026-03-01'
    ),
    (
        102,
        'Tanvir Hasan',
        21,
        'EEE',
        72,
        'passed',
        '2026-03-02'
    ),
    (
        103,
        'Nusrat Jahan',
        19,
        'CSE',
        45,
        'failed',
        '2026-03-03'
    ),
    (
        104,
        'Rakib Hossain',
        22,
        'BBA',
        67,
        'passed',
        '2026-03-01'
    ),
    (
        105,
        'Sadia Akter',
        20,
        'CSE',
        91,
        'passed',
        '2026-03-04'
    ),
    (
        106,
        'Imran Ali',
        23,
        'EEE',
        38,
        'failed',
        '2026-03-02'
    ),
    (
        107,
        'Mahi Islam',
        18,
        'CSE',
        74,
        'passed',
        '2026-03-05'
    ),
    (
        108,
        'Farhan Karim',
        21,
        'BBA',
        55,
        'passed',
        '2026-03-01'
    ),
    (
        109,
        'Tasnima Sultana',
        20,
        'CSE',
        49,
        'failed',
        '2026-03-03'
    ),
    (
        110,
        'Arif Khan',
        22,
        'EEE',
        81,
        'passed',
        '2026-03-02'
    ),
    (
        111,
        'Rafi Ahmed',
        19,
        'CSE',
        60,
        'passed',
        '2026-03-06'
    ),
    (
        112,
        'Shaila Noor',
        21,
        'BBA',
        33,
        'failed',
        '2026-03-04'
    ),
    (
        113,
        'Omar Faruk',
        20,
        'EEE',
        77,
        'passed',
        '2026-03-05'
    ),
    (
        114,
        'Mehedi Hasan',
        23,
        'CSE',
        58,
        'passed',
        '2026-03-01'
    ),
    (
        115,
        'Labiba Rahman',
        18,
        'BBA',
        42,
        'failed',
        '2026-03-02'
    ),
    (
        116,
        'Sakib Uddin',
        22,
        'EEE',
        69,
        'passed',
        '2026-03-03'
    ),
    (
        117,
        'Jannat Ara',
        20,
        'CSE',
        88,
        'passed',
        '2026-03-04'
    ),
    (
        118,
        'Rimon Das',
        21,
        'BBA',
        51,
        'passed',
        '2026-03-05'
    ),
    (
        119,
        'Hridoy Chowdhury',
        19,
        'EEE',
        47,
        'failed',
        '2026-03-06'
    ),
    (
        120,
        'Anika Sultana',
        22,
        'CSE',
        93,
        'passed',
        '2026-03-01'
    ),
    (
        121,
        'Kawsar Ahmed',
        20,
        'BBA',
        64,
        'passed',
        '2026-03-02'
    ),
    (
        122,
        'Tanjina Akter',
        21,
        'CSE',
        36,
        'failed',
        '2026-03-03'
    ),
    (
        123,
        'Shahriar Alam',
        23,
        'EEE',
        70,
        'passed',
        '2026-03-04'
    ),
    (
        124,
        'Naimul Islam',
        19,
        'CSE',
        54,
        'passed',
        '2026-03-05'
    ),
    (
        125,
        'Rumana Haque',
        20,
        'BBA',
        40,
        'failed',
        '2026-03-06'
    );

SELECT * FROM varsity_students;

ALTER TABLE varsity_students
ADD column email VARCHAR(200) DEFAULT 'name@examle.com';

ALTER TABLE varsity_students RENAME COLUMN email to student_email

UPDATE varsity_students
SET
    student_email = CASE
        WHEN roll = 101 THEN 'student101@gmail.com'
        WHEN roll = 102 THEN 'student102@gmail.com'
        WHEN roll = 103 THEN 'student103@gmail.com'
        WHEN roll = 104 THEN 'student104@gmail.com'
        WHEN roll = 105 THEN 'student105@gmail.com'
        WHEN roll = 106 THEN 'student106@gmail.com'
        WHEN roll = 107 THEN 'student107@gmail.com'
        WHEN roll = 108 THEN 'student108@gmail.com'
        WHEN roll = 109 THEN 'student109@gmail.com'
        WHEN roll = 110 THEN 'student110@gmail.com'
        WHEN roll = 111 THEN 'student111@gmail.com'
        WHEN roll = 112 THEN 'student112@gmail.com'
        WHEN roll = 113 THEN 'student113@gmail.com'
        WHEN roll = 114 THEN 'student114@gmail.com'
        WHEN roll = 115 THEN 'student115@gmail.com'
        WHEN roll = 116 THEN 'student116@gmail.com'
        WHEN roll = 117 THEN 'student117@gmail.com'
        WHEN roll = 118 THEN 'student118@gmail.com'
        WHEN roll = 119 THEN 'student119@gmail.com'
        WHEN roll = 120 THEN 'student120@gmail.com'
        WHEN roll = 121 THEN 'student121@gmail.com'
        WHEN roll = 122 THEN 'student122@gmail.com'
        WHEN roll = 123 THEN 'student123@gmail.com'
        WHEN roll = 124 THEN 'student124@gmail.com'
        WHEN roll = 125 THEN 'student125@gmail.com'
    END
WHERE
    roll IN (
        101,
        102,
        103,
        104,
        105,
        106,
        107,
        108,
        109,
        110,
        111,
        112,
        113,
        114,
        115,
        116,
        117,
        118,
        119,
        120,
        121,
        122,
        123,
        124,
        125
    );

ALTER TABLE varsity_students
ADD constraint unique_vs_student_email UNIQUE (student_email);

ALTER TABLE varsity_students DROP COLUMN student_email;

SELECT *
FROM varsity_students
WHERE
    score > 80
    AND score IS NOT NULL;

SELECT * FROM varsity_students WHERE NOT department = 'CSE';

SELECT * FROM varsity_students WHERE student_name LIKE 'A%';

SELECT * FROM varsity_students WHERE student_name ILIKE 'a%';

SELECT * FROM varsity_students WHERE age BETWEEN 18 AND 20;

SELECT * FROM varsity_students WHERE roll IN (101, 103);

SELECT count(*) FROM varsity_students;

SELECT avg(score) FROM varsity_students WHERE department = 'EEE';

SELECT max(age) FROM varsity_students;

SELECT min(age) FROM varsity_students;

UPDATE varsity_students set status = 'failed' WHERE score < 50

DELETE FROM varsity_students
WHERE
    last_login < '2026-03-01' ;

SELECT * FROM varsity_students LIMIT 5 OFFSET 5 * 1;
