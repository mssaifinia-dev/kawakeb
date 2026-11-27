import 'package:flutter/material.dart';

import 'browser_back_handler_stub.dart'
    if (dart.library.html) 'browser_back_handler_web.dart' as browser;

class BrowserBackHandler {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static bool _initialized = false;

  static bool Function()? rootBackInterceptor;

  static void init() {
    if (_initialized) return;
    _initialized = true;

    browser.pushBrowserHistoryState();

    browser.listenToBrowserPopState(() {
      final navigator = navigatorKey.currentState;

      if (navigator != null && navigator.canPop()) {
        navigator.pop();
        browser.pushBrowserHistoryState();
        return;
      }

      final handledLocally = rootBackInterceptor?.call() ?? false;

      if (handledLocally) {
        browser.pushBrowserHistoryState();
      }
    });
  }

  static void onPush() {
    browser.pushBrowserHistoryState();
  }
}

class BrowserHistoryNavigatorObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);

    if (previousRoute != null) {
      BrowserBackHandler.onPush();
    }
  }
}
