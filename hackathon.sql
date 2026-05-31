CREATE DATABASE IF NOT EXISTS hackathon;
USE hackathon;

CREATE TABLE Creator (
  creator_id VARCHAR(5) PRIMARY KEY,
  creator_name VARCHAR(100),
  creator_email VARCHAR(100),
  creator_phone VARCHAR(20),
  creator_platform VARCHAR(50)
);

CREATE TABLE Studio (
  studio_id VARCHAR(5) PRIMARY KEY,
  studio_name VARCHAR(100),
  studio_location VARCHAR(100),
  hourly_price DECIMAL(8,2),
  studio_status VARCHAR(50)
);

CREATE TABLE LiveSession (
  session_id INT PRIMARY KEY,
  creator_id VARCHAR(5),
  studio_id VARCHAR(5),
  session_date DATE,
  duration_hours INT,
  FOREIGN KEY (creator_id) REFERENCES Creator(creator_id),
  FOREIGN KEY (studio_id) REFERENCES Studio(studio_id)
);

CREATE TABLE Payment (
  payment_id INT PRIMARY KEY,
  session_id INT,
  payment_method VARCHAR(50),
  payment_amount DECIMAL(10,2),
  payment_date DATE,
  FOREIGN KEY (session_id) REFERENCES LiveSession(session_id)
);

INSERT INTO Creator (creator_id, creator_name, creator_email, creator_phone, creator_platform) VALUES
('CR01','NguyenVanA','a@live.com','0901111111','Tiktok'),
('CR02','TranThiB','b@live.com','0902222222','Youtube'),
('CR03','LeMinhC','c@live.com','0903333333','Facebook'),
('CR04','PhamThiD','d@live.com','0904444444','Tiktok'),
('CR05','VuHoangE','e@live.com','0905555555','Shopeelive');

INSERT INTO Studio (studio_id, studio_name, studio_location, hourly_price, studio_status) VALUES
('ST01','StudioA','HaNoi',20.00,'Available'),
('ST02','StudioB','HCM',25.00,'Available'),
('ST03','StudioC','Danang',30.00,'Booked'),
('ST04','StudioD','HaNoi',22.00,'Available'),
('ST05','StudioE','CanTho',18.00,'Maintenance');

INSERT INTO LiveSession (session_id, creator_id, studio_id, session_date, duration_hours) VALUES
(1,'CR01','ST01','2025-05-01',3),
(2,'CR02','ST02','2025-05-02',4),
(3,'CR03','ST03','2025-05-03',2),
(4,'CR01','ST04','2025-05-04',5),
(5,'CR05','ST02','2025-05-05',1);

INSERT INTO Payment (payment_id, session_id, payment_method, payment_amount, payment_date) VALUES
(1,1,'Cash',60.00,'2025-05-01'),
(2,2,'Credit Card',100.00,'2025-05-02'),
(3,3,'BankTransfer',60.00,'2025-05-03'),
(4,4,'Credit Card',110.00,'2025-05-04'),
(5,5,'Cash',25.00,'2025-05-05');

UPDATE Creator
SET creator_platform = 'YouTube'
WHERE creator_id = 'CR03';

UPDATE Studio
SET studio_status = 'Available',
    hourly_price = hourly_price * 0.9
WHERE studio_id = 'ST05';

DELETE FROM Payment
WHERE payment_method = 'Cash'
  AND payment_date < '2025-05-03';

SELECT studio_id, studio_name, studio_location, hourly_price, studio_status
FROM Studio
WHERE studio_status = 'Available' AND hourly_price > 20;

SELECT creator_name, creator_phone
FROM Creator
WHERE LOWER(creator_platform) = 'tiktok';

SELECT studio_id, studio_name, hourly_price
FROM Studio
ORDER BY hourly_price DESC;

SELECT payment_id, session_id, payment_method, payment_amount, payment_date
FROM Payment
WHERE payment_method = 'Credit Card'
ORDER BY payment_date
LIMIT 3;

SELECT creator_id, creator_name
FROM Creator
LIMIT 2 OFFSET 2;

SELECT ls.session_id, c.creator_name, s.studio_name, ls.duration_hours, p.payment_amount
FROM LiveSession ls
JOIN Creator c ON ls.creator_id = c.creator_id
JOIN Studio s ON ls.studio_id = s.studio_id
LEFT JOIN Payment p ON ls.session_id = p.session_id
ORDER BY ls.session_id;

SELECT s.studio_id, s.studio_name, COUNT(ls.session_id) AS times_used
FROM Studio s
LEFT JOIN LiveSession ls ON s.studio_id = ls.studio_id
GROUP BY s.studio_id, s.studio_name
ORDER BY times_used DESC;

SELECT payment_method, SUM(payment_amount) AS total_revenue
FROM Payment
GROUP BY payment_method;

SELECT c.creator_id, c.creator_name, COUNT(ls.session_id) AS session_count
FROM Creator c
JOIN LiveSession ls ON c.creator_id = ls.creator_id
GROUP BY c.creator_id, c.creator_name
HAVING COUNT(ls.session_id) >= 2;

SELECT studio_id, studio_name, hourly_price
FROM Studio
WHERE hourly_price > (SELECT AVG(hourly_price) FROM Studio);

SELECT DISTINCT c.creator_name, c.creator_email
FROM Creator c
JOIN LiveSession ls ON c.creator_id = ls.creator_id
JOIN Studio s ON ls.studio_id = s.studio_id
WHERE s.studio_name = 'StudioB';

SELECT ls.session_id, c.creator_name, s.studio_name, p.payment_method, p.payment_amount
FROM LiveSession ls
JOIN Creator c ON ls.creator_id = c.creator_id
JOIN Studio s ON ls.studio_id = s.studio_id
LEFT JOIN Payment p ON ls.session_id = p.session_id
ORDER BY ls.session_id;
