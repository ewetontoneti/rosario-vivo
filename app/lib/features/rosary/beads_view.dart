import 'package:flutter/material.dart';

import 'rosary_script.dart';

enum _Bead { done, current, todo }

/// Contas da dezena (ou as 3 da abertura). Nada nos outros passos.
class BeadsView extends StatelessWidget {
  const BeadsView({super.key, required this.step, this.muted = false});
  final RosaryStep step;

  /// Modo igreja: contas em cinza.
  final bool muted;

  List<_Bead>? _beads() {
    final s = step;
    if (s.intro != null) {
      return [
        for (var i = 1; i <= 3; i++)
          i < s.intro!
              ? _Bead.done
              : (i == s.intro ? _Bead.current : _Bead.todo),
      ];
    }
    if (s.mystery == null) return null;
    if (s.bead != null) {
      return [
        for (var i = 1; i <= 10; i++)
          i < s.bead! ? _Bead.done : (i == s.bead ? _Bead.current : _Bead.todo),
      ];
    }
    // Depois das 10 contas (Glória, Ó meu Jesus) todas estão rezadas.
    final after = s.prayerId == 'gloria' || s.prayerId == 'o_meu_jesus';
    return List.filled(10, after ? _Bead.done : _Bead.todo);
  }

  @override
  Widget build(BuildContext context) {
    final beads = _beads();
    if (beads == null) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    final fill = muted ? const Color(0xFF6E6E6E) : scheme.primary;
    final ring = muted ? const Color(0xFF8A8A8A) : const Color(0xFFD4A64A);
    return ExcludeSemantics(
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 6,
        runSpacing: 6,
        children: [
          for (final (i, b) in beads.indexed)
            Container(
              key: Key('bead-${i + 1}-${b.name}'),
              width: b == _Bead.current ? 34 : 28,
              height: b == _Bead.current ? 34 : 28,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: b == _Bead.todo ? Colors.transparent : fill,
                border: Border.all(
                  color: b == _Bead.current ? ring : fill,
                  width: b == _Bead.current ? 4 : 2,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
