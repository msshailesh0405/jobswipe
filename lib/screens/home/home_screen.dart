import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../widgets/swipe/swipe_controller.dart';
import '../../widgets/swipe/swipe_stack.dart';
import '../../models/job_model.dart';
import '../../providers/job_provider.dart';
import '../../providers/profile_provider.dart';
import '../../widgets/buttons/action_button.dart';
import '../activity/activity_screen.dart';
import '../../widgets/cards/job_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late SwipeController swipeController;

  @override
  void initState() {
    super.initState();
    swipeController = SwipeController();
  }

  @override
  Widget build(BuildContext context) {
    Widget buildHeader(String name) {
      return Row(

        children: [

          Expanded(

            child: Column(

              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Text(
                  "Hi, $name 👋",
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  "Find your dream internship",
                ),

              ],
            ),
          ),

          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.tune),
          )

        ],
      );
    }

    Widget buildButtons(BuildContext context) {
      final provider =
      context.read<JobProvider>();

      final jobs = provider.remainingJobs;

      return Row(

        mainAxisAlignment:
        MainAxisAlignment.spaceEvenly,

        children: [

          ActionButton(

            icon: Icons.close,

            color: Colors.red,

            onPressed: () {
              if (jobs.isEmpty) return;

              swipeController.swipeLeft();
            },
          ),

          ActionButton(

            icon: Icons.favorite,

            color: Colors.green,

            onPressed: () {
              if (jobs.isEmpty) return;

              swipeController.swipeRight();
            },
          ),
        ],
      );
    }

    Widget buildBottomBar() {
      return NavigationBar(
        selectedIndex: 0,
        onDestinationSelected: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ActivityScreen(),
              ),
            );
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.work),
            label: "Jobs",
          ),
          NavigationDestination(
            icon: Icon(Icons.history),
            label: "Activity",
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      );
    }

    Widget buildEmptyState() {
      return const Center(

        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Icon(
              Icons.inbox,
              size: 90,
            ),

            SizedBox(height: 20),

            Text(
              "No more jobs",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 10),

            Text(
              "Come back later for new opportunities.",
            ),

          ],
        ),
      );
    }

    final jobProvider = context.watch<JobProvider>();

    final profileProvider = context.watch<ProfileProvider>();

    final jobs = jobProvider.remainingJobs;

    return Scaffold(

      body: SafeArea(

        child: Padding(

          padding: const EdgeInsets.all(20),

          child: Column(

            children: [

              buildHeader(profileProvider.profile?.name ?? ""),

              const SizedBox(height: 25),

              SizedBox(
                height: 430,
                child: jobs.isEmpty
                    ? buildEmptyState()
                    : SwipeStack(
                  jobs: jobs,
                  controller: swipeController,
                ),
              ),

              const SizedBox(height: 20),

              buildButtons(context),

            ],
          ),
        ),
      ),

      bottomNavigationBar: buildBottomBar(),
    );
  }
}