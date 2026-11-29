
import mysql.connector

# Connect Python with MySQL
con = mysql.connector.connect(
    host="localhost",
    user="root",
    password="root",
    database="student_db"
)

cur = con.cursor()

print("MySQL Database Connected Successfully!")


# 1. Add Student
def add_student():
    roll = int(input("Enter Roll Number: "))
    name = input("Enter Student Name: ")
    dept = input("Enter Department: ")
    marks = float(input("Enter Marks: "))

    sql = "INSERT INTO students VALUES (%s, %s, %s, %s)"
    values = (roll, name, dept, marks)

    cur.execute(sql, values)
    con.commit()
    print("Record Added Successfully!")


# 2. Display Students
def display_students():
    cur.execute("SELECT * FROM students")
    records = cur.fetchall()

    print("\n--- Student Records ---")
    for row in records:
        print(row)


# 3. Search Student
def search_student():
    roll = int(input("Enter Roll Number: "))
    cur.execute(
        "SELECT * FROM students WHERE roll_no=%s",
        (roll,)
    )

    record = cur.fetchone()

    if record:
        print("Record Found:", record)
    else:
        print("Record Not Found!")


# 4. Edit Student
def edit_student():
    roll = int(input("Enter Roll Number to Edit: "))

    cur.execute(
        "SELECT * FROM students WHERE roll_no=%s",
        (roll,)
    )

    if cur.fetchone():
        name = input("Enter New Name: ")
        dept = input("Enter New Department: ")
        marks = float(input("Enter New Marks: "))

        sql = """UPDATE students
                 SET name=%s, department=%s, marks=%s
                 WHERE roll_no=%s"""

        cur.execute(sql, (name, dept, marks, roll))
        con.commit()
        print("Record Updated Successfully!")
    else:
        print("Record Not Found!")


# 5. Delete Student
def delete_student():
    roll = int(input("Enter Roll Number to Delete: "))

    cur.execute(
        "DELETE FROM students WHERE roll_no=%s",
        (roll,)
    )

    con.commit()

    if cur.rowcount > 0:
        print("Record Deleted Successfully!")
    else:
        print("Record Not Found!")


# Main Menu
while True:
    print("\n===== STUDENT DATABASE MANAGEMENT =====")
    print("1. Add Student")
    print("2. Display Students")
    print("3. Search Student")
    print("4. Edit Student")
    print("5. Delete Student")
    print("6. Exit")

    choice = input("Enter Your Choice: ")

    try:
        if choice == '1':
            add_student()
        elif choice == '2':
            display_students()
        elif choice == '3':
            search_student()
        elif choice == '4':
            edit_student()
        elif choice == '5':
            delete_student()
        elif choice == '6':
            print("Program Exited!")
            break
        else:
            print("Invalid Choice!")

    except mysql.connector.Error as e:
        con.rollback()
        print("Database Error:", e)

    except ValueError:
        print("Please Enter Valid Input!")

cur.close()
con.close()
print("Database Connection Closed!")
