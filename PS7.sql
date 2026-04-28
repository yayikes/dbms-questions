create table Employee(
  emp_id INT,
  dept_id INT,
  emp_name VARCHAR(50),
  DoJ DATE,
  salary DECIMAL(10,2),
  commission DECIMAL(10,2),
  job_title VARCHAR(50)
);
CREATE TABLE job_history (
  emp_id INT,
  old_job_title VARCHAR(50),
  old_dept_id INT,
  start_date DATE,
  end_date DATE
);
DELIMITER $$

CREATE TRIGGER trg_no_salary_decrease
BEFORE UPDATE ON Employee
FOR EACH ROW
BEGIN
    IF NEW.salary < OLD.salary THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Salary cannot be decreased';
    END IF;
END$$

DELIMITER ;
DELIMITER $$

CREATE TRIGGER trg_job_change
AFTER UPDATE ON Employee
FOR EACH ROW
BEGIN
    IF OLD.job_title <> NEW.job_title THEN
        INSERT INTO job_history (
            emp_id,
            old_job_title,
            old_dept_id,
            start_date,
            end_date
        )
        VALUES (
            OLD.emp_id,
            OLD.job_title,
            OLD.dept_id,
            OLD.DoJ,
            CURDATE()
        );
    END IF;
END$$

DELIMITER ;