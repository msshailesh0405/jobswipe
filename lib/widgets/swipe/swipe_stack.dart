import 'dart:math';

import 'package:flutter/material.dart';
import 'package:jobswipe/widgets/swipe/swipe_controller.dart';
import 'package:provider/provider.dart';

import '../../models/job_model.dart';
import '../../providers/job_provider.dart';
import '../cards/job_card.dart';

class SwipeStack extends StatefulWidget {
  final List<JobModel> jobs;
  final SwipeController controller;
  const SwipeStack({
    super.key,
    required this.jobs,
    required this.controller
  });

  @override
  State<SwipeStack> createState() => _SwipeStackState();
}

class _SwipeStackState extends State<SwipeStack>
    with SingleTickerProviderStateMixin {


  Offset offset = Offset.zero;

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

    widget.controller.register(
      left: () => swipe(false),
      right: () => swipe(true),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void animateBack() {

    offsetAnimation = Tween<Offset>(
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
    ).animate(controller);

    controller.forward(from: 0);

  }

  Future<void> swipe(bool right) async {

    final width = MediaQuery.of(context).size.width;

    offsetAnimation = Tween<Offset>(
      begin: offset,
      end: Offset(
        right ? width : -width,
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
      end: right ? .5 : -.5,
    ).animate(controller);

    await controller.forward(from: 0);

    final provider = context.read<JobProvider>();

    final job = widget.jobs.first;

    if (right) {
      provider.apply(job);
    } else {
      provider.skip(job);
    }

    offset = Offset.zero;
    angle = 0;
  }

  Widget buildTopCard(JobModel job) {

    return GestureDetector(

      onPanUpdate: (details) {

        setState(() {

          offset += details.delta;

          angle = offset.dx / 350;

        });

      },

      onPanEnd: (_) {

        if (offset.dx > 120) {

          swipe(true);

        } else if (offset.dx < -120) {

          swipe(false);

        } else {

          animateBack();

        }

      },

      child: Transform.translate(

        offset: offset,

        child: Transform.rotate(

          angle: angle * pi / 12,

          child: JobCard(job: job),

        ),

      ),

    );

  }

  @override
  Widget build(BuildContext context) {

    final jobs = widget.jobs.take(3).toList();

    return Stack(

      alignment: Alignment.topCenter,

      clipBehavior: Clip.none,

      children: [

        if (jobs.length >= 3)

          Positioned(

            top: 40,

            child: Transform.scale(

              scale: .90,

              child: Opacity(

                opacity: .45,

                child: JobCard(
                  job: jobs[2],
                ),

              ),

            ),

          ),

        if (jobs.length >= 2)

          Positioned(

            top: 20,

            child: Transform.scale(

              scale: .95,

              child: Opacity(

                opacity: .70,

                child: JobCard(
                  job: jobs[1],
                ),

              ),

            ),

          ),

        if (jobs.isNotEmpty)

          buildTopCard(jobs.first),

      ],

    );

  }

}