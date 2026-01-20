import 'package:flutter/material.dart';

class PowerScreen extends StatefulWidget {
  const PowerScreen({super.key});

  @override
  State<PowerScreen> createState() => _PowerScreenState();
}

class _PowerScreenState extends State<PowerScreen> {
  final Map<String, PowerStationData> _powerStations = {
    'Main': PowerStationData(
      powerLevel: 0.85,
      inputLevel: 1.0,
      outputLevel: 0.2,
      isCharging: false,
      isOn: true,
    ),
    'Shower': PowerStationData(
      powerLevel: 0.42,
      inputLevel: 3.2,
      outputLevel: 0.0,
      isCharging: true,
      isOn: true,
    ),
    'Cabin 1': PowerStationData(
      powerLevel: 0.17,
      inputLevel: 0.0,
      outputLevel: 1.8,
      isCharging: false,
      isOn: true,
    ),
    'Cabin 2': PowerStationData(
      powerLevel: 0.91,
      inputLevel: 0.0,
      outputLevel: 0.5,
      isCharging: false,
      isOn: true,
    ),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A1A1A),
                        border: Border.all(
                          color: const Color(0xFF333333),
                          width: 1,
                        ),
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        color: Color(0xFFE0E0E0),
                        size: 20,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Text(
                    'POWER',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFE0E0E0),
                      letterSpacing: 2.0,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Icon(
                    Icons.bolt,
                    color: Color(0xFFE0E0E0),
                    size: 24,
                  ),
                ],
              ),
              const SizedBox(height: 40),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.85,
                  ),
                  itemCount: _powerStations.length,
                  itemBuilder: (context, index) {
                    final stationName = _powerStations.keys.elementAt(index);
                    final stationData = _powerStations[stationName]!;
                    return _PowerStationCard(
                      name: stationName,
                      powerLevel: stationData.powerLevel,
                      inputLevel: stationData.inputLevel,
                      outputLevel: stationData.outputLevel,
                      isCharging: stationData.isCharging,
                      isOn: stationData.isOn,
                      onToggleChanged: (value) {
                        setState(() {
                          _powerStations[stationName] = PowerStationData(
                            powerLevel: stationData.powerLevel,
                            inputLevel: stationData.inputLevel,
                            outputLevel: value ? stationData.outputLevel : 0.0,
                            isCharging: stationData.isCharging,
                            isOn: value,
                          );
                        });
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PowerStationData {
  final double powerLevel;
  final double inputLevel;
  final double outputLevel;
  final bool isCharging;
  final bool isOn;

  PowerStationData({
    required this.powerLevel,
    required this.inputLevel,
    required this.outputLevel,
    required this.isCharging,
    required this.isOn,
  });
}

class _PowerStationCard extends StatefulWidget {
  final String name;
  final double powerLevel;
  final double inputLevel;
  final double outputLevel;
  final bool isCharging;
  final bool isOn;
  final ValueChanged<bool> onToggleChanged;

  const _PowerStationCard({
    required this.name,
    required this.powerLevel,
    required this.inputLevel,
    required this.outputLevel,
    required this.isCharging,
    required this.isOn,
    required this.onToggleChanged,
  });

  @override
  State<_PowerStationCard> createState() => _PowerStationCardState();
}

class _PowerStationCardState extends State<_PowerStationCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasInput = widget.inputLevel > 0;
    final hasOutput = widget.outputLevel > 0;
    final maxLevel =
        (widget.inputLevel + widget.outputLevel).clamp(0.0, 5.0).toDouble();
    final inputNormalized = maxLevel > 0 ? widget.inputLevel / maxLevel : 0.0;
    final outputNormalized = maxLevel > 0 ? widget.outputLevel / maxLevel : 0.0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        border: Border.all(
          color: const Color(0xFF333333),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                widget.name.toUpperCase(),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFE0E0E0),
                  letterSpacing: 1.5,
                ),
              ),
              Switch(
                value: widget.isOn,
                onChanged: widget.onToggleChanged,
                activeColor: const Color(0xFFE0E0E0),
                activeTrackColor: const Color(0xFF666666),
                inactiveThumbColor: const Color(0xFF666666),
                inactiveTrackColor: const Color(0xFF333333),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Power Level
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${(widget.powerLevel * 100).toInt()}%',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: widget.powerLevel < 0.20
                            ? const Color(0xFFFFA000)
                            : const Color(0xFFE0E0E0),
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      height: 8,
                      decoration: BoxDecoration(
                        color: const Color(0xFF333333),
                        border: Border.all(
                          color: const Color(0xFF666666),
                          width: 1,
                        ),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: widget.powerLevel,
                        child: Container(
                          color: widget.powerLevel < 0.20
                              ? const Color(0xFFFFA000)
                              : const Color(0xFFE0E0E0),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Input/Output Flow
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Input
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.arrow_downward,
                          size: 12,
                          color: hasInput
                              ? const Color(0xFF4CAF50)
                              : const Color(0xFF666666),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'INPUT',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            color: hasInput
                                ? const Color(0xFF4CAF50)
                                : const Color(0xFF666666),
                            letterSpacing: 1.0,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${widget.inputLevel.toStringAsFixed(1)} kW',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: hasInput
                            ? const Color(0xFF4CAF50)
                            : const Color(0xFF666666),
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      height: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xFF333333),
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: Stack(
                        children: [
                          if (hasInput)
                            AnimatedBuilder(
                              animation: _animationController,
                              builder: (context, child) {
                                return CustomPaint(
                                  size: Size.infinite,
                                  painter: _FlowPainter(
                                    direction: FlowDirection.down,
                                    progress: _animationController.value,
                                    intensity: inputNormalized,
                                    color: const Color(0xFF4CAF50),
                                  ),
                                );
                              },
                            ),
                          FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: inputNormalized,
                            child: Container(
                              decoration: BoxDecoration(
                                color: hasInput
                                    ? const Color(0xFF4CAF50)
                                    : const Color(0xFF333333),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              // Output
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'OUTPUT',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            color: hasOutput
                                ? const Color(0xFF4A90E2)
                                : const Color(0xFF666666),
                            letterSpacing: 1.0,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.arrow_upward,
                          size: 12,
                          color: hasOutput
                              ? const Color(0xFF4A90E2)
                              : const Color(0xFF666666),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${widget.outputLevel.toStringAsFixed(1)} kW',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: hasOutput
                            ? const Color(0xFF4A90E2)
                            : const Color(0xFF666666),
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      height: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xFF333333),
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: Stack(
                        children: [
                          if (hasOutput)
                            AnimatedBuilder(
                              animation: _animationController,
                              builder: (context, child) {
                                return CustomPaint(
                                  size: Size.infinite,
                                  painter: _FlowPainter(
                                    direction: FlowDirection.up,
                                    progress: _animationController.value,
                                    intensity: outputNormalized,
                                    color: const Color(0xFF4A90E2),
                                  ),
                                );
                              },
                            ),
                          FractionallySizedBox(
                            alignment: Alignment.centerRight,
                            widthFactor: outputNormalized,
                            child: Container(
                              decoration: BoxDecoration(
                                color: hasOutput
                                    ? const Color(0xFF4A90E2)
                                    : const Color(0xFF333333),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

enum FlowDirection { up, down }

class _FlowPainter extends CustomPainter {
  final FlowDirection direction;
  final double progress;
  final double intensity;
  final Color color;

  _FlowPainter({
    required this.direction,
    required this.progress,
    required this.intensity,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (intensity == 0) return;

    final paint = Paint()
      ..color = color.withOpacity(0.6)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final spacing = 8.0;
    final numSegments = (size.width / spacing).ceil();
    final offset = (progress * spacing * 2) % (spacing * 2);

    for (int i = -1; i <= numSegments; i++) {
      final x = i * spacing + offset;
      if (x < 0 || x > size.width) continue;

      final y1 = direction == FlowDirection.down ? 0.0 : size.height;
      final y2 = direction == FlowDirection.down ? size.height : 0.0;

      canvas.drawLine(
        Offset(x, y1),
        Offset(x, y2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_FlowPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.intensity != intensity;
  }
}
