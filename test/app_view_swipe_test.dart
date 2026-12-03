import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:kgl_time/app/animated_branch_container.dart';
import 'package:kgl_time/app/app_route.dart';
import 'package:kgl_time/app/kgl_time_app.dart';
import 'package:kgl_time/data_model/work_entry.dart';
import 'package:kgl_time/persistent_storage/persistent_storage_service.dart';
import 'package:kgl_time/widgets/layout/width_constrained_list_view.dart';
import 'package:material_navigation/material_navigation.dart' as navigation;
import 'package:material_ui/material_ui.dart';

import 'support/memory_storage.dart';

Future<GoRouter> pumpApp(WidgetTester tester) async {
  final MemoryStorage storage = MemoryStorage();
  PersistentStorageService.setImplementation(storage);
  addTearDown(storage.close);
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(390, 844);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);
  await tester.pumpWidget(
    KglTimeApp(
      appTitle: 'Test',
      initialEntries: [
        for (int index = 0; index < 40; index++)
          WorkEntry.fromDuration(
            duration: const Duration(minutes: 30),
            date: DateTime(2026, 10, 30 - index),
            description: 'Entry $index',
          )..id = index + 1,
      ],
    ),
  );
  await tester.pumpAndSettle();
  return tester.widget<MaterialApp>(find.byType(MaterialApp)).routerConfig! as GoRouter;
}

void main() {
  setUpAll(() => initializeDateFormatting('en'));

  group('Android system Back', () {
    bool? frameworkHandlesBack;
    int exitRequests = 0;
    late AppLifecycleState? originalLifecycleState;

    void testAndroidBack(String description, WidgetTesterCallback callback) {
      testWidgets(
        description,
        callback,
        variant: const TargetPlatformVariant(<TargetPlatform>{TargetPlatform.android}),
      );
    }

    setUp(() {
      frameworkHandlesBack = null;
      exitRequests = 0;
      originalLifecycleState = TestWidgetsFlutterBinding.instance.lifecycleState;
      TestWidgetsFlutterBinding.instance.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (MethodCall call) async {
          if (call.method == 'SystemNavigator.setFrameworkHandlesBack') {
            frameworkHandlesBack = call.arguments as bool;
          } else if (call.method == 'SystemNavigator.pop') {
            exitRequests++;
          }
          return null;
        },
      );
    });

    tearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      );
      final AppLifecycleState? lifecycleState = originalLifecycleState;
      if (lifecycleState != null) {
        TestWidgetsFlutterBinding.instance.handleAppLifecycleStateChanged(lifecycleState);
      }
    });

    for (final NavBarAppRoute tab in <NavBarAppRoute>[
      NavBarAppRoute.allEntries,
      NavBarAppRoute.categories,
    ]) {
      testAndroidBack('Back on ${tab.name} returns directly to Home, then allows exit', (
        WidgetTester tester,
      ) async {
        final GoRouter router = await pumpApp(tester);
        // Visit another tab first: Back should select Home, not follow tab history.
        router.go(
          tab == NavBarAppRoute.categories
              ? NavBarAppRoute.allEntries.path
              : NavBarAppRoute.categories.path,
        );
        await tester.pumpAndSettle();
        router.go(tab.path);
        await tester.pumpAndSettle();
        expect(frameworkHandlesBack, isTrue);

        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(router.routeInformationProvider.value.uri.path, NavBarAppRoute.home.path);
        expect(exitRequests, 0);
        expect(frameworkHandlesBack, isFalse);

        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(exitRequests, 1);
        expect(tester.takeException(), isNull);
      });
    }

    testAndroidBack('Back on the initial Home tab keeps normal Android exit handling', (
      WidgetTester tester,
    ) async {
      final GoRouter router = await pumpApp(tester);
      expect(frameworkHandlesBack, isFalse);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(router.routeInformationProvider.value.uri.path, NavBarAppRoute.home.path);
      expect(exitRequests, 1);
      expect(tester.takeException(), isNull);
    });

    for (final String overlay in <String>['dialog', 'bottom sheet', 'pushed page']) {
      testAndroidBack('Back closes $overlay first and still returns to Home afterward', (
        WidgetTester tester,
      ) async {
        final GoRouter router = await pumpApp(tester);
        router.go(NavBarAppRoute.categories.path);
        await tester.pumpAndSettle();
        expect(frameworkHandlesBack, isTrue);
        final BuildContext context = router.routerDelegate.navigatorKey.currentContext!;
        switch (overlay) {
          case 'dialog':
            unawaited(
              showDialog<void>(
                context: context,
                builder: (BuildContext dialogContext) => const AlertDialog(
                  scrollable: true,
                  content: Text('Test dialog'),
                ),
              ),
            );
          case 'bottom sheet':
            unawaited(
              showModalBottomSheet<void>(
                context: context,
                useRootNavigator: true,
                builder: (BuildContext sheetContext) => const SizedBox(
                  height: 100,
                  child: Text('Test bottom sheet'),
                ),
              ),
            );
          case 'pushed page':
            unawaited(router.push<void>(AppRoute.exportImport.path));
        }
        await tester.pumpAndSettle();
        expect(frameworkHandlesBack, isTrue);

        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(find.text('Test dialog'), findsNothing);
        expect(find.text('Test bottom sheet'), findsNothing);
        expect(router.routeInformationProvider.value.uri.path, NavBarAppRoute.categories.path);
        expect(exitRequests, 0);
        // Check the platform signal as well as navigation: Android predictive Back
        // can bypass handlePopRoute if the root navigator reports false here.
        expect(frameworkHandlesBack, isTrue);

        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(router.routeInformationProvider.value.uri.path, NavBarAppRoute.home.path);
        expect(frameworkHandlesBack, isFalse);
        expect(exitRequests, 0);
        expect(tester.takeException(), isNull);
      });
    }

    testAndroidBack('returning Home with Back preserves the other tab’s scroll position', (
      WidgetTester tester,
    ) async {
      final GoRouter router = await pumpApp(tester);
      router.go(NavBarAppRoute.allEntries.path);
      await tester.pumpAndSettle();
      final Finder list = find.byType(AnimatedWidthConstrainedListView);
      final ScrollPosition position = tester
          .state<ScrollableState>(
            find.descendant(of: list, matching: find.byType(Scrollable)),
          )
          .position;
      await tester.drag(list, const Offset(0, -400));
      await tester.pumpAndSettle();
      final double offset = position.pixels;
      expect(offset, greaterThan(0));

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(router.routeInformationProvider.value.uri.path, NavBarAppRoute.home.path);
      await tester.tap(
        find.descendant(
          of: find.byType(navigation.NavigationBar),
          matching: find.text('All entries'),
        ),
      );
      await tester.pumpAndSettle();
      expect(router.routeInformationProvider.value.uri.path, NavBarAppRoute.allEntries.path);
      expect(position.pixels, closeTo(offset, 0.01));
      expect(frameworkHandlesBack, isTrue);
      expect(exitRequests, 0);
      expect(tester.takeException(), isNull);
    });
  });

  for (final bool useSwipe in <bool>[false, true]) {
    testWidgets('returning to a tab reveals its app bar (swipe: $useSwipe)', (
      WidgetTester tester,
    ) async {
      final GoRouter router = await pumpApp(tester);
      tester.view.physicalSize = const Size(390, 700);
      router.go(NavBarAppRoute.allEntries.path);
      await tester.pumpAndSettle();
      final Finder list = find.byType(AnimatedWidthConstrainedListView);
      final ScrollPosition position = tester
          .state<ScrollableState>(
            find.descendant(of: list, matching: find.byType(Scrollable)),
          )
          .position;
      final ScrollPosition header = tester
          .widget<NestedScrollView>(
            find.byType(NestedScrollView),
          )
          .controller!
          .position;
      await tester.drag(list, const Offset(0, -400));
      await tester.pumpAndSettle();
      expect(header.pixels, greaterThan(header.minScrollExtent));
      expect(router.routeInformationProvider.value.uri.path, NavBarAppRoute.allEntries.path);
      final double offset = position.pixels;
      expect(offset, greaterThan(100));

      if (useSwipe) {
        await tester.drag(list, const Offset(-250, 0));
        await tester.pumpAndSettle();
        await tester.drag(find.byType(AnimatedBranchContainer), const Offset(250, 0));
      } else {
        await tester.tap(
          find.descendant(
            of: find.byType(navigation.NavigationBar),
            matching: find.text('Categories'),
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(
          find.descendant(
            of: find.byType(navigation.NavigationBar),
            matching: find.text('All entries'),
          ),
        );
      }
      await tester.pumpAndSettle();
      expect(router.routeInformationProvider.value.uri.path, NavBarAppRoute.allEntries.path);
      expect(header.pixels, header.minScrollExtent);
      expect(
        find
            .descendant(
              of: find.byType(SliverAppBar),
              matching: find.byIcon(Icons.settings),
            )
            .hitTestable(),
        findsOneWidget,
      );
      expect(position.pixels, closeTo(offset, 0.01));

      // Revealing the bar does not pin it; subsequent scrolling can hide it again.
      await tester.drag(list, const Offset(0, -200));
      await tester.pumpAndSettle();
      expect(header.pixels, greaterThan(header.minScrollExtent));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('back navigation reveals the app bar without resetting content', (
    WidgetTester tester,
  ) async {
    final GoRouter router = await pumpApp(tester);
    tester.view.physicalSize = const Size(390, 700);
    router.go(NavBarAppRoute.allEntries.path);
    await tester.pumpAndSettle();
    final Finder list = find.byType(AnimatedWidthConstrainedListView);
    final ScrollPosition position = tester
        .state<ScrollableState>(
          find.descendant(of: list, matching: find.byType(Scrollable)),
        )
        .position;
    final ScrollPosition header = tester
        .widget<NestedScrollView>(
          find.byType(NestedScrollView),
        )
        .controller!
        .position;
    await tester.drag(list, const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(header.pixels, greaterThan(header.minScrollExtent));
    final double offset = position.pixels;

    router.push<void>(AppRoute.exportImport.path);
    await tester.pumpAndSettle();
    router.pop();
    await tester.pumpAndSettle();
    expect(header.pixels, header.minScrollExtent);
    expect(
      find
          .descendant(
            of: find.byType(SliverAppBar),
            matching: find.byIcon(Icons.settings),
          )
          .hitTestable(),
      findsOneWidget,
    );
    expect(position.pixels, closeTo(offset, 0.01));
    expect(tester.takeException(), isNull);
  });

  for (final (Offset delta, bool switchesTab) in <(Offset, bool)>[
    (const Offset(-240, -80), true), // 18.4 degrees: within the allowed angle.
    (const Offset(-240, -96), false), // 21.8 degrees: scroll instead.
    (const Offset(240, -96), false),
    (const Offset(-150, -240), false),
  ]) {
    testWidgets('drag $delta switches tabs: $switchesTab', (WidgetTester tester) async {
      final GoRouter router = await pumpApp(tester);
      router.go(NavBarAppRoute.allEntries.path);
      await tester.pumpAndSettle();
      final Finder list = find.byType(AnimatedWidthConstrainedListView);
      final ScrollPosition position = tester
          .state<ScrollableState>(
            find.descendant(of: list, matching: find.byType(Scrollable)),
          )
          .position;

      // Small increments establish the actual angle before either recognizer wins.
      await tester.timedDrag(list, delta, const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(
        router.routeInformationProvider.value.uri.path,
        switchesTab ? NavBarAppRoute.categories.path : NavBarAppRoute.allEntries.path,
      );
      if (!switchesTab) expect(position.pixels, greaterThan(0));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('swipes switch adjacent tabs without wrapping or reacting to short drags', (
    WidgetTester tester,
  ) async {
    final GoRouter router = await pumpApp(tester);
    final Finder body = find.byType(AnimatedBranchContainer);
    String currentPath() => router.routeInformationProvider.value.uri.path;

    await tester.drag(body, const Offset(250, 0));
    await tester.pumpAndSettle();
    expect(currentPath(), NavBarAppRoute.home.path);

    await tester.timedDrag(body, const Offset(-40, 0), const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(currentPath(), NavBarAppRoute.home.path);

    await tester.drag(body, const Offset(-250, 0));
    await tester.pumpAndSettle();
    expect(currentPath(), NavBarAppRoute.allEntries.path);
    await tester.drag(body, const Offset(-250, 0));
    await tester.pumpAndSettle();
    expect(currentPath(), NavBarAppRoute.categories.path);
    await tester.drag(body, const Offset(-250, 0));
    await tester.pumpAndSettle();
    expect(currentPath(), NavBarAppRoute.categories.path);

    await tester.drag(body, const Offset(250, 0));
    await tester.pumpAndSettle();
    expect(currentPath(), NavBarAppRoute.allEntries.path);
    await tester.drag(body, const Offset(250, 0));
    await tester.pumpAndSettle();
    expect(currentPath(), NavBarAppRoute.home.path);
    expect(tester.takeException(), isNull);
  });
}
