import 'package:url_launcher/url_launcher.dart';

Future<void> redirectToPayment(String paymentUrl) async {
  final url = Uri.parse(paymentUrl);
  await launchUrl(
    url,
    mode: LaunchMode.externalApplication,
  );
}
