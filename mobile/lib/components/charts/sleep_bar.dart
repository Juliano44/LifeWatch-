import 'package:flutter/material.dart';

class SleepStage {
  const SleepStage(this.label, this.value, this.color);

  final String label;
  final double value;
  final Color color;
}

/// Barra horizontal com os estágios do sono.
int _flex(double value) {
  final f = (value * 1000).round();
  return f < 1 ? 1 : f;
}

class SleepBar extends StatelessWidget {
  const SleepBar({
    super.key,
    required this.stages,
    this.width = 90,
    this.height = 24,
  });

  final List<SleepStage> stages;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final visible = stages.where((s) => s.value > 0).toList();
    return Semantics(
      label: 'Gráfico de estágios do sono',
      child: ClipRRect(
        borderRadius: BorderRadius.circular(height / 2),
        child: SizedBox(
          width: width,
          height: height,
          child: Row(
            children: [
              for (final s in visible)
                Expanded(
                  flex: _flex(s.value),
                  child: ColoredBox(
                    color: s.color,
                    child: const SizedBox.expand(),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
