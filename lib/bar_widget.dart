import 'package:flutter/material.dart';
import 'models.dart';

class BarWidget extends StatelessWidget {
  final List<RangeSegment> segments;
  final double? value; 

  const BarWidget({
    super.key,
    required this.segments,
    required this.value,
  });

  double _totalWidth() => segments.last.end - segments.first.start;

  @override
  Widget build(BuildContext context) {
    final totalRange = _totalWidth();
    final screenWidth = MediaQuery.of(context).size.width;

    return Column(
      children: [
        
        Row(
          children: segments.map((segment) {
            final segmentWidth = segment.end - segment.start;
            return Expanded(
              flex: (segmentWidth * 1000).toInt(),
              child: Align(
                alignment: Alignment.center,
                child: Text(
                  '${segment.start.toInt()} - ${segment.end.toInt()}',
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
                ),
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 4),

        
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: SizedBox(
            height: 30,
            child: Row(
              children: segments.map((segment) {
                final segmentWidth = segment.end - segment.start;
                return Expanded(
                  flex: (segmentWidth * 1000).toInt(),
                  child: Container(
                    color: segment.color,
                    alignment: Alignment.center,
                    child: Text(
                      segment.label,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),

        const SizedBox(height: 4),

        
        SizedBox(
          height: 70,
          child: Stack(
            children: [
              if (value != null)
                Positioned(
                  left: ((value! - segments.first.start) / totalRange) *
                          screenWidth -
                      10,
                  top: 0,
                  child: Column(
                    children: [
                      const Icon(Icons.arrow_drop_up,
                          color: Colors.black, size: 30),
                      Text(
                        value!.toInt().toString(),
                        style: const TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
