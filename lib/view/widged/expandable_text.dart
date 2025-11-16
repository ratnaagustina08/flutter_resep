import 'package:flutter/material.dart';

class ExpandableText extends StatefulWidget {
  final String text;
  final int trimLength;
  final TextStyle? style;
  final TextAlign? textAlign;
  final Color? linkColor;

  /// Callback saat tombol "Read more" ditekan (opsional)
  final VoidCallback? onReadMore;

  const ExpandableText({
    super.key,
    required this.text,
    this.trimLength = 150,
    this.style,
    this.textAlign,
    this.linkColor,
    this.onReadMore,
  });

  @override
  State<ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final text = widget.text;
    final trimLength = widget.trimLength;
    final shouldTrim = text.length > trimLength;

    final displayText = (!_expanded && shouldTrim)
        ? (text.substring(0, trimLength) + '...')
        : text;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          displayText,
          style: widget.style,
          textAlign: widget.textAlign,
        ),

        if (shouldTrim)
          Align(
            alignment: Alignment.center,
            child: TextButton(
              onPressed: () {
                // Jika pengguna menekan "Read more" dan callback ada → panggil halaman detail
                if (!_expanded && widget.onReadMore != null) {
                  widget.onReadMore!();
                  return; // jangan lanjut expand
                }

                // Jika tidak ada callback → Expand biasa
                setState(() {
                  _expanded = !_expanded;
                });
              },
              child: Text(
                _expanded ? 'Read less' : 'Read more',
                style: TextStyle(
                  color:
                      widget.linkColor ?? Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
