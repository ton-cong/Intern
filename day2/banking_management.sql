
-- ==========================================
-- DATABASE: BANKING MANAGEMENT
-- ==========================================

CREATE DATABASE IF NOT EXISTS banking_management;

USE banking_management;


-- ==========================================
-- TABLE 1: TRANSACTION_LIMIT
-- Danh mục hạn mức giao dịch
-- ==========================================

CREATE TABLE transaction_limit (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT 'ID danh mục hạn mức',
    value DECIMAL(18,2) NOT NULL COMMENT 'Giá trị hạn mức giao dịch',
    duration INT NOT NULL COMMENT 'Thời hạn áp dụng (số ngày)',

    CONSTRAINT chk_limit_value CHECK (value > 0),
    CONSTRAINT chk_limit_duration CHECK (duration > 0)
);


-- ==========================================
-- TABLE 2: CUSTOMERS
-- Thông tin khách hàng
-- ==========================================

CREATE TABLE customers (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT 'ID khách hàng',
    customer_code VARCHAR(50) NOT NULL COMMENT 'Mã khách hàng',
    cif VARCHAR(50) NOT NULL COMMENT 'Mã định danh khách hàng',
    total_transaction DECIMAL(18,2) NOT NULL DEFAULT 0 COMMENT 'Tổng giá trị giao dịch',
    limit_id BIGINT NOT NULL COMMENT 'ID danh mục hạn mức',

    CONSTRAINT uk_customers_cif UNIQUE (cif),

    CONSTRAINT chk_total_transaction
        CHECK (total_transaction >= 0),

    CONSTRAINT fk_customers_limit
        FOREIGN KEY (limit_id)
        REFERENCES transaction_limit(id)
);


-- ==========================================
-- TABLE 3: ORDERS
-- Thông tin lệnh giao dịch
-- ==========================================

CREATE TABLE orders (
    id BIGINT AUTO_INCREMENT PRIMARY KEY COMMENT 'ID lệnh giao dịch',
    order_code VARCHAR(50) NOT NULL COMMENT 'Mã lệnh',
    cif VARCHAR(50) NOT NULL COMMENT 'CIF khách hàng',
    transaction_value DECIMAL(18,2) NOT NULL COMMENT 'Giá trị giao dịch',
    order_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'Ngày giờ đặt lệnh',

    CONSTRAINT uk_orders_code UNIQUE (order_code),

    CONSTRAINT chk_transaction_value
        CHECK (transaction_value > 0),

    CONSTRAINT fk_orders_customer
        FOREIGN KEY (cif)
        REFERENCES customers(cif)
);


-- ==========================================
-- INDEX
-- Hỗ trợ truy vấn lịch sử giao dịch
-- ==========================================

CREATE INDEX idx_orders_cif_order_date
ON orders(cif, order_date);

USE banking_management;

-- ==========================================
-- 1. INSERT DATA: TRANSACTION_LIMIT (20 rows)
-- ==========================================
INSERT INTO transaction_limit (value, duration) VALUES
(10000000.00, 1),
(20000000.00, 1),
(50000000.00, 1),
(100000000.00, 1),
(200000000.00, 1),
(50000000.00, 7),
(100000000.00, 7),
(300000000.00, 7),
(500000000.00, 7),
(1000000000.00, 7),
(200000000.00, 30),
(500000000.00, 30),
(1000000000.00, 30),
(2000000000.00, 30),
(5000000000.00, 30),
(3000000000.00, 90),
(5000000000.00, 90),
(10000000000.00, 180),
(20000000000.00, 365),
(50000000000.00, 365);

-- ==========================================
-- 2. INSERT DATA: CUSTOMERS (20 rows)
-- ==========================================
INSERT INTO customers (customer_code, cif, total_transaction, limit_id) VALUES
('CUST001', 'CIF100001', 15000000.00, 3),
('CUST002', 'CIF100002', 45000000.00, 4),
('CUST003', 'CIF100003', 0.00, 1),
('CUST004', 'CIF100004', 120000000.00, 5),
('CUST005', 'CIF100005', 8500000.00, 2),
('CUST006', 'CIF100006', 250000000.00, 8),
('CUST007', 'CIF100007', 60000000.00, 6),
('CUST008', 'CIF100008', 420000000.00, 9),
('CUST009', 'CIF100009', 150000000.00, 7),
('CUST010', 'CIF100010', 890000000.00, 10),
('CUST011', 'CIF100011', 35000000.00, 11),
('CUST012', 'CIF100012', 310000000.00, 12),
('CUST013', 'CIF100013', 750000000.00, 13),
('CUST014', 'CIF100014', 1200000000.00, 14),
('CUST015', 'CIF100015', 2800000000.00, 15),
('CUST016', 'CIF100016', 950000000.00, 16),
('CUST017', 'CIF100017', 3200000000.00, 17),
('CUST018', 'CIF100018', 4500000000.00, 18),
('CUST019', 'CIF100019', 11000000000.00, 19),
('CUST020', 'CIF100020', 25000000000.00, 20);

-- ==========================================
-- 3. INSERT DATA: ORDERS (20 rows)
-- ==========================================
INSERT INTO orders (order_code, cif, transaction_value, order_date) VALUES
('ORD20260001', 'CIF100001', 5000000.00, '2026-12-01 08:30:00'),
('ORD20260002', 'CIF100001', 10000000.00, '2026-12-02 09:15:00'),
('ORD20260003', 'CIF100002', 20000000.00, '2026-12-02 10:45:00'),
('ORD20260004', 'CIF100002', 25000000.00, '2026-12-03 14:20:00'),
('ORD20260005', 'CIF100004', 50000000.00, '2026-12-04 11:05:00'),
('ORD20260006', 'CIF100004', 70000000.00, '2026-12-05 16:40:00'),
('ORD20260007', 'CIF100005', 8500000.00, '2026-12-05 17:10:00'),
('ORD20260008', 'CIF100006', 100000000.00, '2026-12-06 08:00:00'),
('ORD20260009', 'CIF100006', 150000000.00, '2026-12-07 13:25:00'),
('ORD20260010', 'CIF100007', 60000000.00, '2026-12-08 09:50:00'),
('ORD20260011', 'CIF100008', 220000000.00, '2026-12-08 15:30:00'),
('ORD20260012', 'CIF100009', 150000000.00, '2026-12-09 10:12:00'),
('ORD20260013', 'CIF100010', 400000000.00, '2026-12-10 11:45:00'),
('ORD20260014', 'CIF100011', 35000000.00, '2026-12-10 14:00:00'),
('ORD20260015', 'CIF100012', 310000000.00, '2026-12-11 08:55:00'),
('ORD20260016', 'CIF100013', 750000000.00, '2026-12-11 16:20:00'),
('ORD20260017', 'CIF100014', 1200000000.00, '2026-12-12 09:30:00'),
('ORD20260018', 'CIF100015', 1500000000.00, '2026-12-12 14:15:00'),
('ORD20260019', 'CIF100018', 2500000000.00, '2026-12-13 10:05:00'),
('ORD20260020', 'CIF100020', 5000000000.00, '2026-12-14 09:00:00');


-- ==========================================
-- STORED PROCEDURE: CHECK THỜI HẠN GIAO DỊCH
-- ==========================================

DELIMITER $$

DROP PROCEDURE IF EXISTS sp_check_transaction_duration $$

CREATE PROCEDURE sp_check_transaction_duration (
    IN p_cif VARCHAR(50),
    IN p_order_date DATETIME
)
BEGIN
    DECLARE v_duration INT;
    DECLARE v_days_elapsed INT;
    DECLARE v_pass VARCHAR(10) DEFAULT 'Pass';
    DECLARE v_fail VARCHAR(10) DEFAULT 'Fail';
    DECLARE v_status VARCHAR(10) DEFAULT v_fail;

    -- Lấy thời hạn (số ngày) từ bảng transaction_limit của khách hàng
    SELECT tl.duration
    INTO v_duration
    FROM customers c
    INNER JOIN transaction_limit tl ON c.limit_id = tl.id
    WHERE c.cif = p_cif;

    -- Tính số ngày đã qua và đánh giá trạng thái
    IF v_duration IS NOT NULL THEN
        SET v_days_elapsed = DATEDIFF(CURDATE(), DATE(p_order_date));
        IF v_duration >= v_days_elapsed THEN
            SET v_status = v_pass;
        END IF;
    END IF;

    -- Trả về kết quả duy nhất ở cuối
    SELECT 
        p_cif AS cif,
        p_order_date AS order_date,
        v_duration AS limit_duration_days,
        v_days_elapsed AS days_elapsed,
        v_status AS status;
END $$

DELIMITER ;

-- ==========================================
-- STORED PROCEDURE: CHECK HẠN MỨC GIAO DỊCH (HMGD)
-- ==========================================

DELIMITER $$

DROP PROCEDURE IF EXISTS sp_check_transaction_limit $$

CREATE PROCEDURE sp_check_transaction_limit (
    IN p_cif VARCHAR(50),
    IN p_transaction_value DECIMAL(18,2)
)
BEGIN
    DECLARE v_total_transaction DECIMAL(18,2);
    DECLARE v_limit_value DECIMAL(18,2);
    DECLARE v_pass VARCHAR(10) DEFAULT 'Pass';
    DECLARE v_fail VARCHAR(10) DEFAULT 'Fail';
    DECLARE v_status VARCHAR(10) DEFAULT v_fail;

    -- Lấy tổng giao dịch hiện tại và hạn mức giao dịch (Giá trị) của khách hàng
    SELECT c.total_transaction, tl.value
    INTO v_total_transaction, v_limit_value
    FROM customers c
    INNER JOIN transaction_limit tl ON c.limit_id = tl.id
    WHERE c.cif = p_cif;

    -- So sánh (Tổng giao dịch + Giá trị giao dịch) <= Hạn mức => Pass
    IF v_limit_value IS NOT NULL AND (v_total_transaction + p_transaction_value) <= v_limit_value THEN
        SET v_status = v_pass;
    END IF;

    -- Trả về kết quả duy nhất ở cuối
    SELECT
        p_cif AS cif,
        p_transaction_value AS transaction_value,
        v_total_transaction AS total_transaction,
        v_limit_value AS limit_value,
        v_status AS status;
END $$

-- ==========================================
-- STORED PROCEDURE: CHECK THỜI HẠN VÀ HMGD (TỔNG HỢP)
-- ==========================================

DROP PROCEDURE IF EXISTS sp_check_order_eligibility $$

CREATE PROCEDURE sp_check_order_eligibility (
    IN p_cif VARCHAR(50),
    IN p_order_date DATETIME,
    IN p_transaction_value DECIMAL(18,2)
)
BEGIN
    DECLARE v_duration INT;
    DECLARE v_days_elapsed INT;
    DECLARE v_total_transaction DECIMAL(18,2);
    DECLARE v_limit_value DECIMAL(18,2);
    DECLARE v_duration_status VARCHAR(10);
    DECLARE v_limit_status VARCHAR(10);

    -- Lấy thời hạn (số ngày), tổng giao dịch và hạn mức giao dịch của khách hàng
    SELECT tl.duration, c.total_transaction, tl.value
    INTO v_duration, v_total_transaction, v_limit_value
    FROM customers c
    INNER JOIN transaction_limit tl ON c.limit_id = tl.id
    WHERE c.cif = p_cif;

    -- Kiểm tra nếu không tìm thấy khách hàng hoặc hạn mức
    IF v_duration IS NULL OR v_limit_value IS NULL THEN
        SELECT
            p_cif AS cif,
            'Fail' AS duration_status,
            'Fail' AS limit_status,
            'No' AS create_order,
            'Không tìm thấy khách hàng hoặc hạn mức' AS message;
    ELSE
        -- Tính số ngày từ ngày đặt lệnh đến hiện tại
        SET v_days_elapsed = DATEDIFF(CURDATE(), DATE(p_order_date));

        -- Đánh giá riêng từng điều kiện (Thời hạn và HMGD)
        SET v_duration_status = IF(v_duration >= v_days_elapsed, 'Pass', 'Fail');
        SET v_limit_status = IF((v_total_transaction + p_transaction_value) <= v_limit_value, 'Pass', 'Fail');

        -- Tổng hợp kết quả (TH1: Pass & Pass => Yes; TH2: Có ít nhất 1 Fail => No)
        SELECT
            p_cif AS cif,
            v_duration_status AS duration_status,
            v_limit_status AS limit_status,
            IF(v_duration_status = 'Pass' AND v_limit_status = 'Pass', 'Yes', 'No') AS create_order;
    END IF;
END $$

DELIMITER ;

-- ==========================================
-- TEST CALL STORED PROCEDURES
-- ==========================================

-- 1. Check Thời hạn Giao dịch
CALL sp_check_transaction_duration('CIF100001', '2026-12-14 09:00:00'); -- Pass
CALL sp_check_transaction_duration('CIF100001', '2026-01-01 09:00:00'); -- Fail

-- 2. Check Hạn mức Giao dịch (HMGD)
CALL sp_check_transaction_limit('CIF100001', 10000000.00); -- Pass (15M + 10M <= 50M)
CALL sp_check_transaction_limit('CIF100001', 40000000.00); -- Fail (15M + 40M > 50M)

-- 3. Check tổng hợp Thời hạn & HMGD
CALL sp_check_order_eligibility('CIF100001', '2026-12-14 09:00:00', 10000000.00); -- Pass, Pass => Yes
CALL sp_check_order_eligibility('CIF100001', '2026-01-01 09:00:00', 10000000.00); -- Fail, Pass => No
CALL sp_check_order_eligibility('CIF100001', '2026-12-14 09:00:00', 40000000.00); -- Pass, Fail => No
