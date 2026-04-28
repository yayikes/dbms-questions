// Create Collection and Insert 20 Documents
db.Social_Media.insertMany([
{User_Id: 1, User_Name: "Amit", No_of_Posts: 120, No_of_Friends: 6, Friends_List: ["Raj","Simran","Karan","Neha","Pooja","Vikas"], Interests: ["Music","Travel"]},
{User_Id: 2, User_Name: "Neha", No_of_Posts: 80, No_of_Friends: 4, Friends_List: ["Amit","Pooja","Riya","Karan"], Interests: ["Dance","Food"]},
{User_Id: 3, User_Name: "Raj", No_of_Posts: 200, No_of_Friends: 7, Friends_List: ["Amit","Neha","Karan","Simran","Riya","Vikas","Pooja"], Interests: ["Sports","Travel"]},
{User_Id: 4, User_Name: "Simran", No_of_Posts: 50, No_of_Friends: 3, Friends_List: ["Amit","Raj","Neha"], Interests: ["Fashion","Music"]},
{User_Id: 5, User_Name: "Karan", No_of_Posts: 300, No_of_Friends: 8, Friends_List: ["Amit","Raj","Simran","Neha","Riya","Vikas","Pooja","Ankit"], Interests: ["Gaming","Tech"]},
{User_Id: 6, User_Name: "Pooja", No_of_Posts: 110, No_of_Friends: 5, Friends_List: ["Amit","Neha","Raj","Karan","Riya"], Interests: ["Cooking","Travel"]},
{User_Id: 7, User_Name: "Riya", No_of_Posts: 90, No_of_Friends: 6, Friends_List: ["Neha","Raj","Karan","Pooja","Simran","Vikas"], Interests: ["Art","Dance"]},
{User_Id: 8, User_Name: "Vikas", No_of_Posts: 40, No_of_Friends: 2, Friends_List: ["Amit","Raj"], Interests: ["Tech","Sports"]},
{User_Id: 9, User_Name: "Ankit", No_of_Posts: 150, No_of_Friends: 6, Friends_List: ["Karan","Raj","Neha","Pooja","Riya","Simran"], Interests: ["Fitness","Travel"]},
{User_Id: 10, User_Name: "Sneha", No_of_Posts: 60, No_of_Friends: 3, Friends_List: ["Amit","Riya","Pooja"], Interests: ["Music","Yoga"]},
{User_Id: 11, User_Name: "Rahul", No_of_Posts: 180, No_of_Friends: 7, Friends_List: ["Amit","Raj","Karan","Neha","Simran","Pooja","Riya"], Interests: ["Sports","Movies"]},
{User_Id: 12, User_Name: "Priya", No_of_Posts: 70, No_of_Friends: 4, Friends_List: ["Neha","Pooja","Riya","Sneha"], Interests: ["Reading","Travel"]},
{User_Id: 13, User_Name: "Arjun", No_of_Posts: 220, No_of_Friends: 8, Friends_List: ["Amit","Raj","Karan","Rahul","Neha","Pooja","Riya","Simran"], Interests: ["Fitness","Gaming"]},
{User_Id: 14, User_Name: "Meena", No_of_Posts: 30, No_of_Friends: 2, Friends_List: ["Sneha","Priya"], Interests: ["Cooking","Art"]},
{User_Id: 15, User_Name: "Rohit", No_of_Posts: 140, No_of_Friends: 6, Friends_List: ["Amit","Raj","Karan","Rahul","Pooja","Riya"], Interests: ["Cricket","Travel"]},
{User_Id: 16, User_Name: "Suresh", No_of_Posts: 55, No_of_Friends: 3, Friends_List: ["Rohit","Rahul","Arjun"], Interests: ["Politics","News"]},
{User_Id: 17, User_Name: "Geeta", No_of_Posts: 95, No_of_Friends: 5, Friends_List: ["Neha","Pooja","Riya","Sneha","Priya"], Interests: ["Dance","Music"]},
{User_Id: 18, User_Name: "Manoj", No_of_Posts: 160, No_of_Friends: 6, Friends_List: ["Rahul","Rohit","Arjun","Karan","Raj","Amit"], Interests: ["Business","Tech"]},
{User_Id: 19, User_Name: "Kavita", No_of_Posts: 45, No_of_Friends: 2, Friends_List: ["Geeta","Meena"], Interests: ["Art","Fashion"]},
{User_Id: 20, User_Name: "Deepak", No_of_Posts: 210, No_of_Friends: 7, Friends_List: ["Rahul","Rohit","Arjun","Karan","Raj","Amit","Manoj"], Interests: ["Tech","Gaming"]}
])

// 1. List all users in formatted manner
db.Social_Media.find().pretty()

// 2. Find users having number of posts greater than 100
db.Social_Media.find({No_of_Posts: {$gt: 100}})

// 3. List user names and their respective Friends_List
db.Social_Media.find({}, {User_Name: 1, Friends_List: 1, _id: 0})

// 4. Display user ids and Friends list of users who have more than 5 friends
db.Social_Media.find({No_of_Friends: {$gt: 5}}, {User_Id: 1, Friends_List: 1, _id: 0})

// 5. Display all users with number of posts in descending order
db.Social_Media.find().sort({No_of_Posts: -1})