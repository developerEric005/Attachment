import mysql.connector

connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="Wangombe005@",
    database="CourtCaseManagement"
)

cursor = connection.cursor()

cursor.execute("""
DELETE FROM Cases
WHERE CaseNumber='JR/2026/008'
""")

connection.commit()

print("Case deleted successfully.")

cursor.close()
connection.close()