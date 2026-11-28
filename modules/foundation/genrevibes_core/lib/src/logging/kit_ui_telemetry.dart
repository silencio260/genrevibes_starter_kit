/// Optional host callback for supported controls owned by the starter kit.
typedef KitUiActionReporter = void Function(
  String page,
  String action, {
  String? option,
});

abstract final class KitUiTelemetry {
  static KitUiActionReporter? reporter;

  /// Pass only stable IDs and allowlisted options, never UI text or input.
  static void action(String? page, String action, {String? option}) {
    if (page == null) return;
    reporter?.call(page, action, option: option);
  }

  static void Function()? tap(
    String? page,
    String actionId,
    void Function()? callback,
  ) {
    if (callback == null) return null;
    return () {
      action(page, actionId);
      callback();
    };
  }

  static void Function(T)? select<T>(
    String? page,
    String actionId,
    void Function(T)? callback,
  ) {
    if (callback == null) return null;
    return (value) {
      action(page, actionId);
      callback(value);
    };
  }
}
