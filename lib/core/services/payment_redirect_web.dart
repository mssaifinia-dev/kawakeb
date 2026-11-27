import 'dart:html' as html;

Future<void> redirectToPayment(String paymentUrl) async {
  // Direct browser navigation preserves the normal Referer behavior
  // required by the registered Zarinpal merchant domain.
  html.window.location.href = paymentUrl;
}
