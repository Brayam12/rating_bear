import 'package:flutter/material.dart';
import 'package:rive/rive.dart';
import 'package:flutter_rating/flutter_rating.dart';


  //Cerebro de la lógica de las animaciones
  StateMachineController? controller;
  SMITrigger? trigSuccess;
  SMITrigger? trigFail;


  //Focus node para las estrellas
  final starFocusNode = FocusNode();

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
                child: RiveAnimation.asset(
                  'assets/animated_login_character.riv',
                  stateMachines: ['Login Machine'],
                  //Al iniciarse 
                  onInit:(artboard){
                    controller =
                     StateMachineController.fromArtboard(
                      artboard, 'Login Machine',
                      );
                      //Verificar que inicio bien
                    if (controller == null) return;
                    artboard.addController(controller!);
                    trigSuccess = controller!.findSMI('trigSuccess');
                    trigFail = controller!.findSMI('trigFail');
                  }
                  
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
              StarRating(
                size: 40.0,
                rating: rating,
                color: Colors.orange,
                borderColor: Colors.grey,
                allowHalfRating: true,
                starCount: starCount,
                onRatingChanged: (rating) => setState(() {
                  this.rating = rating;

                //Lógica de las animaciones según la calificación
                if(rating <= 2){
                  trigFail?.change(true);
                } else {
                  trigSuccess?.change(true);
                }
                }),
              ),
              const SizedBox(height: 20),
              //Primer boton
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
                  child: const Text('Rate now',
                    style: TextStyle(fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,),
                  ), 
                )
              ),
              const SizedBox(height:10),
              //Segundo boton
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
                  child: const Text('NO THANKS',
                    style: TextStyle(fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,),
                  ),
               ),
            )
            
            ],
          ),
        ),
      ),
    );
  }
}
