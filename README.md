# SQL-Data-Analysis-Project-Student-Performance-Attendance

Project Overview

This project explores how attendance patterns affect student performance using Structured Query Language (SQL).
Unlike typical SQL projects that rely on public Kaggle datasets, this dataset was designed and created by me to simulate a real-world school management scenario — complete with relationships between students, classes, subjects, and performance records.

🎯 Objective

To demonstrate end-to-end SQL proficiency by:

Designing and populating a relational database from scratch

Writing and optimizing queries for insight generation

Applying joins, subqueries, window functions, and aggregations

Translating raw data into data-driven academic insights

🧱 Database Structure

The database contains 3 main tables and 1 reference table:

Table Name	Description
students	Contains student demographic information (ID, gender, class, etc.)
attendance	Tracks student attendance records per subject
subjects	Contains subject details (subject_id, subject_name)
performance	Holds test/exam scores linked to each student and subject
🔍 Key Analysis Areas

📊 Attendance vs. Average Score Analysis

🎯 Top-performing students by subject and class

📅 Monthly attendance patterns

🧠 Correlation between missed classes and score drops

🏫 Class-level performance ranking

⚙️ SQL Concepts Used

Data Definition Language (DDL): Creating tables and setting primary/foreign keys

Data Manipulation Language (DML): Inserting and updating data

Joins: Inner, Left, and Self Joins

Aggregations: SUM(), AVG(), COUNT(), GROUP BY, HAVING

Subqueries & CTEs: For complex filtering and summarization

Window Functions: Ranking top-performing students

Case Statements: For grading logic and conditional outputs
Key Insights

Students with 80%+ attendance consistently performed above class average.

Some classes showed high absenteeism but stable scores, suggesting subject difficulty bias.

Male and female students showed similar mean performance, but attendance habits varied slightly across subjects.

🧰 Tools & Environment

Category	Tool

Database	MySQL

Interface	MySQL Workbench 

Skills Highlighted	Database design, Query writing, Data analysis

🧠 Lessons Learned

Crafting your own dataset helps you think like a data engineer and analyst simultaneously.

Real-world datasets are often imperfect, and designing one makes you more aware of relational dependencies.

SQL isn’t just for querying — it’s a storytelling tool when used for insight generation.

