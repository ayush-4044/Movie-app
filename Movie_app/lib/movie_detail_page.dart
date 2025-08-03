import 'package:flutter/material.dart';
import 'movie_model.dart';

class MovieDetailPage extends StatelessWidget {
  final Movie movie;

   MovieDetailPage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade50,
      appBar: AppBar(
        title: Text(movie.name),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding:  EdgeInsets.all(20),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(movie.image, height: 250, fit: BoxFit.cover),
            ),
             SizedBox(height: 20),
            Text(movie.name,
                style:  TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text(movie.category,
                style:  TextStyle(fontSize: 18, color: Colors.grey)),
             SizedBox(height: 10),
            Text('⭐ Rating: ${movie.rating}',
                style:  TextStyle(fontSize: 16, color: Colors.orange)),
            Text('💰 Ticket Price: ₹${movie.price}',
                style:  TextStyle(fontSize: 16, color: Colors.green)),
             SizedBox(height: 20),
            Container(
              padding:  EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  )
                ],
              ),
              child:  Text(
                '🎥 This movie tells a powerful story filled with thrilling scenes, top-notch direction, and unforgettable performances. Stay tuned for more updates!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            )
          ],
        ),
      ),
    );
  }
}
