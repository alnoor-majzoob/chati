import 'package:chati/utils/build_context_ext.dart';
import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Alnoor Majzoob'),
        backgroundColor: Colors.transparent,
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _save,
            icon: const Icon(Icons.save),
          ),
          const SizedBox(
            width: 15,
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            Stack(
              children: [
                const CircleAvatar(
                  radius: 65,
                ),
                Positioned(
                  top: 0,
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: IconButton(
                    onPressed: _selectImage,
                    icon: Icon(
                      Icons.image_rounded,
                      color: context.colorScheme.primary.withOpacity(
                        0.5,
                      ),
                      size: 45,
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(
              height: 15,
            ),
            const ListTile(
              title: Text('Bio'),
              subtitle: Text('Urgent calls only'),
            )
          ],
        ),
      ),
    );
  }

  void _save() {}

  void _selectImage() {}
}
