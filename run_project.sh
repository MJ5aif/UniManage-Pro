#!/bin/bash

# UniManage Pro - Automated Setup and Run Script
# This script will set up the database, build the project, and provide instructions to run it

echo "=============================================="
echo "   UniManage Pro - Project Setup & Run"
echo "=============================================="
echo ""

PROJECT_DIR="/Users/md.monowarjahansaif/Downloads/2-2/UniManage-Pro"
cd "$PROJECT_DIR"

# Step 1: Database Setup
echo "📦 Step 1: Database Setup"
echo "----------------------------------------"
read -p "Do you want to set up the database? (y/n): " setup_db

if [ "$setup_db" = "y" ] || [ "$setup_db" = "Y" ]; then
    echo ""
    echo "Please enter your MySQL credentials:"
    read -p "MySQL Username [root]: " mysql_user
    mysql_user=${mysql_user:-root}
    
    read -sp "MySQL Password: " mysql_pass
    echo ""
    echo ""
    
    echo "Creating database and tables..."
    mysql -u "$mysql_user" -p"$mysql_pass" < database/schema.sql 2>&1
    
    if [ $? -eq 0 ]; then
        echo "✅ Database schema created successfully!"
        echo ""
        read -p "Do you want to load sample data? (y/n): " load_sample
        
        if [ "$load_sample" = "y" ] || [ "$load_sample" = "Y" ]; then
            mysql -u "$mysql_user" -p"$mysql_pass" < database/sample_data.sql 2>&1
            if [ $? -eq 0 ]; then
                echo "✅ Sample data loaded successfully!"
            else
                echo "⚠️  Error loading sample data"
            fi
        fi
    else
        echo "❌ Error creating database schema"
        echo "Please check your MySQL credentials and try again"
        exit 1
    fi
    
    # Update DatabaseUtil with password
    echo ""
    echo "📝 Updating database configuration..."
    DB_UTIL_FILE="src/main/java/com/unimanage/util/DatabaseUtil.java"
    
    # Escape special characters in password for sed
    escaped_pass=$(echo "$mysql_pass" | sed 's/[&/\]/\\&/g')
    
    # Update the password in DatabaseUtil.java
    sed -i.bak "s/private static final String DB_PASSWORD = \".*\";/private static final String DB_PASSWORD = \"$escaped_pass\";/" "$DB_UTIL_FILE"
    
    if [ $? -eq 0 ]; then
        echo "✅ Database configuration updated!"
        rm "${DB_UTIL_FILE}.bak" 2>/dev/null
    else
        echo "⚠️  Could not update configuration automatically"
        echo "Please manually update the password in: $DB_UTIL_FILE"
    fi
fi

echo ""
echo "=============================================="
echo "📦 Step 2: Building the Project"
echo "=============================================="
echo ""

mvn clean package

if [ $? -eq 0 ]; then
    echo ""
    echo "=============================================="
    echo "✅ BUILD SUCCESSFUL!"
    echo "=============================================="
    echo ""
    echo "📦 WAR file created at: target/unimanage-pro.war"
    echo ""
    echo "=============================================="
    echo "🚀 Step 3: Deploy and Run"
    echo "=============================================="
    echo ""
    echo "Option 1: Deploy to Tomcat"
    echo "-------------------------"
    echo "1. Copy the WAR file to Tomcat webapps:"
    echo "   cp target/unimanage-pro.war /path/to/tomcat/webapps/"
    echo ""
    echo "2. Start Tomcat:"
    echo "   /path/to/tomcat/bin/startup.sh"
    echo ""
    echo "3. Access the application:"
    echo "   http://localhost:8080/unimanage-pro"
    echo ""
    echo "Option 2: Run with Maven Tomcat Plugin"
    echo "--------------------------------------"
    echo "Run: mvn tomcat7:run"
    echo "Then access: http://localhost:8080/unimanage-pro"
    echo ""
    echo "=============================================="
    echo "🎓 Demo Login Credentials"
    echo "=============================================="
    echo ""
    echo "Student:"
    echo "  ID: 2022331004"
    echo "  Password: Student@123"
    echo ""
    echo "Teacher:"
    echo "  ID: T001"
    echo "  Password: Teacher@123"
    echo ""
    echo "Admin:"
    echo "  Username: admin"
    echo "  Password: Admin@123"
    echo ""
    echo "=============================================="
    echo "✨ Setup Complete! Your project is ready!"
    echo "=============================================="
else
    echo ""
    echo "❌ BUILD FAILED!"
    echo "Please check the error messages above and fix any issues."
    exit 1
fi
