import 'package:flutter/material.dart';
import 'package:rive/rive.dart';
import 'package:flutter_rating/flutter_rating.dart';

// Cerebro de la lógica de las animaciones
StateMachineController? controller;
SMITrigger? trigSuccess;
SMITrigger? trigFail;
Artboard? mainArtboard;

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Variables para el sistema de estrellas
  double rating = 0.0;
  int starCount = 5;

  // Función para reiniciar el controlador y disparar el trigger
  Future<void> _restartControllerAndTrigger(bool? isSuccess) async {
    if (mainArtboard == null || controller == null) return;

    // 1️⃣ Remover el controlador actual
    mainArtboard!.removeController(controller!);

    // 2️⃣ Crear uno nuevo
    controller = StateMachineController.fromArtboard(mainArtboard!, 'Login Machine');
    if (controller != null) {
      mainArtboard!.addController(controller!);
      trigSuccess = controller!.findSMI('trigSuccess');
      trigFail = controller!.findSMI('trigFail');
    }

    // 3️⃣ Esperar un frame antes de disparar el trigger
    await Future.delayed(const Duration(milliseconds: 50));

    if (isSuccess == null) return;

    if (isSuccess) {
      trigSuccess?.fire();
    } else {
      trigFail?.fire();
    }
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: size.width,
                height: 200,
                child: RiveAnimation.asset(
                  'assets/animated_login_character.riv',
                  stateMachines: ['Login Machine'],
                  onInit: (artboard) {
                    mainArtboard = artboard;
                    controller =
                        StateMachineController.fromArtboard(artboard, 'Login Machine');
                    if (controller != null) {
                      artboard.addController(controller!);
                      trigSuccess = controller!.findSMI('trigSuccess');
                      trigFail = controller!.findSMI('trigFail');
                    }
                  },
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Enjoying Sounter?',
                style: TextStyle(
                  fontSize: 30.0,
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
                  fontWeight: FontWeight.w100,
                  color: Colors.grey,
                ),
              ),
              const Text(
                'Tap a Star to rate!',
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.w100,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 30),

              // ⭐ Star Rating
              StarRating(
                size: 40.0,
                rating: rating,
                color: Colors.orange,
                borderColor: Colors.grey,
                allowHalfRating: true,
                starCount: starCount,
                onRatingChanged: (rating) async {
                  setState(() {
                    this.rating = rating;
                  });

                  // Lógica de animaciones usando reinicio del controlador
                  if (rating <= 2) {
                    await _restartControllerAndTrigger(false);
                  } else if (rating == 3) {
                    await _restartControllerAndTrigger(null);
                  } else {
                    await _restartControllerAndTrigger(true);
                  }
                },
              ),
              const SizedBox(height: 20),

              SizedBox(
                width: size.width,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text(
                    'Rate now',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: size.width,
                height: 50,
                child: TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text(
                    'NO THANKS',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
