import 'dart:math';

import 'package:flutter/material.dart';

import '../../models/job_model.dart';
import '../cards/job_card.dart';

class SwipeCard extends StatefulWidget {
  final JobModel job;

  final VoidCallback? onSwipeLeft;
  final VoidCallback? onSwipeRight;

  final bool draggable;

  const SwipeCard({
    super.key,
    required this.job,
    this.onSwipeLeft,
    this.onSwipeRight,
    this.draggable = false,
  });

  @override
  State<SwipeCard> createState() => _SwipeCardState();
}

class _SwipeCardState extends State<SwipeCard>
    with SingleTickerProviderStateMixin {

  Offset offset = Offset.zero;
  bool isAnimatingAway = false;

  Size screenSize = Size.zero;

  double angle = 0;

  late AnimationController controller;

  late Animation<Offset> offsetAnimation;

  late Animation<double> angleAnimation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );

    controller.addListener(() {
      setState(() {
        offset = offsetAnimation.value;
        angle = angleAnimation.value;
      });
    });
  }

  void animateBack() {

    offsetAnimation = Tween(
      begin: offset,
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeOut,
      ),
    );

    angleAnimation = Tween<double>(
      begin: angle,
      end: 0,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeOut,
      ),
    );

    controller.forward(from: 0);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }


  Widget buildOverlay() {

    if (offset.dx > 20) {

      return Positioned(

        top: 35,

        left: 25,

        child: Transform.rotate(

          angle: -.3,

          child: Container(

            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 10,
            ),

            decoration: BoxDecoration(

              border: Border.all(
                color: Colors.green,
                width: 4,
              ),

              borderRadius: BorderRadius.circular(10),

            ),

            child: const Text(

              "LIKE",

              style: TextStyle(

                color: Colors.green,

                fontWeight: FontWeight.bold,

                fontSize: 30,

              ),

            ),

          ),

        ),

      );

    }

    if (offset.dx < -20) {

      return Positioned(

        top: 35,

        right: 25,

        child: Transform.rotate(

          angle: .3,

          child: Container(

            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 10,
            ),

            decoration: BoxDecoration(

              border: Border.all(
                color: Colors.red,
                width: 4,
              ),

              borderRadius: BorderRadius.circular(10),

            ),

            child: const Text(

              "NOPE",

              style: TextStyle(

                color: Colors.red,

                fontWeight: FontWeight.bold,

                fontSize: 30,

              ),

            ),

          ),

        ),

      );

    }

    return const SizedBox();

  }
  Future<void> swipeRight() async {

    offsetAnimation = Tween<Offset>(

      begin: offset,

      end: Offset(
        screenSize.width,
        offset.dy,
      ),

    ).animate(

      CurvedAnimation(

        parent: controller,

        curve: Curves.easeOut,

      ),

    );

    angleAnimation = Tween<double>(

      begin: angle,

      end: .5,

    ).animate(controller);

    await controller.forward(from: 0);

    widget.onSwipeRight?.call();

  }
  Future<void> swipeLeft() async {

    offsetAnimation = Tween<Offset>(

      begin: offset,

      end: Offset(
        -screenSize.width,
        offset.dy,
      ),

    ).animate(

      CurvedAnimation(

        parent: controller,

        curve: Curves.easeOut,

      ),

    );

    angleAnimation = Tween<double>(

      begin: angle,

      end: -.5,

    ).animate(controller);

    await controller.forward(from: 0);

    widget.onSwipeLeft?.call();

  }

  @override
  Widget build(BuildContext context) {

    screenSize = MediaQuery.of(context).size;

    return GestureDetector(

      onPanUpdate: widget.draggable
          ? (details) {

        setState(() {

          offset += details.delta;

          angle = offset.dx / 350;

        });

      }
          : null,

      onPanEnd: widget.draggable
          ? (_) {

        if (offset.dx > 120) {

          swipeRight();

        } else if (offset.dx < -120) {

          swipeLeft();

        } else {

          animateBack();

        }

      }
          : null,

      child: Transform.translate(

        offset: offset,

        child: Transform.rotate(

          angle: angle * pi / 12,

          child: Stack(

            children: [

              JobCard(job: widget.job),

              buildOverlay(),

            ],

          ),

        ),

      ),

    );

  }
}