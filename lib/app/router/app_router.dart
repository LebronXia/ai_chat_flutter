import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';

import '../../features/chat/presentation/pages/chat_page.dart';
import '../../features/detail/presentation/pages/detail_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/search_result/presentation/pages/search_result_page.dart';

part 'app_router.gr.dart';

/// 应用路由配置
@AutoRouterConfig()
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: HomeRoute.page, initial: true),
        AutoRoute(page: ChatRoute.page),
        AutoRoute(page: SearchResultRoute.page),
        AutoRoute(page: DetailRoute.page),
      ];
}
