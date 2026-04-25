import 'package:url_launcher/url_launcher.dart';

Future<void> _ouvriLyen(String url) async {
  final Uri uri = Uri.parse(url);

  // Tcheke si sistèm nan ka jere lyen an anvan li eseye ouvri l
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } else {
    // Si se sou PC epi li pa ka ouvri 'tel:', ou ka montre yon mesaj
    print("Sistèm sa a pa ka ouvri lyen sa a: $url");
  }
}
