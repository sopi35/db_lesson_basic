--q1
CREATE TABLE departments (
    department_id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

--q2
ALTER TABLE people
ADD department_id INT UNSIGNED AFTER email;


--q3
INSERT INTO departments (name)
VALUES
('営業'),
('開発'),
('経理'),
('人事'),
('情報システム');

INSERT INTO people (name, email, department_id, age, gender)
VALUES
('山田たろう', 'yamada@gizumo.jp', 1, 27, 1),
('佐藤はなこ', 'sato@gizumo.jp', 1, 24, 2),
('吉田けんた', 'yosida@gizumo.jp', 1, 31, 1),
('高橋いちろう', 'takahasi@gizumo.jp', 2, 29, 1),
('伊藤みさき', 'itou@gizumo.jp', 2, 26, 2),
('渡辺たける', 'watanabe@gizumo.jp', 2, 32, 1),
('山本あや', 'yamamoto@gizumo.jp', 2, 25, 2),
('中村まこと', 'nakamura@gizumo.jp', 3, 35, 1),
('小林ゆうこ', 'kobayasi@gizumo.jp', 4, 30, 2),
('加藤なおき', 'katou@gizumo.jp', 5, 33, 1);

INSERT INTO reports (person_id, content)
VALUES
(7, 'お客様へ商品の説明を行いました'),
(10, '営業資料の内容を確認しました'),
(11, '見積書を作成して送付いたしました'),
(12, '画面表示の修正を行いました'),
(13, 'データベースの確認をしました'),
(14, 'プログラムの動作を確認しました'),
(15, '不具合の原因を調査しました'),
(16, '請求書の内容を確認しました'),
(17, '応募者の情報を整理しました'),
(18, 'パソコンの設定を変更しました');


-- Q4
UPDATE people
SET department_id = 1
WHERE department_id IS NULL;

--Q5
SELECT name, age
FROM people
WHERE gender = 1
ORDER BY age DESC;


-- Q6
SELECT name, email, age
FROM people
WHERE department_id = 1
ORDER BY created_at;

-- 説明：
-- peopleテーブルから、department_idが1のレコードを対象に、
-- name・email・ageの3つのカラムを取得し、created_atカラムの昇順で表示するSQLです。



-- Q7
SELECT name
FROM people
WHERE (gender = 2 AND age BETWEEN 20 AND 29)
   OR (gender = 1 AND age BETWEEN 40 AND 49);

-- Q8
SELECT * FROM people
WHERE department_id = 1
ORDER BY age;



-- Q9
SELECT AVG(age) FROM people
WHERE department_id = 2
AND gender = 2;


-- Q10
SELECT
    people.name,
    departments.name,
    reports.content
FROM people
INNER JOIN departments
ON people.department_id = departments.department_id
INNER JOIN reports
ON people.person_id = reports.person_id;


-- Q11
SELECT people.name
FROM people
LEFT JOIN reports
ON people.person_id = reports.person_id
WHERE reports.person_id IS NULL;