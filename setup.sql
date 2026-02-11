CREATE DATABASE IF NOT EXISTS test;
use test;

CREATE TABLE score (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL COMMENT '姓名',
  `math` TINYINT UNSIGNED DEFAULT 0 COMMENT '数学成绩',
  `english` TINYINT UNSIGNED DEFAULT 0 COMMENT '英语成绩',
  `chinese` TINYINT UNSIGNED DEFAULT 0 COMMENT '中文成绩',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO score (`name`, `math`, `english`, `chinese`) VALUES
('Alice', 78, 85, 92), ('Bob', 45, 67, 88), ('Charlie', 92, 94, 81), ('David', 56, 44, 76), ('Eva', 89, 91, 95),
('Frank', 34, 58, 62), ('Grace', 77, 82, 89), ('Henry', 65, 70, 74), ('Ivy', 98, 96, 99), ('Jack', 56, 98, 76),
('Karen', 82, 77, 84), ('Leo', 49, 63, 71), ('Mia', 91, 88, 93), ('Nathan', 68, 74, 80), ('Olivia', 75, 81, 87),
('Paul', 42, 55, 66), ('Quinn', 87, 89, 90), ('Rose', 23, 66, 90), ('Sam', 70, 72, 78), ('Tom', 67, 88, 95),
('Ursula', 84, 83, 86), ('Victor', 59, 61, 68), ('Wendy', 93, 95, 97), ('Xander', 47, 52, 60), ('Yara', 88, 90, 92),
('Zane', 73, 76, 79), ('Aaron', 61, 69, 75), ('Bella', 95, 92, 98), ('Caleb', 38, 49, 57), ('Daisy', 81, 84, 88),
('Ethan', 72, 75, 83), ('Fiona', 90, 87, 91), ('Gage', 54, 62, 70), ('Hazel', 86, 89, 94), ('Ian', 41, 53, 65),
('Jade', 97, 93, 96), ('Kyle', 63, 68, 72), ('Luna', 79, 85, 89), ('Mason', 50, 58, 64), ('Nora', 83, 80, 85),
('Owen', 66, 71, 77), ('Piper', 94, 91, 95), ('Quincy', 35, 48, 59), ('Riley', 88, 86, 90), ('Seth', 74, 73, 81),
('Tessa', 92, 94, 98), ('Umar', 57, 65, 73), ('Vera', 85, 88, 92), ('Will', 48, 56, 67), ('Xena', 96, 97, 99),
('Yosef', 69, 74, 82), ('Zoe', 82, 85, 87), ('Adam', 53, 60, 68), ('Bonnie', 91, 89, 93), ('Cole', 44, 52, 61),
('Diana', 87, 84, 89), ('Eric', 76, 79, 84), ('Faith', 99, 98, 97), ('Grant', 51, 59, 66), ('Hope', 83, 86, 90),
('Isaac', 40, 50, 62), ('June', 95, 92, 94), ('Kurt', 62, 67, 75), ('Lila', 80, 83, 88), ('Miles', 55, 63, 71),
('Nina', 89, 91, 92), ('Oscar', 46, 54, 63), ('Pearl', 98, 95, 96), ('Reed', 71, 74, 80), ('Sofia', 84, 87, 89),
('Toby', 39, 47, 58), ('Uma', 92, 90, 93), ('Vince', 58, 66, 72), ('Willa', 86, 89, 91), ('Xavier', 43, 51, 60),
('Yvonne', 97, 94, 95), ('Zack', 70, 73, 79), ('Amber', 64, 70, 76), ('Blake', 93, 91, 92), ('Chloe', 37, 45, 56),
('Derek', 85, 82, 87), ('Elsa', 77, 80, 85), ('Finn', 96, 93, 98), ('Gina', 52, 61, 69), ('Hugo', 81, 84, 86),
('Iris', 45, 55, 64), ('Jasper', 94, 96, 97), ('Kira', 67, 72, 78), ('Liam', 79, 82, 88), ('Maya', 50, 59, 67),
('Nico', 88, 85, 90), ('Olive', 41, 49, 61), ('Puck', 95, 97, 96), ('Quinn', 73, 76, 82), ('Ruby', 82, 84, 89),
('Silas', 36, 46, 55), ('Tara', 91, 88, 94), ('Uri', 60, 68, 74), ('Violet', 87, 90, 93), ('Wyatt', 49, 57, 65);

alter table score add physics  tinyint unsigned;
alter table score add chemistry  tinyint unsigned;
alter table score add biology tinyint unsigned;

update score set physics = round(rand()*50,0)+50;
update score set chemistry = round(rand()*50,0)+50;
update score set biology = round(rand()*50,0)+50;