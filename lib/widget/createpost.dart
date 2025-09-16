import 'package:flutter/material.dart';

class Createpost extends StatelessWidget {
  final TextEditingController? controller;
  final VoidCallback? onPost;
  const Createpost({super.key, this.controller, this.onPost});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPost,
      child: ListTile(
        leading: const CircleAvatar(
          backgroundImage: AssetImage('assets/profile/prof1.jpg'),
        ),
        title: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: "What's on your mind?",
            border: InputBorder.none,
          ),
        ),
        trailing: IconButton(icon: const Icon(Icons.image), onPressed: onPost),
      ),
    );
  }
}
