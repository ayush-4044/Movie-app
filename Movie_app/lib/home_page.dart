import 'package:flutter/material.dart';
import 'movie_model.dart';
import 'movie_detail_page.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Movie> runningMovies = [
    Movie(name: 'Inception', category: 'Sci-Fi', rating: 4.8, price: 250, image: 'assets/images/inception.jpg'),
    Movie(name: 'John Wick 4', category: 'Action', rating: 4.5, price: 300, image: 'assets/images/johnwick4.jpg'),
    Movie(name: 'Firstblood', category: 'Action', rating: 4.8, price: 250, image: 'assets/images/firstblood.jpg'),
    Movie(name: 'Crank', category: 'Action', rating: 4.5, price: 300, image: 'assets/images/crank.jpg'),
    Movie(name: 'Terminator', category: 'Action', rating: 4.8, price: 250, image: 'assets/images/terminator.jpg'),
    Movie(name: 'Rambo', category: 'Action', rating: 4.5, price: 300, image: 'assets/images/rambo.jpg'),
    Movie(name: 'Joker', category: 'Action', rating: 4.8, price: 250, image: 'assets/images/joker.jpg'),
    Movie(name: 'Freedom', category: 'Action', rating: 4.5, price: 300, image: 'assets/images/freedom.jpg'),
  ];

  List<Movie> upcomingMovies = [
    Movie(name: 'Avatar 3', category: 'Adventure', rating: 0.0, price: 0, image: 'assets/images/avatar3.jpg'),
    Movie(name: 'Deadpool 3', category: 'Comedy', rating: 0.0, price: 0, image: 'assets/images/deadpool3.jpg'),
    Movie(name: 'king', category: 'Bollywood', rating: 0.0, price: 0, image: 'assets/images/king.jpg'),
    Movie(name: 'Pathaan 2', category: 'Action', rating: 0.0, price: 0, image: 'assets/images/pathaan2.jpg'),
    Movie(name: 'Baaghi 4', category: 'Action', rating: 0.0, price: 0, image: 'assets/images/baaghi4.jpg'),
    Movie(name: 'War 2', category: 'Action', rating: 0.0, price: 0, image: 'assets/images/war2.jpg'),
  ];

  List<Movie> filteredMovies = [];
  String searchQuery = '';
  int selectedTabIndex = 0;
  int currentBottomNavIndex = 0;

  @override
  void initState() {
    super.initState();
    filteredMovies = runningMovies;
  }

  void updateSearch(String query) {
    setState(() {
      searchQuery = query;
      if (selectedTabIndex == 0) {
        filteredMovies = runningMovies.where((movie) => movie.name.toLowerCase().contains(query.toLowerCase())).toList();
      } else {
        filteredMovies = upcomingMovies.where((movie) => movie.name.toLowerCase().contains(query.toLowerCase())).toList();
      }
    });
  }

  void onFabPressed() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('FAB Clicked: Add New Movie')),
    );
  }

  void onActionPressed() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("More Options"),
        content: Text("You tapped the action button in AppBar."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Close"),
          ),
        ],
      ),
    );
  }

  Widget buildHomePage() {
    return DefaultTabController(
      length: 2,
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          appBar: AppBar(
            title: Text('🎬 Movie Magic'),
            centerTitle: true,
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
            actions: [
              IconButton(
                icon: Icon(Icons.info_outline),
                onPressed: onActionPressed,
              ),
            ],
            bottom: TabBar(
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,
              indicatorColor: Colors.yellow,
              onTap: (index) {
                setState(() {
                  selectedTabIndex = index;
                  updateSearch(searchQuery);
                });
              },
              tabs: [
                Tab(text: 'Now Showing'),
                Tab(text: 'Coming Soon'),
              ],
            ),
          ),
          drawer: Drawer(
            backgroundColor: Colors.white,
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                DrawerHeader(
                  decoration: BoxDecoration(color: Colors.deepPurple),
                  child: Text('🎞️ Movie Drawer', style: TextStyle(color: Colors.white, fontSize: 24)),
                ),
                ListTile(
                  leading: Icon(Icons.home),
                  title: Text('Home'),
                  onTap: () => Navigator.pop(context),
                ),
                ListTile(
                  leading: Icon(Icons.settings),
                  title: Text('Settings'),
                  onTap: () {},
                ),
                ListTile(
                  leading: Icon(Icons.logout),
                  title: Text('Logout'),
                  onTap: () {},
                ),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
            backgroundColor: Colors.deepPurple,
            onPressed: onFabPressed,
            child: Icon(Icons.add, color: Colors.white),
          ),
          body: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(12.0),
                child: TextField(
                  onChanged: updateSearch,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Search movie...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    MovieGrid(movies: selectedTabIndex == 0 ? filteredMovies : runningMovies),
                    MovieGrid(movies: selectedTabIndex == 1 ? filteredMovies : upcomingMovies),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildProfilePage() {
    return Scaffold(
      appBar: AppBar(
        title: Text("👤 Profile",style: TextStyle(color: Colors.white),),centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: Text("User profile page placeholder", style: TextStyle(fontSize: 20)),
      ),
    );
  }

  Widget buildFavoritesPage() {
    return Scaffold(
      appBar: AppBar(
        title: Text("❤️ Favorites",style: TextStyle(color: Colors.white),),centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: Text("Your favorite movies will appear here", style: TextStyle(fontSize: 20)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: currentBottomNavIndex,
        children: [
          buildHomePage(),
          buildFavoritesPage(),
          buildProfilePage(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentBottomNavIndex,
        onTap: (index) {
          setState(() {
            currentBottomNavIndex = index;
          });
        },
        selectedItemColor: Colors.deepPurple,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorites'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class MovieGrid extends StatelessWidget {
  final List<Movie> movies;

  MovieGrid({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(12),
      itemCount: movies.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.65,
      ),
      itemBuilder: (context, index) {
        final movie = movies[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => MovieDetailPage(movie: movie),
              ),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                colors: [Colors.purpleAccent, Colors.deepPurple],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  offset: Offset(2, 4),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  child: Image.asset(
                    movie.image,
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.fill,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  movie.name,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
                Text(movie.category, style: TextStyle(color: Colors.white70)),
                Text('⭐ ${movie.rating}', style: TextStyle(color: Colors.yellowAccent)),
                Text('₹ ${movie.price}', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        );
      },
    );
  }
}
