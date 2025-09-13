import 'package:flutter/material.dart';

class StackWidget extends StatefulWidget {
  const StackWidget({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
  });

  final double screenWidth;
  final double screenHeight;

  @override
  State<StackWidget> createState() => _StackWidgetState();
}

class _StackWidgetState extends State<StackWidget> {
  //Dart codes:
  int _counter = 5;

  

  void _incrementCounter() {
    setState(() {
      _counter++;

    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Responsive Image (drawn first, so it’s in the back)
        Image.asset('assets/image/counter.png', width: widget.screenWidth * 0.9),

        // Play button (on top of image)
        Positioned(
          bottom: 85,
          right: 85,
          child: _incrementButton(),
        ),

        // Reset button (on top of image)
        Positioned(
          bottom: 85,
          right: 210,
          child: _resetButton(),
        ),

        // Counter text
        Positioned(
          top: widget.screenHeight * 0.15,
          right: widget.screenWidth * 0.2,
          child: _counterText(),
        ),
      ],
    );
  }

  Text _counterText() {
    return Text(
          _counter.toString(),
          style: TextStyle(
            fontSize: widget.screenWidth * 0.18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        );
  }

  GestureDetector _resetButton() {
    return GestureDetector(
          onTap: () {
            _resetCounter();
          },
          child: Container(
            width: 70,
            height: 70,
            decoration: const BoxDecoration(
              // color: Color.fromARGB(255, 219, 168, 164), // rəngi açdım
              shape: BoxShape.circle,
            ),
          ),
        );
  }

  GestureDetector _incrementButton() {
    return GestureDetector(
          onTap: () {
            _incrementCounter();
          },
          child: Container(
            width: 85,
            height: 85,
            decoration: const BoxDecoration(
              // color: Color.fromARGB(255, 207, 168, 165), // rəngi açdım ki görünsün
              shape: BoxShape.circle,
            ),
          ),
        );
  }
}
