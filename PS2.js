// Create Collection
db.createCollection("Movies_Data")

// Insert Sample Data
db.Movies_Data.insertMany([
  { Movie_ID: 1, Movie_Name: "Inception", Director: "Christopher Nolan", Genre: "Sci-Fi", BoxOfficeCollection: 829 },
  { Movie_ID: 2, Movie_Name: "Interstellar", Director: "Christopher Nolan", Genre: "Sci-Fi", BoxOfficeCollection: 677 },
  { Movie_ID: 3, Movie_Name: "Titanic", Director: "James Cameron", Genre: "Romance", BoxOfficeCollection: 2187 },
  { Movie_ID: 4, Movie_Name: "Avatar", Director: "James Cameron", Genre: "Sci-Fi", BoxOfficeCollection: 2923 },
  { Movie_ID: 5, Movie_Name: "The Dark Knight", Director: "Christopher Nolan", Genre: "Action", BoxOfficeCollection: 1005 },
  { Movie_ID: 6, Movie_Name: "Avengers: Endgame", Director: "Russo Brothers", Genre: "Action", BoxOfficeCollection: 2798 }
])

// 1. Count Movies by each Director
db.Movies_Data.aggregate([
  {
    $group: {
      _id: "$Director",
      TotalMovies: { $sum: 1 }
    }
  }
])

// 2. Highest BoxOfficeCollection in each Genre
db.Movies_Data.aggregate([
  { $sort: { Genre: 1, BoxOfficeCollection: -1 } },
  {
    $group: {
      _id: "$Genre",
      Movie_Name: { $first: "$Movie_Name" },
      BoxOfficeCollection: { $first: "$BoxOfficeCollection" }
    }
  }
])

// 3. Highest BoxOfficeCollection in each Genre (Ascending Order)
db.Movies_Data.aggregate([
  { $sort: { Genre: 1, BoxOfficeCollection: -1 } },
  {
    $group: {
      _id: "$Genre",
      Movie_Name: { $first: "$Movie_Name" },
      BoxOfficeCollection: { $first: "$BoxOfficeCollection" }
    }
  },
  { $sort: { BoxOfficeCollection: 1 } }
])

// 4. Create index on Movie_ID
db.Movies_Data.createIndex({ Movie_ID: 1 })

// 5. Create compound index on Movie_Name and Director
db.Movies_Data.createIndex({ Movie_Name: 1, Director: 1 })

// 6. Drop index on Movie_ID
db.Movies_Data.dropIndex({ Movie_ID: 1 })

// 7. Drop index on Movie_Name and Director
db.Movies_Data.dropIndex({ Movie_Name: 1, Director: 1 })