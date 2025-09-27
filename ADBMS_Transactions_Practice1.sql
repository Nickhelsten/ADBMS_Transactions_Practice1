DROP TABLE IF EXISTS FeePayments;

CREATE TABLE FeePayments (
    payment_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    amount DECIMAL(10,2) CHECK (amount > 0),
    payment_date DATE NOT NULL
);

SET autocommit = 0;

-- Part A: Success → commit
START TRANSACTION;
INSERT INTO FeePayments VALUES (1, 'Ashish', 5000.00, '2024-06-01');
INSERT INTO FeePayments VALUES (2, 'Smaran', 4500.00, '2024-06-02');
INSERT INTO FeePayments VALUES (3, 'Vaibhav', 5500.00, '2024-06-03');
COMMIT;

SELECT * FROM FeePayments;

-- Part B: Failure → rollback (no rows from this block should remain)
START TRANSACTION;
INSERT INTO FeePayments VALUES (4, 'Kiran', 4000.00, '2024-06-04');
INSERT INTO FeePayments VALUES (1, 'Ashish', -2000.00, '2024-06-05'); -- fails
ROLLBACK;

SELECT * FROM FeePayments;

-- Part C: Failure → rollback
START TRANSACTION;
INSERT INTO FeePayments VALUES (5, 'Rahul', 6000.00, '2024-06-06');
INSERT INTO FeePayments VALUES (6, NULL, 7000.00, '2024-06-07'); -- fails
ROLLBACK;

SELECT * FROM FeePayments;

-- Valid inserts → commit
START TRANSACTION;
INSERT INTO FeePayments VALUES (7, 'Sneha', 4700.00, '2024-06-08');
INSERT INTO FeePayments VALUES (8, 'Arjun', 4900.00, '2024-06-09');
COMMIT;

SELECT * FROM FeePayments;
