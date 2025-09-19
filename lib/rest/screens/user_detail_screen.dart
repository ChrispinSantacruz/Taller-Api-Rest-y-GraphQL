import 'package:app_graphql/rest/models/user.dart';
import 'package:flutter/material.dart';

class UserDetailScreen extends StatelessWidget {
  final Pokemon user;

  const UserDetailScreen(this.user, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(user.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (user.spriteUrl != null)
              Center(
                child: Image.network(user.spriteUrl!),
              ),
            const SizedBox(height: 16.0),
            _buildInfoCard('Pokémon Information', [
              _buildInfoRow('Name', user.name),
              _buildInfoRow('ID', '${user.id}'),
              _buildInfoRow('Height', '${user.height}'),
              _buildInfoRow('Weight', '${user.weight}'),
              _buildInfoRow('Types', user.types.join(', ')),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, List<Widget> children) {
    return Card(
      elevation: 2.0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16.0),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120.0,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
