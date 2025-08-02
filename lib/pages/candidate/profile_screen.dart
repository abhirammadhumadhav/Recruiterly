import 'package:cades_flutter_template/common/widgets/profile_tile.dart';
import 'package:cades_flutter_template/controller/candidate/candidate_profile_controller.dart';
import 'package:cades_flutter_template/model/candidate/candidate_profile.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';

class CandidateProfileScreen extends StatelessWidget {
  const CandidateProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CandidateProfileController>();
    final profileStream = controller.currentUserProfileStream();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
      ),
      body: StreamBuilder<Candidate?>(
        stream: profileStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text("No profile found"));
          }

          final candidate = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage(
                      'assets/portrait-successful-programmer-game-developer-coder-guy-uses-computer-laptop-work-game-design-hacker-boy-generative-ai-cyber-gamer_117038-7605.avif'),
                ),
                const SizedBox(height: 12),
                Text(
                  candidate.name,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text(
                  candidate.role,
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 20),
                ProfileTile(icon: Icons.email, title: candidate.email),
                ProfileTile(icon: Icons.phone, title: candidate.phone),
                ProfileTile(icon: Icons.location_on, title: candidate.location),
                const SizedBox(height: 16),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Experience',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 8),
                Text(candidate.experience),
                const SizedBox(height: 16),
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Skills',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: candidate.skill.split(',').map((skill) {
                    return Chip(label: Text(skill.trim()));
                  }).toList(),
                ), 
                const SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
    );
  }
}
