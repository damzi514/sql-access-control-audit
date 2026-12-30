CREATE TABLE staff (id INTEGER PRIMARY KEY, name TEXT, team TEXT, active INTEGER);
CREATE TABLE grants (staff_id INTEGER, resource TEXT, PRIMARY KEY(staff_id, resource));
CREATE TABLE allowed (team TEXT, resource TEXT, PRIMARY KEY(team, resource));

INSERT INTO staff VALUES (1,'Ada','SOC',1),(2,'Ben','Finance',0),
                         (3,'Kim','Finance',1),(4,'Sam','SOC',1);
INSERT INTO grants VALUES (1,'SIEM'),(2,'Payroll'),(3,'SIEM'),(4,'SIEM'),(99,'Payroll');
INSERT INTO allowed VALUES ('SOC','SIEM'),('Finance','Payroll');
