import 'package:flutter/material.dart';
import 'moviedetails.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SearchScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SearchScreen extends StatefulWidget {
  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class Movie{
    final String title;
    final String imagePath;
    final String description;

    Movie({required this.title, required this.imagePath, required this.description});
  }

class _SearchScreenState extends State<SearchScreen> {
  String searchText = '';

  final List<Movie> trendingMovies = [
    Movie(
      title: 'The Dark Knight',
      imagePath: 'assets/trending/1.jpg',
      description: 'A gripping tale of Batman facing his greatest challenge against the Joker.',
    ),
  ];

  final List<Movie> allMovies = [         
    Movie(
      title: 'The Dark Knight',
      imagePath: 'assets/all/1.jpg',
      description: 'A gripping tale of Batman facing his greatest challenge against the Joker.',
    ),
    Movie(
      title: 'Inception',
      imagePath: 'assets/all/2.jpg',
      description: 'A mind-bending thriller about dreams within dreams and reality manipulation.',
    ),
    Movie(
      title: 'Interstellar',
      imagePath: 'assets/all/3.jpg',
      description: 'An epic space odyssey about humanity\'s quest to find a new home among the stars.',
    ),
    Movie(
      title: 'The Matrix',
      imagePath: 'assets/all/4.jpg',
      description: 'A revolutionary sci-fi film exploring the nature of reality and human perception.',
    ),
    Movie(
      title: 'Pulp Fiction',
      imagePath: 'assets/all/5.jpg',
      description: 'Quentin Tarantino\'s masterpiece with interconnected stories of crime and redemption.',
    ),
  ];

  final List<Movie> latestMovies = [
    Movie(
      title: 'Dune: Part Two',
      imagePath: 'assets/latest/1.jpg',
      description: 'The epic continuation of Paul Atreides\' journey on the desert planet Arrakis.',
    ),
    Movie(
      title: 'Top Gun: Maverick',
      imagePath: 'assets/latest/2.jpg',
      description: 'Pete "Maverick" Mitchell returns to train a new generation of elite pilots.',
    ),
    Movie(
      title: 'Avatar: The Way of Water',
      imagePath: 'assets/latest/3.jpeg',
      description: 'Jake Sully and his family explore the underwater realms of Pandora.',
    ),
    Movie(
      title: 'Black Panther: Wakanda Forever',
      imagePath: 'assets/latest/4.jpg',
      description: 'Wakanda fights to protect their nation after the death of King T\'Challa.',
    ),
    Movie(
      title: 'Everything Everywhere All at Once',
      imagePath: 'assets/latest/5.jpg',
      description: 'A mind-bending multiverse adventure about family, love, and infinite possibilities.',
    ),
  ];

  final List<Movie> marvelMovies = [
    Movie(
      title: 'Avengers: Endgame',
      imagePath: 'assets/marvel/1.jpg',
      description: 'The epic conclusion to the Infinity Saga as heroes unite for one final battle.',
    ),
    Movie(
      title: 'Spider-Man: No Way Home',
      imagePath: 'assets/marvel/2.jpg',
      description: 'Peter Parker faces villains from across the multiverse in this spectacular adventure.',
    ),
    Movie(
      title: 'Doctor Strange in the Multiverse of Madness',
      imagePath: 'assets/marvel/3.jpg',
      description: 'Stephen Strange explores dangerous alternate realities to protect the multiverse.',
    ),
    Movie(
      title: 'Thor: Love and Thunder',
      imagePath: 'assets/marvel/4.jpg',
      description: 'Thor embarks on a journey of self-discovery alongside the Mighty Thor, Jane Foster.',
    ),
    Movie(
      title: 'Guardians of the Galaxy Vol. 3',
      imagePath: 'assets/marvel/5.jpg',
      description: 'The Guardians face their most personal mission yet to save one of their own.',
    ),
  ];

  // Method to handle movie tap
  void _onMovieTap(Movie movie) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MovieDetailScreen(movie: movie),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.black,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListView(
              children: [
                // 🔍 Search Bar
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search here for the movies',
                    hintStyle: TextStyle(color: Colors.white70),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.white, width: 2),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.white, width: 2),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.white, width: 2),
                    ),
                    prefixIcon: Icon(Icons.search, color: Colors.white),
                  ),
                  style: TextStyle(color: Colors.white),
                  onChanged: (value) {
                    setState(() {
                      searchText = value;
                    });
                  },
                ),
                SizedBox(height: 20),

                // 🎦 All Movies Section
                Text(
                  'All Movies 🎦',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(
                  height: 150, // adjust height as per image size
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: allMovies.map((movie) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 10.0),
                        child: GestureDetector(
                          onTap: () => _onMovieTap(movie),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              movie.imagePath,
                              width: 120,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                SizedBox(height: 30),

                // 🔥 Trending Section (text only for now)
                Text(
                  "Trending 🔥",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(
                  height: 150, // adjust height as per image size
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: latestMovies.map((movie) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 10.0),
                        child: GestureDetector(
                          onTap: () => _onMovieTap(movie),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              movie.imagePath,
                              width: 120,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                SizedBox(height: 30),
                // 🕷️ Marvel Section (text only for now)
                Text(
                  "Marvel 🕷️",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(
                  height: 150, // adjust height as per image size
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: marvelMovies.map((movie) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 10.0),
                        child: GestureDetector(
                          onTap: () => _onMovieTap(movie),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              movie.imagePath,
                              width: 120,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
