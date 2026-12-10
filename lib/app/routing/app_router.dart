import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/notices/presentation/screens/notice_board_screen.dart';

part 'app_router.g.dart';

/// Single route: the brief asks for one screen, with notices opening in place
/// (p.1 Goal, p.3 "There is no separate detail screen").
@Riverpod(keepAlive: true)
GoRouter appRouter(Ref ref) {
  return GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const NoticeBoardScreen(),
      ),
    ],
  );
}
