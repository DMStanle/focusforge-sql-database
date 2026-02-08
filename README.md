# FocusForge Task & Time Tracking Database

This project demonstrates relational database design using MySQL.  
It models a simple productivity system that tracks users, projects, tasks, and time spent working on each task.

The database showcases:
- Normalized relational schema
- Primary and foreign key relationships
- Sample data insertion
- JOIN queries
- Aggregate functions (SUM, COUNT, GROUP BY)
- Basic CRUD operations (Create, Read, Update, Delete)
- Views for reporting

---

## Instructions for Build and Use

(https://www.youtube.com/watch?v=sjLmfG4datw)

### Steps to build and/or run the software:

1. Install MySQL Server and MySQL Workbench
2. Open MySQL Workbench
3. Open the file `focusforge.sql`
4. Click the lightning bolt to run the entire script

The script automatically:
- Creates the database
- Creates tables
- Inserts sample data
- Runs demonstration queries

---

## Instructions for using the software:

1. Run the script to initialize the database
2. Execute SELECT queries to view tables and data
3. Modify or add your own INSERT, UPDATE, DELETE, or JOIN queries
4. Use the `task_summary` view to see total time spent per task

---

## Development Environment

To recreate the development environment, you need the following software:

* MySQL Server 8.x
* MySQL Workbench 8.x
* GitHub (for version control)

---

## Useful Websites to Learn More

These resources were helpful while learning SQL and relational databases:

* https://dev.mysql.com/doc/
* https://www.w3schools.com/sql/
* https://sqlbolt.com/

---

## Future Work

The following improvements could be added in the future:

*  Add stored procedures for common reports
*  Add triggers for automatic logging
*  Create a simple web or Java frontend that connects to the database
*  Add more advanced analytics queries
*  Implement user authentication tables
