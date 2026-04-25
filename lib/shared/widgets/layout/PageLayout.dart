import 'package:flutter/material.dart';
import 'package:upload_rapid/shared/widgets/layout/footer.dart';
import 'package:upload_rapid/core/providers/langprovider.dart';
import 'package:provider/provider.dart';

// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;

class PageLayout extends StatefulWidget {
  final Widget child;
  final bool useScroll;

  const PageLayout({super.key, required this.child, this.useScroll = true});

  @override
  State<PageLayout> createState() => _PageLayoutState();
}

class _PageLayoutState extends State<PageLayout> {
  final ScrollController _scrollController = ScrollController();
  html.EventListener? _keyListener;

  @override
  void initState() {
    super.initState();

    _keyListener = (event) {
      if (event is html.KeyboardEvent) {
        if (!_scrollController.hasClients) return;

        // FIX: verifye si fokis a sou yon input — si wi, pa scroll
        // Evite konfli lè itilizatè ap tape nan yon TextFormField
        final activeElement = html.document.activeElement;
        final isTyping =
            activeElement is html.InputElement ||
            activeElement is html.TextAreaElement;
        if (isTyping) return;

        switch (event.key) {
          case 'ArrowDown':
            event.preventDefault(); // evite scroll natif natal browser
            _scroll(80);
            break;
          case 'ArrowUp':
            event.preventDefault();
            _scroll(-80);
            break;
          case 'PageDown':
            event.preventDefault();
            _scroll(300);
            break;
          case 'PageUp':
            event.preventDefault();
            _scroll(-300);
            break;
          case ' ':
            // FIX: Space sèlman si pa nan yon input — evite konfli bouton
            if (!isTyping) {
              event.preventDefault();
              _scroll(200);
            }
            break;
        }
      }
    };

    html.window.addEventListener('keydown', _keyListener!);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    if (_keyListener != null) {
      html.window.removeEventListener('keydown', _keyListener!);
    }
    super.dispose();
  }

  void _scroll(double offset) {
    if (!_scrollController.hasClients) return;

    final newOffset = (_scrollController.offset + offset).clamp(
      0.0,
      _scrollController.position.maxScrollExtent,
    );

    _scrollController.animateTo(
      newOffset,
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    context.watch<LangProvider>();

    if (widget.useScroll) {
      return CustomScrollView(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          const SliverToBoxAdapter(child: SizedBox(height: 80)),
          SliverToBoxAdapter(
            child: Center(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 1200),
                width: double.infinity,
                child: widget.child,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: Footer()),
        ],
      );
    }

    return Column(
      children: [
        const SizedBox(height: 80),
        Expanded(
          child: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 1200),
              width: double.infinity,
              child: widget.child,
            ),
          ),
        ),
        const Footer(),
      ],
    );
  }
}
