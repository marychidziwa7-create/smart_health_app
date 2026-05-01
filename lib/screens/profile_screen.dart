import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.user;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Account Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            onPressed: () => authProvider.logout(),
          ),
        ],
      ),
      body: user == null
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Stack(
                    children: [
                      const CircleAvatar(
                        radius: 60,
                        backgroundColor: Color(0xFF2D2D2D),
                        child: CircleAvatar(
                          radius: 56,
                          backgroundColor: Color(0xFFE0E0E0),
                          backgroundImage: NetworkImage('https://images.unsplash.com/photo-1438761681033-6461ffad8d80?q=80&w=200&auto=format&fit=crop'),
                          child: Icon(Icons.person, size: 40, color: Colors.grey),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    user.fullName,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D2D2D),
                    ),
                  ),
                  Text(
                    user.email,
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 32),
                  _buildProfileSection('Health Vitals', [
                    _buildProfileItem(
                      'Heart Rate',
                      user.heartRate ?? 'N/A',
                      Icons.favorite_outline,
                    ),
                    _buildProfileItem(
                      'Blood Pressure',
                      user.bloodPressure ?? 'N/A',
                      Icons.speed_outlined,
                    ),
                    _buildProfileItem(
                      'Weight',
                      user.weight ?? 'N/A',
                      Icons.monitor_weight_outlined,
                    ),
                    _buildProfileItem(
                      'Height',
                      user.height ?? 'N/A',
                      Icons.height_outlined,
                    ),
                  ]),
                  const SizedBox(height: 24),
                  _buildProfileSection('Medical Information', [
                    _buildProfileItem(
                      'Medical Aid #',
                      user.medicalAidNumber ?? 'N/A',
                      Icons.badge_outlined,
                    ),
                    _buildProfileItem(
                      'Plan Type',
                      user.planType ?? 'N/A',
                      Icons.layers_outlined,
                    ),
                    _buildProfileItem(
                      'ID Number',
                      user.idNumber ?? 'N/A',
                      Icons.perm_identity_outlined,
                    ),
                  ]),
                  const SizedBox(height: 24),
                  _buildProfileSection('Contact Details', [
                    _buildProfileItem(
                      'Phone',
                      user.phone ?? 'N/A',
                      Icons.phone_outlined,
                    ),
                    _buildProfileItem(
                      'Address',
                      user.address ?? 'N/A',
                      Icons.location_on_outlined,
                    ),
                  ]),
                  const SizedBox(height: 24),
                  _buildProfileSection('Emergency Contact', [
                    _buildProfileItem(
                      'Name',
                      user.emergencyContact ?? 'N/A',
                      Icons.contact_emergency_outlined,
                    ),
                    _buildProfileItem(
                      'Phone',
                      user.emergencyPhone ?? 'N/A',
                      Icons.phone_callback_outlined,
                    ),
                  ]),
                ],
              ),
            ),
    );
  }

  Widget _buildProfileSection(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2D2D2D),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Colors.grey[200]!),
          ),
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _buildProfileItem(String label, String value, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF2D2D2D), size: 22),
      title: Text(
        label,
        style: const TextStyle(fontSize: 14, color: Colors.grey),
      ),
      subtitle: Text(
        value,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Colors.black87,
        ),
      ),
    );
  }
}
