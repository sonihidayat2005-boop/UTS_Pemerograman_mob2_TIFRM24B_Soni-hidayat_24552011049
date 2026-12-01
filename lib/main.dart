import 'package:flutter/material.dart';

void main() {
  runApp(const BioskopApp());
}

class BioskopApp extends StatelessWidget {
  const BioskopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bioskop Kita',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        primaryColor: const Color(0xFFE50914),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE50914),
          surface: Color(0xFF1A1A1A),
        ),
        useMaterial3: true,
      ),
      home: const CinemaHomeScreen(),
    );
  }
}

class Movie {
  final String title;
  final String genre;
  final String rating;
  final String imageUrl;
  bool isFavorite;

  Movie({
    required this.title,
    required this.genre,
    required this.rating,
    required this.imageUrl,
    this.isFavorite = false,
  });
}

class CinemaHomeScreen extends StatefulWidget {
  const CinemaHomeScreen({super.key});

  @override
  State<CinemaHomeScreen> createState() => _CinemaHomeScreenState();
}

class _CinemaHomeScreenState extends State<CinemaHomeScreen> {
  final List<String> categories = ['All', 'Action', 'Drama', 'Horror', 'Sci-Fi', 'Comedy'];
  String selectedCategory = 'All';
  String searchQuery = '';

  // DATA DUMMY (Sudah disesuaikan dengan file di folder assets Anda)
  final List<Movie> allMovies = [
    Movie(
      title: 'Spider-Man',
      genre: 'Action',
      rating: '9.0',
      imageUrl: 'assets/spiderman.jpg',
    ),
    Movie(
      title: 'Oppenheimer',
      genre: 'Drama',
      rating: '8.4',
      imageUrl: 'assets/Oppenheimer.jpg',
    ),
    Movie(
      title: 'The Conjuring',
      genre: 'Horror',
      rating: '7.5',
      imageUrl: 'assets/The Conjuring.jpg',
    ),
    Movie(
      title: 'Interstellar',
      genre: 'Sci-Fi',
      rating: '8.7',
      imageUrl: 'assets/Interstellar.jpg',
    ),
    Movie(
      title: 'John Wick 4',
      genre: 'Action',
      rating: '7.8',
      imageUrl: 'assets/John Wick.jpg',
    ),
    Movie(
      title: 'Doraemon',
      genre: 'Comedy',
      rating: '7.0',
      imageUrl: 'assets/doraemon.jpg',
    ),
  ];

  List<Movie> get filteredMovies {
    return allMovies.where((movie) {
      final matchesCategory = selectedCategory == 'All' || movie.genre == selectedCategory;
      final matchesSearch = movie.title.toLowerCase().contains(searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Welcome to', style: TextStyle(color: Colors.white70, fontSize: 16)),
                      Text(
                        'BIOSKOP KITA',
                        style: TextStyle(
                          color: Color(0xFFE50914),
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                  const CircleAvatar(
                    backgroundColor: Color(0xFF1A1A1A),
                    child: Icon(Icons.person_outline, color: Colors.white),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1A1A),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.white10),
                ),
                child: TextField(
                  onChanged: (value) => setState(() => searchQuery = value),
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    icon: Icon(Icons.search, color: Color(0xFFE50914)),
                    hintText: 'Search movies...',
                    hintStyle: TextStyle(color: Colors.white38),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 20),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final isSelected = selectedCategory == category;
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: GestureDetector(
                      onTap: () => setState(() => selectedCategory = category),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isSelected ? const Color(0xFFE50914) : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected ? const Color(0xFFE50914) : Colors.white24,
                          ),
                        ),
                        child: Text(
                          category,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.white70,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(20, 25, 20, 15),
              child: Text(
                'Now Playing',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.65,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                ),
                itemCount: filteredMovies.length,
                itemBuilder: (context, index) {
                  final movie = filteredMovies[index];
                  return Card(
                    color: const Color(0xFF1A1A1A),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    clipBehavior: Clip.antiAlias,
                    elevation: 5,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              // LOGIKA LOADING GAMBAR
                              movie.imageUrl.startsWith('assets/')
                                  ? Image.asset(movie.imageUrl, fit: BoxFit.cover)
                                  : Image.network(
                                movie.imageUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (c, e, s) => const Center(
                                  child: Icon(Icons.movie, size: 50, color: Colors.white24),
                                ),
                              ),
                              Positioned(
                                top: 8,
                                right: 8,
                                child: GestureDetector(
                                  onTap: () => setState(() => movie.isFavorite = !movie.isFavorite),
                                  child: Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: Colors.black.withAlpha(150),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      movie.isFavorite ? Icons.favorite : Icons.favorite_border,
                                      color: movie.isFavorite ? const Color(0xFFE50914) : Colors.white,
                                      size: 18,
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 8,
                                left: 8,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withAlpha(200),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.star, color: Colors.amber, size: 14),
                                      const SizedBox(width: 4),
                                      Text(
                                        movie.rating,
                                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                movie.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                movie.genre,
                                style: const TextStyle(color: Colors.white54, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}