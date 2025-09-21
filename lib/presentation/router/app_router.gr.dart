// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'app_router.dart';

/// generated route for
/// [DetailPage]
class DetailRoute extends PageRouteInfo<DetailRouteArgs> {
  DetailRoute({
    Key? key,
    required String name,
    required String category,
    required int price,
    List<PageRouteInfo>? children,
  }) : super(
          DetailRoute.name,
          args: DetailRouteArgs(
            key: key,
            name: name,
            category: category,
            price: price,
          ),
          initialChildren: children,
        );

  static const String name = 'DetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<DetailRouteArgs>();
      return DetailPage(
        key: args.key,
        name: args.name,
        category: args.category,
        price: args.price,
      );
    },
  );
}

class DetailRouteArgs {
  const DetailRouteArgs({
    this.key,
    required this.name,
    required this.category,
    required this.price,
  });

  final Key? key;

  final String name;

  final String category;

  final int price;

  @override
  String toString() {
    return 'DetailRouteArgs{key: $key, name: $name, category: $category, price: $price}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DetailRouteArgs) return false;
    return key == other.key &&
        name == other.name &&
        category == other.category &&
        price == other.price;
  }

  @override
  int get hashCode =>
      key.hashCode ^ name.hashCode ^ category.hashCode ^ price.hashCode;
}

/// generated route for
/// [ScannerPage]
class ScannerRoute extends PageRouteInfo<void> {
  const ScannerRoute({List<PageRouteInfo>? children})
      : super(ScannerRoute.name, initialChildren: children);

  static const String name = 'ScannerRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ScannerPage();
    },
  );
}

/// generated route for
/// [ScannerPageWrapper]
class ScannerRouteWrapper extends PageRouteInfo<void> {
  const ScannerRouteWrapper({List<PageRouteInfo>? children})
      : super(ScannerRouteWrapper.name, initialChildren: children);

  static const String name = 'ScannerRouteWrapper';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ScannerPageWrapper();
    },
  );
}

/// generated route for
/// [ScannerQrcodePage]
class ScannerQrcodeRoute extends PageRouteInfo<ScannerQrcodeRouteArgs> {
  ScannerQrcodeRoute({Key? key, List<PageRouteInfo>? children})
      : super(
          ScannerQrcodeRoute.name,
          args: ScannerQrcodeRouteArgs(key: key),
          initialChildren: children,
        );

  static const String name = 'ScannerQrcodeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ScannerQrcodeRouteArgs>(
        orElse: () => ScannerQrcodeRouteArgs(),
      );
      return ScannerQrcodePage(
        key: args.key,
        qrcode: pathParams.getString('qrcode'),
      );
    },
  );
}

class ScannerQrcodeRouteArgs {
  const ScannerQrcodeRouteArgs({this.key});

  final Key? key;

  @override
  String toString() {
    return 'ScannerQrcodeRouteArgs{key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ScannerQrcodeRouteArgs) return false;
    return key == other.key;
  }

  @override
  int get hashCode => key.hashCode;
}

/// generated route for
/// [ScannerQrcodePageWrapper]
class ScannerQrcodeRouteWrapper
    extends PageRouteInfo<ScannerQrcodeRouteWrapperArgs> {
  ScannerQrcodeRouteWrapper({
    required String qrcode,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
          ScannerQrcodeRouteWrapper.name,
          args: ScannerQrcodeRouteWrapperArgs(qrcode: qrcode, key: key),
          rawPathParams: {'qrcode': qrcode},
          initialChildren: children,
        );

  static const String name = 'ScannerQrcodeRouteWrapper';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ScannerQrcodeRouteWrapperArgs>(
        orElse: () => ScannerQrcodeRouteWrapperArgs(
          qrcode: pathParams.getString('qrcode'),
        ),
      );
      return ScannerQrcodePageWrapper(args.qrcode, key: args.key);
    },
  );
}

class ScannerQrcodeRouteWrapperArgs {
  const ScannerQrcodeRouteWrapperArgs({required this.qrcode, this.key});

  final String qrcode;

  final Key? key;

  @override
  String toString() {
    return 'ScannerQrcodeRouteWrapperArgs{qrcode: $qrcode, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ScannerQrcodeRouteWrapperArgs) return false;
    return qrcode == other.qrcode && key == other.key;
  }

  @override
  int get hashCode => qrcode.hashCode ^ key.hashCode;
}

/// generated route for
/// [ScannerTab1Page]
class ScannerTab1Route extends PageRouteInfo<void> {
  const ScannerTab1Route({List<PageRouteInfo>? children})
      : super(ScannerTab1Route.name, initialChildren: children);

  static const String name = 'ScannerTab1Route';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ScannerTab1Page();
    },
  );
}

/// generated route for
/// [ScannerTab2Page]
class ScannerTab2Route extends PageRouteInfo<void> {
  const ScannerTab2Route({List<PageRouteInfo>? children})
      : super(ScannerTab2Route.name, initialChildren: children);

  static const String name = 'ScannerTab2Route';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ScannerTab2Page();
    },
  );
}

/// generated route for
/// [ScannerTab3Page]
class ScannerTab3Route extends PageRouteInfo<void> {
  const ScannerTab3Route({List<PageRouteInfo>? children})
      : super(ScannerTab3Route.name, initialChildren: children);

  static const String name = 'ScannerTab3Route';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ScannerTab3Page();
    },
  );
}

/// generated route for
/// [ScannerTab4Page]
class ScannerTab4Route extends PageRouteInfo<void> {
  const ScannerTab4Route({List<PageRouteInfo>? children})
      : super(ScannerTab4Route.name, initialChildren: children);

  static const String name = 'ScannerTab4Route';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ScannerTab4Page();
    },
  );
}

/// generated route for
/// [TabsPage]
class TabsRoute extends PageRouteInfo<void> {
  const TabsRoute({List<PageRouteInfo>? children})
      : super(TabsRoute.name, initialChildren: children);

  static const String name = 'TabsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const TabsPage();
    },
  );
}

/// generated route for
/// [WebViewPage]
class WebViewRoute extends PageRouteInfo<WebViewRouteArgs> {
  WebViewRoute({Key? key, required String url, List<PageRouteInfo>? children})
      : super(
          WebViewRoute.name,
          args: WebViewRouteArgs(key: key, url: url),
          initialChildren: children,
        );

  static const String name = 'WebViewRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WebViewRouteArgs>();
      return WebViewPage(key: args.key, url: args.url);
    },
  );
}

class WebViewRouteArgs {
  const WebViewRouteArgs({this.key, required this.url});

  final Key? key;

  final String url;

  @override
  String toString() {
    return 'WebViewRouteArgs{key: $key, url: $url}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WebViewRouteArgs) return false;
    return key == other.key && url == other.url;
  }

  @override
  int get hashCode => key.hashCode ^ url.hashCode;
}
