import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class TextSlider extends StatefulWidget {
  final List<Map<String, String>> items; // Each item has title & subtitle
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final double borderRadius;
  final Color indicatorColor;
  final double indicatorSize;
  final double screenHeight;
  final double screenWidth;

  const TextSlider({
    Key? key,
    required this.items,
    required this.screenHeight,
    required this.screenWidth,
    this.titleStyle,
    this.subtitleStyle,
    this.borderRadius = 12,
    this.indicatorColor = Colors.blueAccent,
    this.indicatorSize = 30,
  }) : super(key: key);

  @override
  State<TextSlider> createState() => _TextSliderState();
}

class _TextSliderState extends State<TextSlider> {
  int _currentIndex = 0;


  @override
  Widget build(BuildContext context) {
    final h = widget.screenHeight;
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            autoPlay: true,
            enlargeCenterPage: true,
            viewportFraction: 0.9,
            height: h *.11, // adjust height for title + subtitle
            onPageChanged: (index, reason) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
          items: widget.items.map((item) {
            return Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(widget.borderRadius),
              ),
              child: Center(
                child: ListTile(
                  title: Text(
                    item['title'] ?? '',
                    textAlign: TextAlign.center,
                    style: widget.titleStyle ??
                        const TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  subtitle: Text(
                    item['subtitle'] ?? '',
                    textAlign: TextAlign.center,

                    style: widget.subtitleStyle ??
                        const TextStyle(
                          fontSize: 20,
                          color: Colors.grey,
                        ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 55),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.items.length, (index) {
            return Container(
              width: widget.indicatorSize,
              height: 2,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                shape: BoxShape.rectangle,
                color: _currentIndex == index
                    ? widget.indicatorColor
                    : widget.indicatorColor.withOpacity(0.3),
              ),
            );
          }),
        ),
        const SizedBox(height: 55),
      ],
    );
  }
}
