#!/bin/bash
list_users() {
echo "Listing users..."
cut -d : -f1 /etc/passwd
}
echo "=============================="
echo " Linux User Management system "
echo "=============================="
echo "1. Create User"
echo "2. Delete User"
echo "3. list Users"
echo "4. Exit"
echo
read -p "Enter your choice: " choice
echo "You selected option: $choice"
case $choice in
1)
read -p "Enter username: " username
sudo useradd "$username"
echo "$(date) - User $username created" >> user-management.log
echo "User $username created" ;;

2)
read -p "Enter username: " username
sudo userdel "$username"
echo "$(date) - User $username deleted" >> user-management.log
echo "User $username deleted" ;;

3) list_users ;;
4) echo "Exiting..."
exit 0
;;
*) echo "Invalid choice";;
esac
