// Create Collection
db.createCollection("Student_Data")

// Insert Sample Data
db.Student_Data.insertMany([
{Student_ID: 1, Student_Name: "Amit", Department: "CS", Marks: 85},
{Student_ID: 2, Student_Name: "Neha", Department: "IT", Marks: 78},
{Student_ID: 3, Student_Name: "Raj", Department: "CS", Marks: 92},
{Student_ID: 4, Student_Name: "Priya", Department: "IT", Marks: 88},
{Student_ID: 5, Student_Name: "Karan", Department: "ENTC", Marks: 75},
{Student_ID: 6, Student_Name: "Sneha", Department: "CS", Marks: 95},
{Student_ID: 7, Student_Name: "Rohit", Department: "ENTC", Marks: 82},
{Student_ID: 8, Student_Name: "Pooja", Department: "IT", Marks: 91}
])

// 1. Students by Department with Average Marks
db.Student_Data.aggregate([
{
  $group: {
    _id: "$Department",
    Students: { $push: "$Student_Name" },
    Avg_Marks: { $avg: "$Marks" }
  }
}
])

// 2. Number of Students per Department
db.Student_Data.aggregate([
{
  $group: {
    _id: "$Department",
    Total_Students: { $sum: 1 }
  }
}
])

// 3. Highest Marks in Each Department (Descending Order)
db.Student_Data.aggregate([
{ $sort: { Department: 1, Marks: -1 } },
{
  $group: {
    _id: "$Department",
    Top_Student: { $first: "$Student_Name" },
    Highest_Marks: { $first: "$Marks" }
  }
},
{ $sort: { Highest_Marks: -1 } }
])

// 4. Create Index on Student_ID
db.Student_Data.createIndex({ Student_ID: 1 })

// 5. Create Compound Index on Student_Name and Department
db.Student_Data.createIndex({ Student_Name: 1, Department: 1 })

// 6. Drop Index on Student_ID
db.Student_Data.dropIndex({ Student_ID: 1 })

// 7. Drop Index on Student_Name and Department
db.Student_Data.dropIndex({ Student_Name: 1, Department: 1 })