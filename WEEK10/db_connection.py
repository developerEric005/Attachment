import mysql.connector

connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="Wangombe005@",
    database="CourtCaseManagement"
)

if connection.is_connected():
    print("Successfully connected to CourtCaseManagement database.")

connection.close()