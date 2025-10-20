CREATE TABLE school_mst (
	school_code INT PRIMARY KEY AUTO_INCREMENT,
    school_name VARCHAR(10) NOT NULL,
    create_date DATETIME,
    update_date DATETIME
    ) ENGINE = INNODB;
    
ALTER TABLE school_mst MODIFY COLUMN school_name VARCHAR(30);
INSERT INTO
	school_mst
VALUES
	(0,
    '서울대학교',
    NOW(),
    NOW()),
    (0,
    '연세대학교',
    NOW(),
    NOW()),
    (0,
    '고려대학교',
    NOW(),
    NOW());
SELECT
	*
FROM
	school_mst;

-- 중복불가 UNIQUE KEY
ALTER TABLE school_mst MODIFY COLUMN school_name VARCHAR(30) UNIQUE KEY;

INSERT INTO
	school_mst
VALUES
	(0,
    '부산대학교',
    NOW(),
    NOW()),
    (0,
    '부경대학교',
    NOW(),
    NOW()),
    (0,
    '동아대학교',
    NOW(),
    NOW()),
    (0,
    '경성대학교',
    NOW(),
    NOW()),
    (0,
    '동명대학교',
    NOW(),
    NOW()),
    (0,
    '부산외국어대학교',
    NOW(),
    NOW());
    
SELECT
	school_code
FROM
	school_mst
WHERE
	school_name = '부산대학교';
    
/*
user_email 이 "gyeong@gmail.com" 있는지 없는지 확인하세요
*/

SELECT
	*
FROM
	user_mst
WHERE
	user_email = "gyeong@gmail.com";

SELECT
	*
FROM
	school_mst
WHERE
	school_name = '부산대학교'
	or school_code = 1;

SELECT
	*
FROM
	school_mst
WHERE
	school_name = '부산대학교'
	AND school_code = 1;

/*
아파트 현관
1. 비밀번호 치기
	- 공동현관 비밀번호
	- 세대현관 현관 비밀번호
    * apt_code apt_num apt_pw
    - BLE
    - 얼굴등록(HOG)
*/

SELECT
	*
FROM
	school_mst
WHERE
	school_name = '부산대학교'
	OR school_code = 1
ORDER BY
	create_date DESC;

SELECT
	*
FROM
	school_mst
WHERE
	school_name = '부산대학교'
	OR school_code = 1
ORDER BY
	create_date ASC;
    
/*
major_mst 테이블 만들기

major_code
major_name
create_date
update_date

컴퓨터공학과
전자공학과
기계공학과
화학공학과
토목공학과
국어국문학과
영어영문학과
유아교육학과
경영학과
정치회교학과

1. 전체 학과 이름을 조회하시오
2. 이름을 가나다 순으로 조회하시오
3. 이름을 가나다 역순으로 조회하시오 
*/

CREATE TABLE major_mst (
	major_code INT PRIMARY KEY AUTO_INCREMENT,
    major_name VARCHAR(20) NOT NULL,
    create_date DATETIME,
    update_date DATETIME
    ) ENGINE = INNODB;

INSERT INTO
	major_mst
VALUES
	(0,
    '컴퓨터공학과',
    NOW(),
    NOW()),
    (0,
    '전자공학과',
    NOW(),
    NOW()),
    (0,
    '기계공학과',
    NOW(),
    NOW()),
    (0,
    '화학공학과',
    NOW(),
    NOW()),
    (0,
    '토목공학과',
    NOW(),
    NOW()),
    (0,
    '국어국문학과',
    NOW(),
    NOW()),
    (0,
    '영어영문학과',
    NOW(),
    NOW()),
    (0,
    '유아교육학과',
    NOW(),
    NOW()),
    (0,
    '경영학과',
    NOW(),
    NOW()),
    (0,
    '정치외교학과',
    NOW(),
    NOW());
    
SELECT
	major_name
fROM
	major_mst;

SELECT
	major_name
fROM
	major_mst
ORDER BY
	major_name;
    
SELECT
	major_name
fROM
	major_mst
ORDER BY
	major_name DESC;
	
/*
정치외교학과 또는 유아교육학과의 코드를 조회하시오
*/

SELECT
	major_name
fROM
	major_mst
WHERE
	major_name IN ('정치외교학과', '유아교육학과')
ORDER BY
	major_name DESC;

SELECT
	*
FROM
	major_mst
WHERE
	major_name LIKE '%공학%';

/*
student_mst

student_code
student_name
student_year
school_code
major_code
create_date
update_date

*/

CREATE TABLE student_mst (
	student_code INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(20) NOT NULL,
    student_year INT NOT NULL,
    school_code INT NOT NULL,
    major_code INT NOT NULL,
    create_date DATETIME,
    update_date DATETIME
    ) ENGINE = INNODB;
    
SELECT
	*
FROM
	student_mst;
    
SELECT
	school_code
FROM
	school_mst
WHERE
	school_name = '부산대학교';
    
SELECT
	student_name
FROM
	student_mst
WHERE
	school_code =  (SELECT
						school_code
					FROM
						school_mst
					WHERE
						school_name = '부산대학교');
                        
SELECT
	*
FROM
	student_mst AS sm
	LEFT OUTER JOIN school_mst AS scm ON(sm.school_code = scm.school_code);
    
/*
전자공학과, 기계공학과, 화학공학과를 다니는 학생들의
학생이름과 학교명을 추출하시오
(학교명 가나다 순서대로 추출하시오) 
 
*/
SELECT
	student_name,
    school_name
FROM
	student_mst AS sm
    LEFT OUTER JOIN school_mst AS scm ON (sm.school_code =  scm.school_code)
    LEFT OUTER JOIN major_mst AS mm ON (sm.major_code =  mm.major_code)
WHERE
	major_name IN ('전자공학과','기계공학과','화학공학과')
ORDER BY
	school_name;

SELECT
    student_code,
    student_name,
    student_year
FROM
	student_mst
ORDER BY
	student_year;
    
SELECT
    school_name
FROM
	school_mst AS scm
    LEFT OUTER JOIN student_mst AS sm ON (scm.school_code =  sm.school_code)
WHERE
	student_code = 6;
    
SELECT
	major_code,
    major_name
FROM
	major_mst
ORDER BY
	create_date DESC;
    
SELECT
	student_code,
    student_name,
    school_name
FROM
	student_mst AS sm
    LEFT OUTER JOIN school_mst AS scm ON (sm.school_code =  scm.school_code)
    LEFT OUTER JOIN major_mst AS mm ON (sm.major_code =  mm.major_code)
WHERE
	mm.major_code = 3;
    
SELECT
	student_year
FROM
	student_mst
WHERE
	student_code = 5;

	

