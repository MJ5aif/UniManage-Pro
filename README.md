# UniManage Pro - Advanced University Management System

![UniManage Pro](https://img.shields.io/badge/version-1.0.0-blue)
![Java](https://img.shields.io/badge/Java-17-orange)
![Jakarta EE](https://img.shields.io/badge/Jakarta%20EE-6.0-green)
![MySQL](https://img.shields.io/badge/MySQL-8.0-blue)

## 📋 Overview

UniManage Pro is a comprehensive, secure, and feature-rich university management system built with modern web technologies. It provides separate portals for Students, Teachers, and Administrators with role-based access control and enhanced security features.

### Key Features

✨ **For Students:**
- View enrolled courses and schedule
- Check grades and CGPA
- Track attendance records
- Update profile information
- View announcements

✨ **For Teachers:**
- View assigned courses
- Mark student attendance
- Submit and update grades
- Post course-specific announcements
- View enrolled students

✨ **For Administrators:**
- Manage students, teachers, and courses
- Assign teachers to courses
- Generate reports and statistics
- System-wide announcements
- User management

### Technical Highlights

- 🔒 **Security First:** BCrypt password hashing, SQL injection prevention, XSS protection
- 💾 **Database:** MySQL with connection pooling (HikariCP)
- 🎨 **Modern UI:** Responsive design with Tailwind CSS
- 🏗️ **Architecture:** Clean MVC architecture with DAO pattern
- ⚡ **Performance:** Optimized database queries and connection pooling

---

## 🚀 Getting Started

### Prerequisites

- Java Development Kit (JDK) 17 or higher
- Apache Tomcat 10.x or higher
- MySQL 8.0 or higher
- Maven 3.6 or higher (optional, for building)

### Installation Steps

#### 1. Clone or Download the Project

```bash
cd /Users/md.monowarjahansaif/Downloads/2-2/UniManage-Pro
```

#### 2. Set Up the Database

```bash
# Login to MySQL
mysql -u root -p

# Create the database and tables
mysql -u root -p < database/schema.sql

# Insert sample data
mysql -u root -p < database/sample_data.sql
```

**Important:** Update your MySQL password in:
- `src/main/java/com/unimanage/util/DatabaseUtil.java`

```java
private static final String DB_PASSWORD = "YOUR_MYSQL_PASSWORD";
```

#### 3. Build the Project

**Option A: Using Maven**
```bash
mvn clean package
```

The WAR file will be generated in `target/unimanage-pro.war`

**Option B: Using IDE (Eclipse/IntelliJ)**
- Import as Maven project
- Build using IDE's build tools

#### 4. Deploy to Tomcat

**Option A: Copy WAR file**
```bash
cp target/unimanage-pro.war /path/to/tomcat/webapps/
```

**Option B: IDE Deployment**
- Configure Tomcat server in your IDE
- Deploy the project directly

#### 5. Start the Application

```bash
# Start Tomcat
cd /path/to/tomcat/bin
./catalina.sh run   # or startup.sh for background

# Or on Windows
catalina.bat run
```

#### 6. Access the Application

Open your browser and navigate to:
```
http://localhost:8080/unimanage-pro
```

---

## 👥 Default Login Credentials

### Student Account
- **Username:** `2022331004`
- **Password:** `Student@123`

### Teacher Account
- **Username:** `T001`
- **Password:** `Teacher@123`

### Admin Account
- **Username:** `admin`
- **Password:** `Admin@123`

⚠️ **Security Note:** Please change these default passwords after first login!

---

## 📁 Project Structure

```
UniManage-Pro/
├── src/
│   └── main/
│       ├── java/com/unimanage/
│       │   ├── model/          # Entity/POJO classes
│       │   ├── dao/            # Data Access Objects
│       │   ├── servlet/        # Servlet controllers
│       │   ├── filter/         # Security filters
│       │   └── util/           # Utility classes
│       └── webapp/
│           ├── WEB-INF/
│           │   └── web.xml     # Web application config
│           ├── admin/          # Admin portal JSPs
│           ├── teacher/        # Teacher portal JSPs
│           ├── student/        # Student portal JSPs
│           ├── css/            # Stylesheets
│           ├── js/             # JavaScript files
│           └── index.jsp       # Login page
├── database/
│   ├── schema.sql             # Database schema
│   └── sample_data.sql        # Sample data
├── docs/                      # Documentation
├── pom.xml                    # Maven configuration
└── README.md                  # This file
```

---

## 🗄️ Database Schema

### Core Tables

1. **students** - Student information and credentials
2. **teachers** - Teacher information and credentials
3. **admins** - Administrator accounts
4. **courses** - Course catalog
5. **enrollments** - Student-course registrations
6. **course_assignments** - Teacher-course assignments
7. **grades** - Student grades
8. **attendance** - Attendance records
9. **announcements** - System announcements
10. **activity_logs** - Audit trail

### Key Relationships

- Students → Enrollments → Courses
- Teachers → Course Assignments → Courses
- Enrollments → Grades
- Enrollments → Attendance

---

## 🔧 Configuration

### Database Configuration

Edit `src/main/java/com/unimanage/util/DatabaseUtil.java`:

```java
private static final String DB_URL = "jdbc:mysql://localhost:3306/unimanage_pro";
private static final String DB_USER = "root";
private static final String DB_PASSWORD = "your_password";
```

### Server Configuration

Edit `src/main/webapp/WEB-INF/web.xml`:

- Session timeout (default: 30 minutes)
- Error pages
- Security constraints

---

## 🛡️ Security Features

1. **Password Security**
   - BCrypt hashing with salt
   - Strong password validation
   - Password strength indicator

2. **Authentication & Authorization**
   - Session-based authentication
   - Role-based access control (RBAC)
   - Authentication filter for protected routes

3. **Input Validation**
   - Server-side validation
   - SQL injection prevention
   - XSS protection
   - CSRF tokens (ready to implement)

4. **Database Security**
   - Prepared statements
   - Connection pooling
   - Transaction management

---

## 📊 Features by Role

### Student Portal
- Dashboard with statistics
- View enrolled courses
- Check grades and CGPA
- View attendance records
- Update profile
- View announcements

### Teacher Portal
- Dashboard with course overview
- View assigned courses
- Mark attendance
- Submit/update grades
- View enrolled students
- Post announcements

### Admin Portal
- System dashboard
- Manage students
- Manage teachers
- Manage courses
- Assign teachers to courses
- Generate reports
- System-wide announcements

---

## 🧪 Testing

### Manual Testing

1. **Login Testing**
   - Test all three user types
   - Test invalid credentials
   - Test session management

2. **Functional Testing**
   - Test CRUD operations
   - Test data validation
   - Test error handling

3. **Security Testing**
   - Test unauthorized access
   - Test SQL injection attempts
   - Test XSS attempts

---

## 🐛 Troubleshooting

### Common Issues

**Issue:** Database connection failed
**Solution:** 
- Check MySQL is running
- Verify credentials in DatabaseUtil.java
- Ensure database exists

**Issue:** 404 Error on deployment
**Solution:**
- Check context path in URL
- Verify WAR file is deployed
- Check Tomcat logs

**Issue:** Login not working
**Solution:**
- Verify database has sample data
- Check password hashing
- Clear browser cache/cookies

**Issue:** ClassNotFoundException
**Solution:**
- Ensure all dependencies in pom.xml
- Rebuild project
- Check Tomcat lib folder

---

## 📈 Future Enhancements

- [ ] Email notifications
- [ ] SMS alerts
- [ ] Online payment integration
- [ ] Document upload/download
- [ ] Chat functionality
- [ ] Mobile application
- [ ] REST API
- [ ] Report generation (PDF/Excel)
- [ ] Multi-language support
- [ ] Dark mode toggle

---

## 🤝 Contributing

This is a demonstration project. For educational purposes:

1. Fork the repository
2. Create your feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

---

## 📝 License

This project is for educational purposes. Feel free to use and modify.

---

## 👨‍💻 Developer

**Project:** UniManage Pro  
**Version:** 1.0.0  
**Date:** December 2024  
**Technology Stack:** Java, Jakarta EE, MySQL, Tailwind CSS

---

## 📞 Support

For issues or questions:
- Check the troubleshooting section
- Review database logs
- Check Tomcat logs in `logs/catalina.out`

---

## 🎓 Acknowledgments

Built as an improved version of a university management system, incorporating:
- Modern design patterns
- Enhanced security features
- Professional UI/UX
- Comprehensive documentation
- Production-ready code structure

---

**Happy Coding! 🚀**
