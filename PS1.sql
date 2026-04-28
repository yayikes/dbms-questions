CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2),
    designation VARCHAR(50)
);

CREATE TABLE Salary_Backup (
    emp_id INT,
    old_salary DECIMAL(10,2),
    new_salary DECIMAL(10,2),
    salary_difference DECIMAL(10,2)
);
--AFTER UPDATE ON SALARY
DELIMITER $$

CREATE TRIGGER salary_update_trigger
AFTER UPDATE ON Employee
FOR EACH ROW
BEGIN
    IF OLD.salary <> NEW.salary THEN
        INSERT INTO Salary_Backup(emp_id, old_salary, new_salary, salary_difference)
        VALUES (OLD.emp_id, OLD.salary, NEW.salary, NEW.salary - OLD.salary);
    END IF;
END$$

DELIMITER ;
--BEFORE CEO DELETED
DELIMITER $$

CREATE TRIGGER prevent_ceo_delete
BEFORE DELETE ON Employee
FOR EACH ROW
BEGIN
    IF OLD.designation = 'CEO' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot delete CEO record';
    END IF;
END$$

DELIMITER ;