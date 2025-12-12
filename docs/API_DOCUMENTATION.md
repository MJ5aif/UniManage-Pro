# UniManage Pro - API Documentation

## Overview

This document describes the servlet endpoints and their functionality in UniManage Pro.

---

## Authentication Endpoints

### POST /login
Login to the system

**Parameters:**
- `userType` (required): student | teacher | admin
- `username` (required): User ID or username
- `password` (required): User password

**Success Response:**
- Redirects to appropriate dashboard based on user type
- Creates session with user information

**Error Response:**
- Redirects back to login with error message

**Example:**
```
POST /unimanage-pro/login
userType=student&username=2022331004&password=Student@123
```

---

### GET/POST /logout
Logout from the system

**Parameters:** None

**Response:**
- Invalidates session
- Redirects to login page with success message

---

## Protected Routes

All routes under `/student/*`, `/teacher/*`, and `/admin/*` are protected by the AuthenticationFilter and require valid session.

---

## Student Endpoints

### GET /student/dashboard.jsp
Display student dashboard

**Access:** Students only

**Response:**
- Dashboard with statistics
- Enrolled courses
- Recent announcements

---

### GET /student/courses.jsp
View enrolled courses

**Access:** Students only

**Response:**
- List of enrolled courses
- Course details and credits

---

### GET /student/grades.jsp
View grades

**Access:** Students only

**Response:**
- Grades for all courses
- CGPA calculation
- Individual course performance

---

### GET /student/attendance.jsp
View attendance

**Access:** Students only

**Response:**
- Attendance records per course
- Attendance percentage
- Date-wise breakdown

---

## Teacher Endpoints

### GET /teacher/dashboard.jsp
Display teacher dashboard

**Access:** Teachers only

**Response:**
- Dashboard with statistics
- Assigned courses
- Recent activity

---

### GET /teacher/my-courses.jsp
View assigned courses

**Access:** Teachers only

**Response:**
- List of assigned courses
- Student count per course
- Course details

---

### GET /teacher/mark-attendance.jsp
Mark student attendance

**Access:** Teachers only

**Parameters:**
- `courseId`: Course to mark attendance for

**Response:**
- List of enrolled students
- Attendance marking interface

---

### POST /teacher/submit-attendance
Submit attendance records

**Access:** Teachers only

**Parameters:**
- `enrollmentId`: Array of enrollment IDs
- `status`: Array of attendance status
- `date`: Attendance date

**Response:**
- Success/error message
- Redirects to attendance page

---

### GET /teacher/submit-grades.jsp
Submit grades

**Access:** Teachers only

**Parameters:**
- `courseId`: Course to submit grades for

**Response:**
- List of enrolled students
- Grade entry form

---

### POST /teacher/save-grades
Save grade records

**Access:** Teachers only

**Parameters:**
- `enrollmentId`: Array of enrollment IDs
- `midterm`: Array of midterm marks
- `final`: Array of final marks
- `assignment`: Array of assignment marks
- `attendance`: Array of attendance marks

**Response:**
- Success/error message
- Calculates letter grade and GPA

---

## Admin Endpoints

### GET /admin/dashboard.jsp
Display admin dashboard

**Access:** Admins only

**Response:**
- System statistics
- Recent activities
- Quick actions

---

### GET /admin/manage-students.jsp
Manage students

**Access:** Admins only

**Response:**
- List of all students
- Add/Edit/Delete options

---

### POST /admin/add-student
Add new student

**Access:** Admins only

**Parameters:**
- `studentId`: Student ID
- `email`: Email address
- `fullName`: Full name
- `password`: Password
- `semester`: Current semester

**Response:**
- Success/error message
- Redirects to student list

---

### POST /admin/update-student
Update student information

**Access:** Admins only

**Parameters:**
- `id`: Student database ID
- Other student fields to update

**Response:**
- Success/error message

---

### POST /admin/delete-student
Deactivate student

**Access:** Admins only

**Parameters:**
- `id`: Student database ID

**Response:**
- Success/error message

---

### GET /admin/manage-teachers.jsp
Manage teachers

**Access:** Admins only

**Response:**
- List of all teachers
- Add/Edit/Delete options

---

### GET /admin/manage-courses.jsp
Manage courses

**Access:** Admins only

**Response:**
- List of all courses
- Add/Edit/Delete options

---

### POST /admin/add-course
Add new course

**Access:** Admins only

**Parameters:**
- `courseCode`: Course code
- `courseName`: Course name
- `credits`: Credit hours
- `semester`: Semester number
- `department`: Department

**Response:**
- Success/error message

---

### GET /admin/assign-courses.jsp
Assign courses to teachers

**Access:** Admins only

**Response:**
- Course-teacher assignment interface

---

### POST /admin/create-assignment
Create course assignment

**Access:** Admins only

**Parameters:**
- `teacherId`: Teacher ID
- `courseId`: Course ID
- `academicYear`: Academic year
- `section`: Section

**Response:**
- Success/error message

---

## Session Management

### Session Attributes

**Set after successful login:**
- `userId`: Database ID of the user
- `userType`: student | teacher | admin
- `userName`: Full name of the user
- `userEmail`: Email address
- `csrfToken`: CSRF protection token

### Session Timeout

Default: 30 minutes of inactivity

Configured in `web.xml`:
```xml
<session-config>
    <session-timeout>30</session-timeout>
</session-config>
```

---

## Security

### Authentication
- All protected routes require valid session
- Session validated by AuthenticationFilter

### Authorization
- Role-based access control
- Users can only access their designated portal

### Password Security
- BCrypt hashing with salt
- Minimum 8 characters required
- Must contain uppercase, lowercase, digit, and special character

### SQL Injection Prevention
- All database queries use PreparedStatement
- Input validation before processing

### XSS Protection
- Input sanitization
- Output encoding in JSP pages

---

## Error Handling

### HTTP Error Codes

**404 - Not Found**
- Custom error page at `/error/404.jsp`

**500 - Internal Server Error**
- Custom error page at `/error/500.jsp`

**403 - Forbidden**
- Redirects to login with error message

---

## Data Formats

### Date Format
ISO 8601: `yyyy-MM-dd`

Example: `2024-12-07`

### Time Format
24-hour: `HH:mm:ss`

Example: `14:30:00`

### Grade Format
Letter grades: A+, A, A-, B+, B, B-, C+, C, D, F
GPA: 0.00 - 4.00

### Status Values

**Enrollment Status:**
- `enrolled`
- `completed`
- `dropped`
- `failed`

**Attendance Status:**
- `present`
- `absent`
- `late`
- `excused`

---

## Database Connection

### Connection Pooling
- HikariCP used for connection pooling
- Maximum pool size: 10
- Minimum idle: 5
- Connection timeout: 30 seconds

### Configuration
Located in `DatabaseUtil.java`

---

## Response Formats

### Success Response
```
Redirects to appropriate page with success message
```

### Error Response
```
Redirects to form with error message in request attribute
```

---

## Best Practices

1. Always validate input on server-side
2. Use HTTPS in production
3. Implement CSRF protection for state-changing operations
4. Log all critical operations
5. Regular database backups
6. Monitor application logs

---

## Version Information

- **API Version:** 1.0
- **Last Updated:** December 2024
- **Compatibility:** Java 17+, Jakarta EE 6.0

---
