import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:overgate/static/app_colors.dart';
import 'package:overgate/static/text_styles.dart';

class AnimatedBottomNavigationBar extends ConsumerStatefulWidget {
  const AnimatedBottomNavigationBar({super.key});

  @override
  ConsumerState<AnimatedBottomNavigationBar> createState() =>
      _AnimatedBottomNavigationBarState();
}

class _AnimatedBottomNavigationBarState
    extends ConsumerState<AnimatedBottomNavigationBar>
    with TickerProviderStateMixin {
  int _selectedIndex = 0;
  int _previousIndex = 0;
  final int _tabCount = 4;

  late AnimationController _iconDuringMoveController;
  late AnimationController _iconShakeController;
  late Animation<double> _iconDuringMove;
  late Animation<double> _iconShake;

  final List<String> _routes = [
    '/home',
    '/profile',
    '/history',
    '/settings',
  ];

  @override
  void initState() {
    super.initState();
    _iconDuringMoveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _iconShakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _setupAnimations(1);
  }

  double calculateAlignment(int index) {
    switch (index) {
      case 0:
        return -0.86;
      case 1:
        return -0.30;
      case 2:
        return 0.25;
      default:
        return 0.83;
    }
  }

  void _setupAnimations(int direction) {
    _iconDuringMove = Tween<double>(begin: 0.0, end: -6.0 * direction).animate(
      CurvedAnimation(parent: _iconDuringMoveController, curve: Curves.easeOut),
    );

    _iconShake =
        TweenSequence([
          TweenSequenceItem(
            tween: Tween(begin: -4.0 * direction, end: 0.0 * direction),
            weight: 1,
          ),
        ]).animate(
          CurvedAnimation(
            parent: _iconShakeController,
            curve: Curves.decelerate,
          ),
        );
  }

  void _onTabTapped(int index) async{

    final direction = (_selectedIndex - _previousIndex) >= 0 ? 1 : -1;
    _setupAnimations(direction);
    _iconDuringMoveController.forward(from: 0);

    context.go(_routes[index], extra: {'isBackButton': false});
  }

  @override
  void dispose() {
    _iconDuringMoveController.dispose();
    _iconShakeController.dispose();
    super.dispose();
  }




  @override
  Widget build(BuildContext context) {

    final location = GoRouter.of(context).state.path;
    var selectedIndexCurrent = _routes.indexWhere((r) => location!.startsWith(r));
    if (selectedIndexCurrent != -1) _selectedIndex = selectedIndexCurrent;

    return SizedBox(
      height: 70,
      child: Stack(
        children: [
          Container(
            height: 70,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -2)
                ),
              ],
            ),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(_tabCount, (index) {
                final isSelected = _selectedIndex == index;
                return GestureDetector(
                  onTap: () => _onTabTapped(index),
                  child: Column(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        color: Colors.transparent,
                        child: AnimatedOpacity(
                          duration: const Duration(milliseconds: 300),
                          opacity: isSelected ? 0.0 : 1.0,
                          child: AnimatedScale(
                            scale: isSelected ? 0.5 : 1.0,
                            duration: const Duration(milliseconds: 300),
                            child: Icon(
                              _getIconForIndex(index),
                              color: Colors.grey,
                              size: 30,
                            ),
                          ),
                        ),
                      ),
                      Text(_getLabelForIndex(index),style: index==_selectedIndex?TextStyles.indigoAccent_11_400:TextStyles.black_11_400)
                    ],
                  ),
                );
              }),
            ),
          ),

          // кружок
          AnimatedAlign(
            alignment: Alignment(calculateAlignment(_selectedIndex), 0),
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            onEnd: () {
              _iconShakeController.forward(from: 0);
            },
            child: Transform.translate(
              offset: const Offset(0, -8),
              child: InkWell(
                  onTap: () => _onTabTapped(_selectedIndex),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                        color: Colors.indigoAccent,
                        shape: BoxShape.circle,
                    ),
                    child: AnimatedBuilder(
                      animation: Listenable.merge([
                        _iconDuringMoveController,
                        _iconShakeController,
                      ]),
                      builder: (context, child) {
                        double offset = 0;
                        if (_iconDuringMoveController.isAnimating) {
                          offset = _iconDuringMove.value;
                        } else if (_iconShakeController.isAnimating) {
                          offset = _iconShake.value;
                        }
                        return Transform.translate(
                          offset: Offset(offset, 0),
                          child: child,
                        );
                      },
                      child: Icon(
                        _getIconForIndex(_selectedIndex),
                        color: AppColors.white,
                      ),
                    ),
                  )),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconForIndex(int index) {
    switch (index) {
      case 0:
        return Icons.home;
      case 1:
        return Icons.person;
      case 2:
        return Icons.list_alt;
      default:
        return Icons.settings;
    }
  }

  String _getLabelForIndex(int index) {
    switch (index) {
      case 0:
        return "Главная";
      case 1:
        return "Профиль";
      case 2:
        return "История";
      case 3:
        return "Настройки";
      default:
        return "";
    }
  }
}
