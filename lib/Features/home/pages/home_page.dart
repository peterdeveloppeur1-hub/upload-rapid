import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:upload_rapid/shared/widgets/layout/footer.dart';
import 'package:upload_rapid/Features/home/widget/hero_section.dart';
import 'package:upload_rapid/core/providers/langprovider.dart';
import 'package:upload_rapid/core/services/langservices.dart';
import 'package:upload_rapid/core/utils/Items.dart';
import 'package:upload_rapid/Features/home/widget/kad_image.dart';

// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final ScrollController _scrollController = ScrollController();
  html.EventListener? _keyListener;

  @override
  void initState() {
    super.initState();

    _keyListener = (event) {
      if (event is html.KeyboardEvent) {
        if (!_scrollController.hasClients) return;

        final activeElement = html.document.activeElement;
        final isTyping =
            activeElement is html.InputElement ||
            activeElement is html.TextAreaElement;
        if (isTyping) return;

        switch (event.key) {
          case 'ArrowDown':
            event.preventDefault();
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
            event.preventDefault();
            _scroll(200);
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

    double width = MediaQuery.of(context).size.width;
    int crosscount = width <= 880 ? 1 : 2;

    final lisItems = Items().ItemsYo(context);

    return CustomScrollView(
      controller: _scrollController,
      slivers: [
        const SliverToBoxAdapter(child: SizedBox(height: 80)),
        const SliverToBoxAdapter(child: SelectionArea(child: Hero_section())),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 30),
            child: SelectionArea(
              child: Column(
                children: [
                  Text(
                    Langservices.traduir('why_choose'),
                    style: const TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(Langservices.traduir('solution_desc')),
                ],
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(50),
          sliver: SliverGrid(
            delegate: SliverChildBuilderDelegate((context, i) {
              return FeatureCard(
                iconBg1: lisItems[i][0],
                iconBg2: lisItems[i][1],
                title: lisItems[i][2],
                subTitle: lisItems[i][3],
                image: lisItems[i][4],
                icon: lisItems[i][5],
              );
            }, childCount: lisItems.length),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crosscount,
              mainAxisSpacing: 30,
              crossAxisSpacing: 30,
              mainAxisExtent: 450,
            ),
          ),
        ),
        const SliverToBoxAdapter(child: Footer()),
      ],
    );
  }
}
