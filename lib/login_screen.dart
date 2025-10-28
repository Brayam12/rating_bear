import 'package:flutter/material.dart';
import 'package:rive/rive.dart';
import 'package:flutter_rating/flutter_rating.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Variables para el sistema de estrellas
  double rating = 0.0;
  int starCount = 5;

  @override
  Widget build(BuildContext context) {
    // para obtener el tamaño de la pantalla del disp.
    final Size size = MediaQuery.of(context).size;

    return Scaffold(
      // evita notch o cámaras frontales
      body: SafeArea(
        // margen interior
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: size.width,
                height: 200,
                child: const RiveAnimation.asset(
                  'assets/animated_login_character.riv',
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Enjoying Sounter',
                style: TextStyle(
                  fontSize: 40.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'With how many stars do \nyou rate your experience',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Tap a Star to rate',
                style: TextStyle(
                  fontSize: 25.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 30),
              StarRating(
                size: 40.0,
                rating: rating,
                color: Colors.orange,
                borderColor: Colors.grey,
                allowHalfRating: true,
                starCount: starCount,
                onRatingChanged: (rating) => setState(() {
                  this.rating = rating;
                }),
              ),
              const SizedBox(height: 20),
              Text(
                "Your rating is: $rating",
                style: const TextStyle(fontSize: 25.0),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
