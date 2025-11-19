import 'package:flutter/material.dart';

class GameCard extends StatefulWidget {
  final String gameName;
  final IconData? icon;
  final String? imageAsset;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  const GameCard({
    required this.gameName,
    this.icon,
    required this.imageAsset,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<GameCard> createState() => _GameCardState();
}

class _GameCardState extends State<GameCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _playClickAnimation() {
    _animationController.forward().then((_) {
      _animationController.reverse();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _playClickAnimation();
        widget.onTap();
      },
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: AnimatedContainer(
          width: 140,
          duration: const Duration(milliseconds: 300),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: widget.isSelected
                  ? [Colors.lime.shade300, Colors.green.shade400]
                  : [widget.color.withOpacity(0.9), widget.color],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: widget.isSelected
                  ? Colors.lime.shade100
                  : Colors.transparent,
              width: 3,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.isSelected
                    ? Colors.lime.withOpacity(0.6)
                    : Colors.black.withOpacity(0.25),
                blurRadius: widget.isSelected ? 20 : 10,
                spreadRadius: widget.isSelected ? 2 : 0,
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.12),
                ),
                child: ClipOval(
                  child: widget.imageAsset != null
                      ? Image.asset(
                          widget.imageAsset!,
                          fit: BoxFit.cover,
                          width: 72,
                          height: 72,
                        )
                      : Center(
                          child: Icon(
                            widget.icon ?? Icons.videogame_asset,
                            color: Colors.white,
                            size: 36,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                widget.gameName,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
