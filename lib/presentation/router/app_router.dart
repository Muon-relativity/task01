import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../detail/detail_page.dart';
import '../detail/webview_page.dart';
import '../scanner/scanner_page.dart';
import '../scanner/scanner_page_wrapper.dart';
import '../scanner/scanner_qrcode_page.dart';
import '../scanner/scanner_qrcode_wrapper.dart';
import '../tabs/scanner_tab1.dart';
import '../tabs/scanner_tab2.dart';
import '../tabs/scanner_tab3.dart';
import '../tabs/scanner_tab4.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  List<AutoRoute> scannerTabChildren() => [
        AutoRoute(page: ScannerRouteWrapper.page, initial: true),
        AutoRoute(page: DetailRoute.page),
      ];

  List<AutoRoute> scannerTabChildrenQR() => [
    AutoRoute(
      page: ScannerQrcodeRouteWrapper.page,
      initial: true,
      path: 'scanner-qr/:qrcode',
      children: [
        AutoRoute(page: ScannerQrcodeRoute.page),
      ]
    ),
    CustomRoute(
      page: WebViewRoute.page,
      transitionsBuilder: TransitionsBuilders.slideLeft, // ← 오른쪽 → 왼쪽 슬라이드
      duration: const Duration(milliseconds: 300,
    )),
  ];


  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          page: TabsRoute.page,
          initial: true,
          children: [
            AutoRoute(page: ScannerTab1Route.page, children: scannerTabChildrenQR()),
            AutoRoute(page: ScannerTab2Route.page, children: scannerTabChildrenQR()),
            AutoRoute(page: ScannerTab3Route.page, children: scannerTabChildrenQR()),
            AutoRoute(page: ScannerTab4Route.page, children: scannerTabChildren()),
          ],
        ),
      ];
}

@RoutePage()
class TabsPage extends StatelessWidget {
  const TabsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsScaffold(
      routes: [
        ScannerTab1Route(
          children: [
            ScannerQrcodeRouteWrapper(qrcode: 'QR001'),
          ],
        ),
        ScannerTab2Route(
          children: [
            ScannerQrcodeRouteWrapper(qrcode: 'QR002'),
          ],
        ),
        ScannerTab3Route(
          children: [
            ScannerQrcodeRouteWrapper(qrcode: 'QR003'),
          ],
        ),
        const ScannerTab4Route(),
      ],
      bottomNavigationBuilder: (_, tabsRouter) {
        return BottomNavigationBar(
          currentIndex: tabsRouter.activeIndex,
          onTap: tabsRouter.setActiveIndex,
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.grey,
          backgroundColor: Colors.white,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.qr_code), label: 'Tab1'),
            BottomNavigationBarItem(icon: Icon(Icons.qr_code), label: 'Tab2'),
            BottomNavigationBarItem(icon: Icon(Icons.qr_code), label: 'Tab3'),
            BottomNavigationBarItem(icon: Icon(Icons.qr_code), label: 'Tab4'),
          ],
        );
      },
    );
  }
}
