#!/bin/bash

echo "=============================================="
echo "   MySQL Password Recovery Helper"
echo "=============================================="
echo ""
echo "Let's try a few common scenarios..."
echo ""

# Try 1: No password
echo "🔍 Trying: No password..."
mysql -u root -e "SELECT 1" 2>/dev/null
if [ $? -eq 0 ]; then
    echo "✅ SUCCESS! Your MySQL root has NO password!"
    echo ""
    echo "You can connect with: mysql -u root"
    exit 0
fi

# Try 2: Empty password
echo "🔍 Trying: Empty password..."
mysql -u root -p"" -e "SELECT 1" 2>/dev/null
if [ $? -eq 0 ]; then
    echo "✅ SUCCESS! Your MySQL root password is empty!"
    echo ""
    echo "You can connect with: mysql -u root -p (then press Enter)"
    exit 0
fi

# Try 3: Common default passwords
for pwd in "root" "password" "admin" "mysql" "toor" "123456"; do
    echo "🔍 Trying: $pwd..."
    mysql -u root -p"$pwd" -e "SELECT 1" 2>/dev/null
    if [ $? -eq 0 ]; then
        echo "✅ SUCCESS! Your MySQL root password is: $pwd"
        exit 0
    fi
done

echo ""
echo "❌ None of the common passwords worked."
echo ""
echo "=============================================="
echo "📝 Here's how to reset MySQL password:"
echo "=============================================="
echo ""
echo "Option 1: Reset Password (Recommended)"
echo "--------------------------------------"
echo "Run these commands:"
echo ""
echo "1. Stop MySQL:"
echo "   brew services stop mysql"
echo ""
echo "2. Start MySQL in safe mode:"
echo "   mysqld_safe --skip-grant-tables &"
echo ""
echo "3. In a new terminal, connect and reset:"
echo "   mysql -u root"
echo "   FLUSH PRIVILEGES;"
echo "   ALTER USER 'root'@'localhost' IDENTIFIED BY 'newpassword';"
echo "   FLUSH PRIVILEGES;"
echo "   exit"
echo ""
echo "4. Stop safe mode (kill the process) and restart normally:"
echo "   brew services start mysql"
echo ""
echo "Option 2: Reinstall MySQL (Clean slate)"
echo "---------------------------------------"
echo "   brew services stop mysql"
echo "   brew uninstall mysql"
echo "   brew install mysql"
echo "   brew services start mysql"
echo ""
echo "Option 3: Use a simpler alternative"
echo "-----------------------------------"
echo "I can set up the project without MySQL authentication."
echo "We can use SQLite or H2 database instead."
echo ""
