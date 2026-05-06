import mysql.connector

# Connect to MySQL Database
con = mysql.connector.connect(
    host="localhost",
    user="root",
    password="your_password",   # 🔹 Replace with your MySQL password
    database="collegeDB"
)

cursor = con.cursor()

# Function to Add Record
def add_student():
    rollno = int(input("Enter Roll No: "))
    name = input("Enter Name: ")
    age = int(input("Enter Age: "))
    dept = input("Enter Department: ")
    query = "INSERT INTO students (rollno, name, age, department) VALUES (%s, %s, %s, %s)"
    values = (rollno, name, age, dept)
    cursor.execute(query, values)
    con.commit()
    print("✅ Student record added successfully!")

# Function to Display Records
def show_students():
    cursor.execute("SELECT * FROM students")
    data = cursor.fetchall()
    print("\nRollNo\tName\tAge\tDepartment")
    print("-" * 40)
    for row in data:
        print(f"{row[0]}\t{row[1]}\t{row[2]}\t{row[3]}")
    print("-" * 40)

# Function to Update Record
def update_student():
    rollno = int(input("Enter Roll No to Update: "))
    new_age = int(input("Enter New Age: "))
    query = "UPDATE students SET age = %s WHERE rollno = %s"
    cursor.execute(query, (new_age, rollno))
    con.commit()
    print("✅ Record updated successfully!")

# Function to Delete Record
def delete_student():
    rollno = int(input("Enter Roll No to Delete: "))
    query = "DELETE FROM students WHERE rollno = %s"
    cursor.execute(query, (rollno,))
    con.commit()
    print("🗑️ Record deleted successfully!")

# Menu
while True:
    print("\n====== STUDENT DATABASE MENU ======")
    print("1. Add Student")
    print("2. Show Students")
    print("3. Update Student")
    print("4. Delete Student")
    print("5. Exit")
    choice = int(input("Enter your choice: "))

    if choice == 1:
        add_student()
    elif choice == 2:
        show_students()
    elif choice == 3:
        update_student()
    elif choice == 4:
        delete_student()
    elif choice == 5:
        print("👋 Exiting... Goodbye!")
        break
    else:
        print("⚠️ Invalid choice! Try again.")

# Close connection
cursor.close()
con.close()







#CREATE DATABASE collegeDB;
#USE collegeDB;

#CREATE TABLE students (
#    rollno INT PRIMARY KEY,
#    name VARCHAR(50),
#    age INT,
#    department VARCHAR(50)
#);
