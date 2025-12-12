# UniManage Pro - Complete Setup Guide

## 📋 Table of Contents
1. [System Requirements](#system-requirements)
2. [Pre-Installation Setup](#pre-installation-setup)
3. [Database Setup](#database-setup)
4. [Project Configuration](#project-configuration)
5. [Building the Project](#building-the-project)
6. [Deployment](#deployment)
7. [Verification](#verification)
8. [Troubleshooting](#troubleshooting)

---

## 🖥️ System Requirements

### Minimum Requirements
- **Operating System:** Windows 10/11, macOS 10.14+, or Linux
- **Java:** JDK 17 or higher
- **Memory:** 4GB RAM
- **Storage:** 500MB free space
- **Database:** MySQL 8.0 or higher
- **Application Server:** Apache Tomcat 10.x

### Recommended Requirements
- **Operating System:** Latest stable version
- **Java:** JDK 17
- **Memory:** 8GB RAM
- **Storage:** 1GB free space
- **Database:** MySQL 8.0+
- **Application Server:** Apache Tomcat 10.1.x

---

## 🔧 Pre-Installation Setup

### Step 1: Install Java JDK 17

#### On macOS:
```bash
# Using Homebrew
brew install openjdk@17

# Add to PATH
echo 'export PATH="/opt/homebrew/opt/openjdk@17/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc

# Verify installation
java -version
```

#### On Windows:
1. Download JDK 17 from [Oracle](https://www.oracle.com/java/technologies/downloads/)
2. Run the installer
3. Set JAVA_HOME environment variable
4. Add to PATH: `%JAVA_HOME%\bin`
5. Verify: `java -version`

#### On Linux:
```bash
sudo apt update
sudo apt install openjdk-17-jdk
java -version
```

### Step 2: Install MySQL

#### On macOS:
```bash
# Using Homebrew
brew install mysql

# Start MySQL
brew services start mysql

# Secure installation
mysql_secure_installation
```

#### On Windows:
1. Download MySQL Installer from [MySQL](https://dev.mysql.com/downloads/installer/)
2. Run installer and choose "Server only" or "Full"
3. Set root password during installation
4. Start MySQL service

#### On Linux:
```bash
sudo apt update
sudo apt install mysql-server
sudo systemctl start mysql
sudo mysql_secure_installation
```

### Step 3: Install Apache Tomcat 10

#### On macOS/Linux:
```bash
# Download Tomcat 10
cd ~/Downloads
wget https://dlcdn.apache.org/tomcat/tomcat-10/v10.1.20/bin/apache-tomcat-10.1.20.tar.gz

# Extract
tar -xzf apache-tomcat-10.1.20.tar.gz

# Move to /opt (or your preferred location)
sudo mv apache-tomcat-10.1.20 /opt/tomcat

# Make scripts executable
cd /opt/tomcat/bin
chmod +x *.sh
```

#### On Windows:
1. Download Tomcat 10 ZIP from [Apache Tomcat](https://tomcat.apache.org/download-10.cgi)
2. Extract to `C:\Program Files\Apache Tomcat 10`
3. Configure as Windows service (optional)

### Step 4: Install Maven (Optional)

#### On macOS:
```bash
brew install maven
mvn -version
```

#### On Windows:
1. Download from [Apache Maven](https://maven.apache.org/download.cgi)
2. Extract and add `bin` directory to PATH
3. Verify: `mvn -version`

#### On Linux:
```bash
sudo apt install maven
mvn -version
```

---

## 🗄️ Database Setup

### Step 1: Start MySQL

```bash
# macOS/Linux
mysql.server start
# or
sudo systemctl start mysql

# Windows - MySQL should auto-start as service
```

### Step 2: Login to MySQL

```bash
mysql -u root -p
# Enter your root password
```

### Step 3: Create Database

Option A: Using SQL Script
```bash
# From terminal
cd /Users/md.monowarjahansaif/Downloads/2-2/UniManage-Pro
mysql -u root -p < database/schema.sql
mysql -u root -p < database/sample_data.sql
```

Option B: Manual Execution
```sql
-- Login to MySQL
mysql -u root -p

-- Create database
source /Users/md.monowarjahansaif/Downloads/2-2/UniManage-Pro/database/schema.sql
source /Users/md.monowarjahansaif/Downloads/2-2/UniManage-Pro/database/sample_data.sql
```

### Step 4: Verify Database

```sql
USE unimanage_pro;

-- Check tables
SHOW TABLES;

-- Check sample data
SELECT COUNT(*) FROM students;
SELECT COUNT(*) FROM teachers;
SELECT COUNT(*) FROM admins;
SELECT COUNT(*) FROM courses;

-- Should see records in each table
```

---

## ⚙️ Project Configuration

### Step 1: Update Database Credentials

Edit: `src/main/java/com/unimanage/util/DatabaseUtil.java`

```java
private static final String DB_URL = "jdbc:mysql://localhost:3306/unimanage_pro?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
private static final String DB_USER = "root";
private static final String DB_PASSWORD = "YOUR_MYSQL_PASSWORD"; // ⚠️ UPDATE THIS
```

### Step 2: Verify Dependencies

Check `pom.xml` - all dependencies should be listed.

---

## 🔨 Building the Project

### Option A: Using Maven Command Line

```bash
cd /Users/md.monowarjahansaif/Downloads/2-2/UniManage-Pro

# Clean previous builds
mvn clean

# Compile and package
mvn package

# Output: target/unimanage-pro.war
```

### Option B: Using Eclipse IDE

1. **Import Project:**
   - File → Import → Maven → Existing Maven Projects
   - Browse to UniManage-Pro folder
   - Click Finish

2. **Build Project:**
   - Right-click project → Maven → Update Project
   - Project → Clean
   - Project → Build Project

3. **Export WAR:**
   - Right-click project → Export → WAR file
   - Choose destination
   - Click Finish

### Option C: Using IntelliJ IDEA

1. **Open Project:**
   - File → Open → Select UniManage-Pro folder

2. **Build:**
   - Build → Build Project
   - Or: Maven sidebar → Lifecycle → package

3. **WAR Location:**
   - `target/unimanage-pro.war`

---

## 🚀 Deployment

### Method 1: Direct WAR Deployment

```bash
# Copy WAR to Tomcat webapps
cp target/unimanage-pro.war /opt/tomcat/webapps/

# Tomcat will auto-deploy
```

### Method 2: Tomcat Manager (Web Interface)

1. Start Tomcat:
```bash
/opt/tomcat/bin/startup.sh
```

2. Access Manager:
```
http://localhost:8080/manager/html
```

3. Upload WAR file through web interface

### Method 3: IDE Deployment

#### Eclipse:
1. Right-click project → Run As → Run on Server
2. Choose Tomcat 10
3. Click Finish

#### IntelliJ:
1. Run → Edit Configurations
2. Add → Tomcat Server → Local
3. Configure Tomcat home directory
4. Add deployment artifact
5. Click Run

### Starting Tomcat

#### macOS/Linux:
```bash
# Start
/opt/tomcat/bin/startup.sh

# Check logs
tail -f /opt/tomcat/logs/catalina.out

# Stop
/opt/tomcat/bin/shutdown.sh
```

#### Windows:
```cmd
# Start
C:\Program Files\Apache Tomcat 10\bin\startup.bat

# Stop
C:\Program Files\Apache Tomcat 10\bin\shutdown.bat
```

---

## ✅ Verification

### Step 1: Check Deployment

```bash
# Check if WAR is deployed
ls -la /opt/tomcat/webapps/
# Should see unimanage-pro.war and unimanage-pro/ directory
```

### Step 2: Access Application

Open browser and navigate to:
```
http://localhost:8080/unimanage-pro
```

### Step 3: Test Login

Try logging in with default credentials:

**Student:**
- ID: `2022331004`
- Password: `Student@123`

**Teacher:**
- ID: `T001`
- Password: `Teacher@123`

**Admin:**
- Username: `admin`
- Password: `Admin@123`

### Step 4: Verify Features

- ✓ Login with different roles
- ✓ View dashboard
- ✓ Navigate to different pages
- ✓ Check database connectivity
- ✓ Test logout

---

## 🐛 Troubleshooting

### Issue 1: Database Connection Failed

**Error:** `SQLException: Access denied for user 'root'@'localhost'`

**Solution:**
```bash
# Reset MySQL password
mysql -u root -p

# In MySQL console:
ALTER USER 'root'@'localhost' IDENTIFIED BY 'new_password';
FLUSH PRIVILEGES;

# Update DatabaseUtil.java with new password
```

### Issue 2: Port 8080 Already in Use

**Error:** `Address already in use: bind`

**Solution:**
```bash
# Find process using port 8080
lsof -i :8080

# Kill the process
kill -9 <PID>

# Or change Tomcat port in server.xml
```

### Issue 3: 404 - Application Not Found

**Solution:**
1. Check WAR file is in webapps folder
2. Check Tomcat logs: `/opt/tomcat/logs/catalina.out`
3. Verify context path: `/unimanage-pro`
4. Restart Tomcat

### Issue 4: ClassNotFoundException

**Solution:**
```bash
# Rebuild project
mvn clean package

# Ensure all JARs are in WEB-INF/lib
# Redeploy WAR file
```

### Issue 5: Login Not Working

**Solution:**
1. Check database has sample data:
```sql
SELECT * FROM admins;
SELECT * FROM students LIMIT 5;
SELECT * FROM teachers LIMIT 5;
```

2. Verify passwords are hashed
3. Check console logs for errors
4. Clear browser cache

### Issue 6: Blank White Page

**Solution:**
1. Check browser console for JavaScript errors
2. Verify Tailwind CSS CDN is accessible
3. Check network tab for failed requests
4. Review server logs

---

## 📝 Post-Installation Steps

### 1. Change Default Passwords

Login as each user type and change the default password.

### 2. Configure Security

- Enable HTTPS (recommended for production)
- Update CSRF tokens
- Configure firewall rules

### 3. Backup Database

```bash
# Create backup
mysqldump -u root -p unimanage_pro > backup_$(date +%Y%m%d).sql

# Restore if needed
mysql -u root -p unimanage_pro < backup_20241207.sql
```

### 4. Monitor Logs

```bash
# Tomcat logs
tail -f /opt/tomcat/logs/catalina.out

# MySQL logs
tail -f /var/log/mysql/error.log
```

---

## 🎉 Success!

If you've reached here and can access the application, congratulations! 🎊

Your UniManage Pro system is now ready to use.

**Next Steps:**
- Explore the features
- Customize as needed
- Add real data
- Configure for production

---

## 📞 Need Help?

If you encounter issues not covered here:
1. Check the main README.md
2. Review Tomcat logs
3. Check MySQL error logs
4. Verify all configuration steps

**Happy Managing! 🚀**
