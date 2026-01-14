import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:my_flutter_app/features/sounds/domain/entities/sound.dart';

class SoundCard extends StatefulWidget {
  final Sound sound;
  final int index;

  const SoundCard({super.key, required this.sound, this.index = 0});

  @override
  State<SoundCard> createState() => _SoundCardState();
}

class _SoundCardState extends State<SoundCard> {
  bool _isVisible = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: widget.index * 100), () {
      if (mounted) {
        setState(() {
          _isVisible = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: _isVisible ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
      child: AnimatedSlide(
        offset: _isVisible ? Offset.zero : const Offset(0, 0.2),
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutCubic,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Section - Square with high rounded corners
            AspectRatio(
              aspectRatio: 1.0,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: widget._buildImage(
                  widget.sound.imageUrl,
                  widget.sound.category,
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Text Section (Outside and below the image)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.sound.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.3,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.sound.subtitle,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.5),
                      fontSize: 13,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.sound.duration,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.3),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

extension on SoundCard {
  Widget _buildImage(String imageUrl, String category) {
    bool isNetwork = imageUrl.startsWith('http');

    if (isNetwork) {
      return CachedNetworkImage(
        imageUrl: imageUrl,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        placeholder: (context, url) => Container(
          decoration: BoxDecoration(
            gradient: _getGradientForCategory(category),
          ),
          child: const Center(
            child: CircularProgressIndicator(
              color: Colors.white24,
              strokeWidth: 2,
            ),
          ),
        ),
        errorWidget: (context, url, error) => Container(
          decoration: BoxDecoration(
            gradient: _getGradientForCategory(category),
          ),
          child: const Center(
            child: Icon(Icons.music_note, color: Colors.white24, size: 40),
          ),
        ),
      );
    }

    return Image.asset(
      imageUrl,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          decoration: BoxDecoration(
            gradient: _getGradientForCategory(category),
          ),
          child: const Center(
            child: Icon(Icons.music_note, color: Colors.white24, size: 40),
          ),
        );
      },
    );
  }

  LinearGradient _getGradientForCategory(String category) {
    final cat = category.toLowerCase();
    if (cat.contains('relax')) {
      return const LinearGradient(
        colors: [Color(0xFF4A90A4), Color(0xFF2C5F6F)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    } else if (cat.contains('focus')) {
      return const LinearGradient(
        colors: [Color(0xFF5E92F3), Color(0xFF0047AB)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    } else if (cat.contains('sleep')) {
      return const LinearGradient(
        colors: [Color(0xFF1A1F3A), Color(0xFF0A0E27)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    } else if (cat.contains('balance')) {
      return const LinearGradient(
        colors: [Color(0xFFD4AF87), Color(0xFF87CEEB)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    }
    return const LinearGradient(
      colors: [Color(0xFF7CB342), Color(0xFF4A7C59)],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    );
  }
}
