/*
 * Create a new table called persons with columns
 * id, person_name, bith_date, and phone
 */

CREATE TABLE company_db.persons (
	id INT NOT NULL,
	person_name VARCHAR(50) NOT NULL,
	birth_date  DATE,
	phone 		VARCHAR(15) NOT NULL,
	CONSTRAINT pk_persons PRIMARY KEY (id)
);

SELECT * FROM company_db.persons 

