CREATE TABLE performance_reviews (
    review_id INT PRIMARY KEY,
    employee_id INT,
    review_date DATE,
    performance_score INT,
    comments VARCHAR(255),
    FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id)
);