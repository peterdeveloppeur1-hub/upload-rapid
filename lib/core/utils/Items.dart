import 'package:flutter/material.dart';
import 'package:upload_rapid/core/services/langservices.dart';
import 'package:upload_rapid/core/providers/langprovider.dart';
import 'package:provider/provider.dart';

class Items {
  List<List<dynamic>> ItemsYo(BuildContext context) {
    context.read<LangProvider>();

    return [
      [
        const Color(0xFFFF9D42),
        const Color(0xFFFF6B00),
        Langservices.traduir('auto_compression'),
        Langservices.traduir('auto_compression_desc'),
        'https://qawtizzaomiskydhlaqx.supabase.co/storage/v1/object/public/images/foto_1.jpeg',
        Icons.flash_on,
      ],

      [
        const Color(0xFFFF4B8B),
        const Color(0xFFFF0000),
        Langservices.traduir('direct_upload'),
        Langservices.traduir('direct_upload_desc'),
        'https://qawtizzaomiskydhlaqx.supabase.co/storage/v1/object/public/images/foto_2.jpeg',
        Icons.smart_display_outlined,
      ],

      [
        const Color(0xFF4BA9FF),
        const Color(0xFF007BFF),
        Langservices.traduir('up_to_50'),
        Langservices.traduir('reduce_size'),
        'https://qawtizzaomiskydhlaqx.supabase.co/storage/v1/object/public/images/foto_3.jpeg',
        Icons.access_time,
      ],

      [
        const Color(0xFF2DDA93),
        const Color(0xFF00B269),
        Langservices.traduir('security'),
        Langservices.traduir('security_desc'),
        'https://qawtizzaomiskydhlaqx.supabase.co/storage/v1/object/public/images/foto_4.jpeg',
        Icons.shield_outlined,
      ],
    ];
  }
}
