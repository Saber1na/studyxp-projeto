import 'package:flutter/material.dart';
import 'package:studyxp_app/screens/main_screen.dart';

class AvatarBuilderScreen extends StatefulWidget {
  const AvatarBuilderScreen({super.key});

  @override
  State<AvatarBuilderScreen> createState() => _AvatarBuilderScreenState();
}

class _AvatarBuilderScreenState extends State<AvatarBuilderScreen> {
  Color _skinColor = const Color(0xFFF2C8AD);
  Color _hairColor = const Color(0xFF3B3B3B);
  final List<Color> _skinTones = [
    const Color(0xFFF2C8AD),
    const Color(0xFFDEAC8B),
    const Color(0xFF916345),
    const Color(0xFF4A3125),
  ];
  final List<Color> _hairColors = [
    const Color(0xFF3B3B3B),
    const Color(0xFFD4A168),
    const Color(0xFFF9E8C5),
    Colors.red,
    Colors.blue,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personalize seu Avatar'),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const MainScreen()),
                (Route<dynamic> route) => false,
              );
            },
            child: Text(
              'Concluir',
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 20),
          Expanded(
            flex: 2,
            child: Center(
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  shape: BoxShape.circle,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned(
                      bottom: 0,
                      child: CircleAvatar(
                        radius: 70,
                        backgroundColor: _skinColor,
                      ),
                    ),
                    Positioned(
                      top: 10,
                      child: CircleAvatar(
                        radius: 60,
                        backgroundColor: _hairColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Tom de Pele',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 50,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children:
                            _skinTones
                                .map(
                                  (color) => _buildColorChoiceChip(
                                    color,
                                    _skinColor,
                                    (newColor) {
                                      setState(() {
                                        _skinColor = newColor;
                                      });
                                    },
                                  ),
                                )
                                .toList(),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Cor do Cabelo',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 50,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children:
                            _hairColors
                                .map(
                                  (color) => _buildColorChoiceChip(
                                    color,
                                    _hairColor,
                                    (newColor) {
                                      setState(() {
                                        _hairColor = newColor;
                                      });
                                    },
                                  ),
                                )
                                .toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColorChoiceChip(
    Color color,
    Color groupValue,
    Function(Color) onSelected,
  ) {
    bool isSelected = color == groupValue;
    return GestureDetector(
      onTap: () => onSelected(color),
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border:
              isSelected
                  ? Border.all(
                    color: Theme.of(context).colorScheme.primary,
                    width: 3,
                  )
                  : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
      ),
    );
  }
}
