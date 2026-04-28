// 1. Create Collection & Insert 10 Documents
db.Student.insertMany([
{ Roll_No: "A1", Name: "Rahul", Class: "SE", Marks: 65, Address: "Pune", Enrolled_Courses: ["DBMS", "TOC"] },
{ Roll_No: "A2", Name: "Sneha", Class: "TE", Marks: 78, Address: "Mumbai", Enrolled_Courses: ["CN", "DBMS"] },
{ Roll_No: "A3", Name: "Amit", Class: "BE", Marks: 45, Address: "Nashik", Enrolled_Courses: ["TOC", "OS"] },
{ Roll_No: "A4", Name: "Priya", Class: "SE", Marks: 88, Address: "Pune", Enrolled_Courses: ["DBMS", "TOC", "CN"] },
{ Roll_No: "A5", Name: "Kiran", Class: "TE", Marks: 55, Address: "Nagpur", Enrolled_Courses: ["OS", "CN"] },
{ Roll_No: "A6", Name: "Neha", Class: "BE", Marks: 92, Address: "Pune", Enrolled_Courses: ["DBMS", "AI"] },
{ Roll_No: "A7", Name: "Rohit", Class: "SE", Marks: 30, Address: "Mumbai", Enrolled_Courses: ["TOC"] },
{ Roll_No: "A8", Name: "Pooja", Class: "TE", Marks: 72, Address: "Pune", Enrolled_Courses: ["DBMS", "TOC"] },
{ Roll_No: "A9", Name: "Vikas", Class: "BE", Marks: 18, Address: "Solapur", Enrolled_Courses: ["CN"] },
{ Roll_No: "A10", Name: "Anjali", Class: "SE", Marks: 60, Address: "Kolhapur", Enrolled_Courses: ["OS", "DBMS"] }
]);

// 2. Students enrolled in BOTH "DBMS" and "TOC"
db.Student.find({
  Enrolled_Courses: { $all: ["DBMS", "TOC"] }
}, { Name: 1, _id: 0 });

// 3. Roll numbers & class where Marks > 50 OR Class = "TE"
db.Student.find({
  $or: [
    { Marks: { $gt: 50 } },
    { Class: "TE" }
  ]
}, { Roll_No: 1, Class: 1, _id: 0 });

// 4. Update entire record of Roll_No A10
db.Student.replaceOne(
  { Roll_No: "A10" },
  { Roll_No: "A10", Name: "Anjali Patil", Class: "TE", Marks: 75, Address: "Pune", Enrolled_Courses: ["DBMS", "AI"] }
);

// 5. Names of students with 3rd and 4th highest marks
db.Student.find({}, { Name: 1, Marks: 1, _id: 0 })
  .sort({ Marks: -1 })
  .skip(2)
  .limit(2);

// 6. Delete students having marks < 20
db.Student.deleteMany({ Marks: { $lt: 20 } });

// 7. Delete only first record from collection
db.Student.deleteOne({});