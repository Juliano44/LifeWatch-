import 'package:flutter/material.dart';
import 'package:saude_mobile/components/panel.dart';
import 'package:saude_mobile/styles/app_palette.dart';

class _Person {
  const _Person(this.name, this.role, this.initials, this.color);

  final String name;
  final String role;
  final String initials;
  final Color color;
}

const _sharedWith = [
  _Person('Dra. Helena Martins', 'Cardiologista', 'HM', Brand.red),
  _Person('Marcos Silva', 'Familiar', 'MS', Brand.blue),
];

const _sharingYou = [_Person('Joana Alves', 'Mãe', 'JA', Brand.purple)];

class SharingPage extends StatelessWidget {
  const SharingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: Brand.blue,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(Icons.group, size: 26, color: Colors.white),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Compartilhamento',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.2,
                      color: p.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Escolha com quem seus dados de saúde são compartilhados.',
                    style: TextStyle(fontSize: 13, color: p.textSecondary),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Panel(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Você está compartilhando com',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: p.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              for (var i = 0; i < _sharedWith.length; i++)
                _PersonRow(
                  person: _sharedWith[i],
                  last: i == _sharedWith.length - 1,
                ),
              const SizedBox(height: 8),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add, size: 18),
                label: const Text(
                  'Compartilhar com alguém',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                style: TextButton.styleFrom(foregroundColor: p.textLink),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Panel(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Compartilhando com você',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: p.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              for (var i = 0; i < _sharingYou.length; i++)
                _PersonRow(
                  person: _sharingYou[i],
                  last: i == _sharingYou.length - 1,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PersonRow extends StatelessWidget {
  const _PersonRow({required this.person, required this.last});

  final _Person person;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: last ? null : Border(bottom: BorderSide(color: p.borderSubtle)),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: person.color,
            ),
            child: Text(
              person.initials,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  person.name,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: p.textPrimary,
                  ),
                ),
                Text(
                  person.role,
                  style: TextStyle(fontSize: 12.5, color: p.textSecondary),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0x1F32C673),
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Text(
              'Ativo',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Brand.green,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
