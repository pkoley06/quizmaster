import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class AppNavItem {
  const AppNavItem({required this.icon, required this.label});
  final IconData icon;
  final String label;
}

/// Bottom bar from the reference: Home | raised gradient Quick button | History.
/// [selectedIndex] is 0 (home) or 1 (history); [onQuick] starts a quick quiz.
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.home,
    required this.quick,
    required this.history,
    required this.selectedIndex,
    required this.onSelect,
    required this.onQuick,
  });

  final AppNavItem home, quick, history;
  final int selectedIndex;
  final ValueChanged<int> onSelect;
  final VoidCallback onQuick;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: c.card,
        border: Border(top: BorderSide(color: c.border)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 68,
          child: Row(children: [
            Expanded(
              child: _Item(
                  item: home, selected: selectedIndex == 0, onTap: () => onSelect(0)),
            ),
            Expanded(child: _QuickButton(item: quick, onTap: onQuick)),
            Expanded(
              child: _Item(
                  item: history, selected: selectedIndex == 1, onTap: () => onSelect(1)),
            ),
          ]),
        ),
      ),
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({required this.item, required this.selected, required this.onTap});
  final AppNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    final color = selected ? c.brand : c.textSubtle;
    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 64,
            height: 32,
            decoration: BoxDecoration(
              color: selected ? c.brandSoft : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            child: Icon(item.icon, color: color, size: 22),
          ),
          const SizedBox(height: 2),
          Text(item.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, color: color)),
        ]),
      ),
    );
  }
}

class _QuickButton extends StatelessWidget {
  const _QuickButton({required this.item, required this.onTap});
  final AppNavItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.appColors;
    return Semantics(
      button: true,
      label: item.label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Stack(clipBehavior: Clip.none, alignment: Alignment.center, children: [
          Positioned(
            top: -22,
            child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                gradient: c.gradient,
                borderRadius: BorderRadius.circular(AppRadius.lg - 2),
                border: Border.all(color: c.card, width: 4),
                boxShadow: c.brandShadow,
              ),
              child: Icon(item.icon, color: Colors.white, size: 26),
            ),
          ),
          Positioned(
            bottom: 8,
            child: Text(item.label,
                style: TextStyle(
                    fontSize: 11.5, fontWeight: FontWeight.w800, color: c.brand)),
          ),
        ]),
      ),
    );
  }
}
