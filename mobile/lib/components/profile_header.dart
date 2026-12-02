import 'package:flutter/material.dart';
import 'package:saude_mobile/components/user_avatar.dart';
import 'package:saude_mobile/styles/app_palette.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.name,
    required this.initials,
    required this.photo,
    required this.lastSync,
    required this.onOpenMenu,
    required this.onOpenProfile,
  });

  final String name;
  final String initials;
  final String photo;
  final String? lastSync;
  final VoidCallback onOpenMenu;
  final VoidCallback onOpenProfile;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: p.headerGradient,
        ),
      ),
      child: Row(
        children: [
          Material(
            color: p.bgCard,
            shape: const CircleBorder(),
            child: IconButton(
              onPressed: onOpenMenu,
              icon: const Icon(Icons.menu_rounded, size: 20),
              color: p.textPrimary,
              tooltip: 'Abrir menu de categorias',
            ),
          ),
          const SizedBox(width: 12),
          UserAvatar(initials: initials, photoBase64: photo, size: 56),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                    color: p.textPrimary,
                  ),
                ),
                InkWell(
                  onTap: onOpenProfile,
                  borderRadius: BorderRadius.circular(6),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Text(
                      'Perfil ›',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        color: p.textLink,
                      ),
                    ),
                  ),
                ),
                Text(
                  lastSync != null && lastSync!.isNotEmpty
                      ? 'Última sincronização: $lastSync'
                      : 'Ainda sem sincronização',
                  style: TextStyle(fontSize: 13, color: p.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
