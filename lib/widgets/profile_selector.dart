import 'package:flutter/material.dart';

class ProfileSelector extends StatefulWidget {
  final Function(String) onSelected;
  const ProfileSelector({required this.onSelected, super.key});

  @override
  State<ProfileSelector> createState() => _ProfileSelectorState();
}

class _ProfileSelectorState extends State<ProfileSelector> {
  final List<String> images = [
    'assets/perfil1.png',
    'assets/perfil2.png',
    'assets/perfil3.png'
  ];
  String? selected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      children: images.map((img) {
        return GestureDetector(
          onTap: () {
            setState(() => selected = img);
            widget.onSelected(img);
          },
          child: CircleAvatar(
            radius: 35,
            backgroundColor: selected == img ? Colors.green[300] : Colors.grey[300],
            child: CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage(img),
            ),
          ),
        );
      }).toList(),
    );
  }
}
