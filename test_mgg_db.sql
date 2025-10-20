-- 스키마 생성
CREATE DATABASE test_db_mgg;

USE test_db_mgg;

CREATE TABLE user_mst (
	user_code INT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(10) NOT NULL,
    user_email VARCHAR(50) NOT NULL,
    user_phone VARCHAR(20) NOT NULL,
    create_date DATETIME,
    update_date DATETIME
    ) ENGINE = INNODB;
    
-- 테이블 이름 변경
RENAME TABLE user_mst TO user_mst2;

-- 컬럼 추가
ALTER TABLE user_mst ADD COLUMN gender INT NOT NULL;  

-- 컬럼수정
ALTER TABLE user_mst MODIFY COLUMN gender INT NOT NULL AFTER user_phone;  

-- 컬럼 변경
ALTER TABLE user_mst CHANGE gender user_gender INT;

/*
gender를 user_gender로 바꾸고
NULL 허용으로도 바꾸시오
위치를 user_email 뒤로 보내시오

create_date는 NOT NULL을 추가하십시오
*/
ALTER TABLE user_mst RENAME COLUMN gender TO user_gender;
ALTER TABLE user_mst MODIFY COLUMN user_gender INT AFTER user_email;
ALTER TABLE user_mst MODIFY COLUMN user_gender INT DEFAULT 0;
ALTER TABLE user_mst MODIFY COLUMN create_date INT NOT NULL;

CREATE TABLE user_youtube (
	youtube_num INT PRIMARY KEY AUTO_INCREMENT,
    youtube_name VARCHAR(30) NOT NULL,
    user_name VARCHAR(10) NOT NULL,
    youtube_video VARCHAR(30) NOT NULL,
    youtube_explanation VARCHAR(50) NOT NULL,
    youtube_view INT NOT NULL,
    youtube_create INT NOT NULL,
    create_date DATETIME,
    update_date DATETIME
    ) ENGINE = INNODB;
    
    ALTER TABLE user_youtube ADD COLUMN youtube_update INT NOT NULL;
    RENAME TABLE user_youtube TO youtube_mst;
    
    CREATE TABLE youtube_mst2(
		youtube_code INT PRIMARY KEY AUTO_INCREMENT,
        youtube_title VARCHAR(100) NOT NULL,
        youtube_name VARCHAR(20) NOT NULL,
        youtube_mon_name VARCHAR(200) NOT NULL,
        youtube_description VARCHAR(200) NOT NULL,
        youtube_view_count INT(100) NOT NULL,
        create_date DATETIME,
		update_date DATETIME
    ) ENGINE = INNODB;
    
ALTER TABLE youtube_mst2 ADD COLUMN youtube_tag VARCHAR(10) NOT NULL;
ALTER TABLE youtube_mst2 MODIFY COLUMN youtube_view_count INT(10) NOT NULL;
ALTER TABLE youtube_mst2 MODIFY COLUMN youtube_tag VARCHAR(20) NOT NULL AFTER youtube_description;

DROP TABLE youtube_mst;
RENAME TABLE youtube_mst2 TO youtube_mst;
ALTER TABLE youtube_mst RENAME COLUMN youtube_mon_name TO youtube_mov_name;
INSERT INTO
	youtube_mst(
		youtube_code,
        youtube_title,
        youtube_name,
        youtube_mov_name,
        youtube_description,
        youtube_view_count,
        create_date,
        update_date
	)
    VALUES(
		0,
        "잔잔한 음악2",
        "음악 유튜버2",
        "12,mov",
        "베토벤, 쇼팽, ...2",
        13,
        NOW(),
        NOW());
        
/*
gildongm, gildong@gmaill.com, 1, 010,1111-2222
gilseo, gilseo@gmaill.com, 0, 010,3333-4444
gilnam, gilnam@gmaill.com, 1, 010,5555-6666
gilbook, gilbook@gmaill.com, 0, 010,7777-8888
*/

ALTER TABLE user_mst MODIFY COLUMN create_date DATETIME;
INSERT INTO
	user_mst(
		user_code,
        user_name,
        user_email,
        user_gender,
        user_phone,
        create_date,
        update_date
	)
    VALUES(
		0,
        "gildongm",
        "gildong@gmaill.com",
        "1",
        "010-1111-2222",
        NOW(),
        NOW());

INSERT INTO
	user_mst(
		user_code,
        user_name,
        user_email,
        user_gender,
        user_phone,
        create_date,
        update_date
	)
    VALUES(
		0,
        "gilnam",
        "gilnam@gmaill.com",
        "1",
        "010-5555-6666",
        NOW(),
        NOW());
        
INSERT INTO
	user_mst(
		user_code,
        user_name,
        user_email,
        user_gender,
        user_phone,
        create_date,
        update_date
	)
    VALUES(
		0,
        "gilseo",
        "gilseo@gmaill.com",
        "0",
        "010-3333-4444",
        NOW(),
        NOW());    

INSERT INTO
	user_mst(
		user_code,
        user_name,
        user_email,
        user_gender,
        user_phone,
        create_date,
        update_date
	)
    VALUES(
		0,
        "gilbook",
        "gilbook@gmaill.com",
        "1",
        "010-7777-8888",
        NOW(),
        NOW());
        
INSERT INTO
	user_mst
VALUES
(0,
'gildong',
'gildong@gmail.com',
1,
'010-1111-2222',
NOW(),
NOW()),
(0,
'gilseo',
'gilseo@gmail.com',
0,
'010-3333-4444',
NOW(),
NOW()),
(0,
'gilnam',
'gilnam@gmail.com',
1,
'010-5555-6666',
NOW(),
NOW()),
(0,
'gilbook',
'gilbook@gmail.com',
0,
'010-7777-8888',
NOW(),
NOW());

SELECT
	user_name,
    user_email
FROM
	user_mst;
    
SELECT
	*
FROM
	user_mst;

/*
새로운 쿼리텝을 만드시오
테이블 명: school_mst
school_code,
school_name,
create_date,
update_date

서울대학교
연세대학교
고려대학교
*/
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