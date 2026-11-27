import 'dart:html' as html;

void pushBrowserHistoryState() {
  html.window.history.pushState(
    null,
    '',
    html.window.location.href,
  );
}

void listenToBrowserPopState(void Function() callback) {
  html.window.onPopState.listen((event) {
    callback();
  });
}
