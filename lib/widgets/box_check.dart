import 'package:material_ui/material_ui.dart';
import 'package:qweqwe_ui/qweqwe_ui.dart';

class InteractiveTwoSquares extends StatefulWidget {
  const InteractiveTwoSquares({super.key});

  @override
  State<InteractiveTwoSquares> createState() => _InteractiveTwoSquaresState();
}

class _InteractiveTwoSquaresState extends State<InteractiveTwoSquares> {
  bool _isFirstChecked = true;
  bool _isSecondChecked = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        PinkCheckboxButton(
          isChecked: _isFirstChecked,
          onTap: () {
            setState(() {
              _isFirstChecked = !_isFirstChecked;
            });
          },
        ),
        const SizedBox(height: 24),
        PinkCheckboxButton(
          isChecked: _isSecondChecked,
          onTap: () {
            setState(() {
              _isSecondChecked = !_isSecondChecked;
            });
          },
        ),
      ],
    );
  }
}

class PinkCheckboxButton extends StatelessWidget {
  final bool isChecked;
  final VoidCallback onTap;

  const PinkCheckboxButton({
    super.key,
    required this.isChecked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.accent,
            width: 2.0,
          ),
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: isChecked
            ? const Icon(
                Icons.check,
                color: AppColors.accent,
                size: 20,
              )
            : null,
      ),
    );
  }
}
