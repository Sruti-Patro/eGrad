# eGrad
I am creating a full stack academic management system that supports multi-subject quizzes, user roles, and secure database operations. It uses XAMPP (Apache + MySQL) as the local development environment.

## 🚀 Features 

* Multi-subject quiz support
* Secure login & session handling
* JSP/Servlet-based backend
* MySQL database
* Apache + Tomcat integration
<!-- * Questions table with updated column `correct_option` -->
<!-- * User management (students, admins, faculty) -->

## 🏗️ Tech Stack

* **Frontend:** HTML, CSS, JavaScript
* **Backend:** JSP/Servlet
* **Server:** Apache, Tomcat
* **Database:** MySQL (via XAMPP)

## 🗄️ Database Structure
### **users** table

```

| Column            | Type        | Description                     |
|-------------------|-------------|---------------------------------|
| sic               | VARCHAR     | Student identification code     |
| name              | VARCHAR     | Full name                       |
| password          | VARCHAR     | User password (plain/hashed)    |
| email             | VARCHAR     | Email address                   |
| age               | INT         | Age of the user                 |
| gender            | VARCHAR     | Gender                          |
| college_address   | VARCHAR     | Address of the college          |
| branch            | VARCHAR     | Branch/department               |
| skills            | VARCHAR     | Skills listed by the user       |

```

### **questions** table (updated)

```

| Column          | Type         | Description                |
|------------------|--------------|----------------------------|
| id               | INT (PK)      | Question ID               |
| subject          | VARCHAR       | Subject name              |
| question_text    | TEXT          | The question              |
| option_a         | VARCHAR       | Option A                  |
| option_b         | VARCHAR       | Option B                  |
| option_c         | VARCHAR       | Option C                  |
| option_d         | VARCHAR       | Option D                  |
| correct_option   | VARCHAR       | Correct answer option     |

```

## ⚙️ Installation (Fresh Setup)
This project runs **directly inside XAMPP → Tomcat** and uses **MySQL** for storing quiz data.

### **1. Install XAMPP (Required)**
XAMPP provides the 3 things your project needs:
- **Apache** → To serve HTML/JSP pages
- **MySQL** → To store quiz questions & users
- **Tomcat** → To run JSP/Servlets inside XAMPP

Steps:
1. Download XAMPP from Apache Friends
2. Install it
3. Open XAMPP Control Panel
4. Start: **Apache**, **MySQL**, **Tomcat**

---

### **2. Setting Up MySQL (Very Simple)**
Your project already contains **dbConnection.jsp**, so no external SQL file required.

Just follow these steps:
1. Open **phpMyAdmin** → `http://localhost/phpmyadmin`
2. Create a database named **egrad** (or the name used inside your dbConnection.jsp)
3. Create a `questions` and a `users` table as mentioned in the database structure.
4. Insert your quiz questions manually or using SQL insert queries.

> 🔹 You do **not** need to change ports or edit context.xml/web.xml unless *you yourself change MySQL port*.

---

### **3. Configure Tomcat (No WAR file needed)**
Since your folder is already inside:
> C:/xampp/tomcat/webapps/ROOT/egrad/

Tomcat will automatically detect and run your project.

If your folder isn't inside **webapps**, then:
1. Copy your entire eGRAD folder into:
> C:/xampp/tomcat/webapps/ROOT/

2. Restart **Tomcat** from XAMPP.

That's it — Tomcat will load JSP files directly.



## ▶️ Running the Project
1. Start **Apache**, **MySQL**, **Tomcat** from XAMPP
2. Open browser: `http://localhost:8080/egrad` (folder name must match and also the port must match to that of the tomcat stated port mentioned in the XAMPP conteol panel)
3. Website will show up

## 🧪 Current Usage
<!-- - Admin can add/edit/delete questions -->
- Users can attempt quizzes
<!-- - Results are stored in database -->

## 🛠️ Troubleshooting
### MySQL not starting?
- Check if port is busy
- Update MySQL port and reflect in DB configs

### Java errors on run?
- Check JDK path in environment variables
- Ensure `java --version` works

## 📜 Author
Sruti Patro

## 📧 Contact
For any issues or contributions, create a pull request or raise an issue in repository.
