import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:saude_mobile/styles/app_palette.dart';

class UserAvatar extends StatelessWidget {
  const UserAvatar({
    super.key,
    required this.initials,
    this.photoBase64 = '',
    this.size = 64,
    this.ring = false,
  });

  final String initials;
  final String photoBase64;
  final double size;
  final bool ring; // contorno azul (usado na tela de perfil)

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    ImageProvider? image;
    if (photoBase64.isNotEmpty) {
      try {
        image = MemoryImage(base64Decode(photoBase64));
      } catch (_) {
        image = null;
      }
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: Brand.gradientAvatar,
        border: Border.all(
          color: ring ? Brand.blue : p.bgCard,
          width: ring ? 2.5 : 3,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x598861E8),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      alignment: Alignment.center,
      child: image != null
          ? Image(
              image: image,
              width: size,
              height: size,
              fit: BoxFit.cover,
              gaplessPlayback: true,
            )
          : Text(
              initials,
              style: TextStyle(
                color: Colors.white,
                fontSize: size * 0.39,
                fontWeight: FontWeight.w700,
              ),
            ),
    );
  }
}
