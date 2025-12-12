#!/bin/bash

# UniManage Pro - Database Setup Script
# This script sets up the MySQL database for UniManage Pro

echo "======================================"
echo "UniManage Pro - Database Setup"
echo "======================================"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if MySQL is installed
if ! command -v mysql &> /dev/null; then
    echo -e "${RED}Error: MySQL is not installed${NC}"
    echo "Please install MySQL first"
    exit 1
fi

echo -e "${GREEN}MySQL found!${NC}"
echo ""

# Get MySQL credentials
echo "Please enter your MySQL root password:"
read -s MYSQL_PASSWORD
echo ""

# Test MySQL connection
mysql -u root -p"$MYSQL_PASSWORD" -e "SELECT 1" &> /dev/null
if [ $? -ne 0 ]; then
    echo -e "${RED}Error: Failed to connect to MySQL${NC}"
    echo "Please check your password and try again"
    exit 1
fi

echo -e "${GREEN}MySQL connection successful!${NC}"
echo ""

# Get script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Check if schema file exists
SCHEMA_FILE="$SCRIPT_DIR/schema.sql"
if [ ! -f "$SCHEMA_FILE" ]; then
    echo -e "${RED}Error: schema.sql not found${NC}"
    echo "Expected location: $SCHEMA_FILE"
    exit 1
fi

# Check if sample data file exists
DATA_FILE="$SCRIPT_DIR/sample_data.sql"
if [ ! -f "$DATA_FILE" ]; then
    echo -e "${RED}Error: sample_data.sql not found${NC}"
    echo "Expected location: $DATA_FILE"
    exit 1
fi

echo -e "${YELLOW}Creating database schema...${NC}"
mysql -u root -p"$MYSQL_PASSWORD" < "$SCHEMA_FILE"
if [ $? -ne 0 ]; then
    echo -e "${RED}Error: Failed to create schema${NC}"
    exit 1
fi

echo -e "${GREEN}Schema created successfully!${NC}"
echo ""

echo -e "${YELLOW}Inserting sample data...${NC}"
mysql -u root -p"$MYSQL_PASSWORD" < "$DATA_FILE"
if [ $? -ne 0 ]; then
    echo -e "${RED}Error: Failed to insert sample data${NC}"
    exit 1
fi

echo -e "${GREEN}Sample data inserted successfully!${NC}"
echo ""

# Verify installation
echo -e "${YELLOW}Verifying installation...${NC}"
RESULT=$(mysql -u root -p"$MYSQL_PASSWORD" -D unimanage_pro -e "SELECT COUNT(*) FROM students" -s -N)
echo "Students: $RESULT"

RESULT=$(mysql -u root -p"$MYSQL_PASSWORD" -D unimanage_pro -e "SELECT COUNT(*) FROM teachers" -s -N)
echo "Teachers: $RESULT"

RESULT=$(mysql -u root -p"$MYSQL_PASSWORD" -D unimanage_pro -e "SELECT COUNT(*) FROM admins" -s -N)
echo "Admins: $RESULT"

RESULT=$(mysql -u root -p"$MYSQL_PASSWORD" -D unimanage_pro -e "SELECT COUNT(*) FROM courses" -s -N)
echo "Courses: $RESULT"

echo ""
echo -e "${GREEN}======================================"
echo "Database setup completed successfully!"
echo "======================================${NC}"
echo ""
echo "Default Login Credentials:"
echo "-------------------------"
echo "Student:  2022331004 / Student@123"
echo "Teacher:  T001 / Teacher@123"
echo "Admin:    admin / Admin@123"
echo ""
echo "Next steps:"
echo "1. Update database password in DatabaseUtil.java"
echo "2. Build the project: mvn clean package"
echo "3. Deploy to Tomcat"
echo "4. Access: http://localhost:8080/unimanage-pro"
echo ""
