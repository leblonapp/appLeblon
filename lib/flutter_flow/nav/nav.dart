import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';

import '/auth/base_auth_user_provider.dart';

import '/main.dart';
import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? NavBarPage() : OnBoard1Widget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) =>
              appStateNotifier.loggedIn ? NavBarPage() : OnBoard1Widget(),
        ),
        FFRoute(
          name: HomeWidget.routeName,
          path: HomeWidget.routePath,
          builder: (context, params) => HomeWidget(),
        ),
        FFRoute(
          name: SearchResultsWidget.routeName,
          path: SearchResultsWidget.routePath,
          builder: (context, params) => SearchResultsWidget(
            categoryID: params.getParam(
              'categoryID',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: ProfessionalProfileWidget.routeName,
          path: ProfessionalProfileWidget.routePath,
          builder: (context, params) => ProfessionalProfileWidget(
            userRef: params.getParam(
              'userRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['providers'],
            ),
          ),
        ),
        FFRoute(
          name: MyOrdersWidget.routeName,
          path: MyOrdersWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(
                  initialPage: 'MyOrders',
                  disableResizeToAvoidBottomInset: true,
                )
              : MyOrdersWidget(),
        ),
        FFRoute(
          name: UserProfileWidget.routeName,
          path: UserProfileWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(
                  initialPage: 'UserProfile',
                  disableResizeToAvoidBottomInset: true,
                )
              : UserProfileWidget(),
        ),
        FFRoute(
          name: BookStep3Widget.routeName,
          path: BookStep3Widget.routePath,
          builder: (context, params) => BookStep3Widget(
            serviceList: params.getParam<ServiceCardStruct>(
              'serviceList',
              ParamType.DataStruct,
              isList: true,
              structBuilder: ServiceCardStruct.fromSerializableMap,
            ),
            provRef: params.getParam(
              'provRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['providers'],
            ),
            totalDuration: params.getParam(
              'totalDuration',
              ParamType.int,
            ),
            totalPrice: params.getParam(
              'totalPrice',
              ParamType.double,
            ),
          ),
        ),
        FFRoute(
          name: EditarPerfilWidget.routeName,
          path: EditarPerfilWidget.routePath,
          builder: (context, params) => EditarPerfilWidget(),
        ),
        FFRoute(
          name: LoginWidget.routeName,
          path: LoginWidget.routePath,
          builder: (context, params) => LoginWidget(),
        ),
        FFRoute(
          name: RegistroWidget.routeName,
          path: RegistroWidget.routePath,
          builder: (context, params) => RegistroWidget(),
        ),
        FFRoute(
          name: Step1UserWidget.routeName,
          path: Step1UserWidget.routePath,
          builder: (context, params) => Step1UserWidget(),
        ),
        FFRoute(
          name: OnboardingLocalizaOWidget.routeName,
          path: OnboardingLocalizaOWidget.routePath,
          builder: (context, params) => OnboardingLocalizaOWidget(),
        ),
        FFRoute(
          name: OnboardingFotoWidget.routeName,
          path: OnboardingFotoWidget.routePath,
          builder: (context, params) => OnboardingFotoWidget(
            name: params.getParam(
              'name',
              ParamType.String,
            ),
            phone: params.getParam(
              'phone',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: OnboardingConcluDoWidget.routeName,
          path: OnboardingConcluDoWidget.routePath,
          builder: (context, params) => OnboardingConcluDoWidget(),
        ),
        FFRoute(
          name: BemVindoWidget.routeName,
          path: BemVindoWidget.routePath,
          builder: (context, params) => BemVindoWidget(),
        ),
        FFRoute(
          name: ChatConversaProfissionalWidget.routeName,
          path: ChatConversaProfissionalWidget.routePath,
          builder: (context, params) => ChatConversaProfissionalWidget(
            chatRoomId: params.getParam(
              'chatRoomId',
              ParamType.String,
            ),
            otherUserName: params.getParam(
              'otherUserName',
              ParamType.String,
            ),
            bookingRef: params.getParam(
              'bookingRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['bookings'],
            ),
          ),
        ),
        FFRoute(
          name: ChatListaDeContatosWidget.routeName,
          path: ChatListaDeContatosWidget.routePath,
          builder: (context, params) => ChatListaDeContatosWidget(),
        ),
        FFRoute(
          name: ChatBottomSheetDeDetalhesWidget.routeName,
          path: ChatBottomSheetDeDetalhesWidget.routePath,
          builder: (context, params) => ChatBottomSheetDeDetalhesWidget(
            bookReference: params.getParam(
              'bookReference',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['bookings'],
            ),
          ),
        ),
        FFRoute(
          name: ContatosListaWidget.routeName,
          path: ContatosListaWidget.routePath,
          builder: (context, params) => ContatosListaWidget(),
        ),
        FFRoute(
          name: ContatosBuscarEAdicionarWidget.routeName,
          path: ContatosBuscarEAdicionarWidget.routePath,
          builder: (context, params) => ContatosBuscarEAdicionarWidget(),
        ),
        FFRoute(
          name: ContatosPerfilDoAmigoWidget.routeName,
          path: ContatosPerfilDoAmigoWidget.routePath,
          builder: (context, params) => ContatosPerfilDoAmigoWidget(),
        ),
        FFRoute(
          name: BookStep2Widget.routeName,
          path: BookStep2Widget.routePath,
          builder: (context, params) => BookStep2Widget(
            providerRef: params.getParam(
              'providerRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['providers'],
            ),
          ),
        ),
        FFRoute(
          name: BookCompleteWidget.routeName,
          path: BookCompleteWidget.routePath,
          builder: (context, params) => BookCompleteWidget(
            bookRef: params.getParam(
              'bookRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['bookings'],
            ),
            providerRef: params.getParam(
              'providerRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['providers'],
            ),
            serviceList: params.getParam<ServiceCardStruct>(
              'serviceList',
              ParamType.DataStruct,
              isList: true,
              structBuilder: ServiceCardStruct.fromSerializableMap,
            ),
            chatRoomId: params.getParam(
              'chatRoomId',
              ParamType.String,
            ),
            isPaid: params.getParam(
              'isPaid',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: StepRoleWidget.routeName,
          path: StepRoleWidget.routePath,
          builder: (context, params) => StepRoleWidget(),
        ),
        FFRoute(
          name: ProviderRegStep1CompanyWidget.routeName,
          path: ProviderRegStep1CompanyWidget.routePath,
          builder: (context, params) => ProviderRegStep1CompanyWidget(),
        ),
        FFRoute(
          name: ProviderRegStep2CategoryWidget.routeName,
          path: ProviderRegStep2CategoryWidget.routePath,
          builder: (context, params) => ProviderRegStep2CategoryWidget(
            companyName: params.getParam(
              'companyName',
              ParamType.String,
            ),
            userName: params.getParam(
              'userName',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: ProviderRegStep3LocationWidget.routeName,
          path: ProviderRegStep3LocationWidget.routePath,
          builder: (context, params) => ProviderRegStep3LocationWidget(
            categorie: params.getParam(
              'categorie',
              ParamType.String,
            ),
            companyName: params.getParam(
              'companyName',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: ProviderRegStep4SuccessWidget.routeName,
          path: ProviderRegStep4SuccessWidget.routePath,
          builder: (context, params) => ProviderRegStep4SuccessWidget(),
        ),
        FFRoute(
          name: ProviderEditMainWidget.routeName,
          path: ProviderEditMainWidget.routePath,
          builder: (context, params) => ProviderEditMainWidget(),
        ),
        FFRoute(
          name: ProviderEditServicesWidget.routeName,
          path: ProviderEditServicesWidget.routePath,
          builder: (context, params) => ProviderEditServicesWidget(
            providerRef: params.getParam(
              'providerRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['providers'],
            ),
          ),
        ),
        FFRoute(
          name: ProviderEditAvailabilityWidget.routeName,
          path: ProviderEditAvailabilityWidget.routePath,
          builder: (context, params) => ProviderEditAvailabilityWidget(
            providerRef: params.getParam(
              'providerRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['providers'],
            ),
          ),
        ),
        FFRoute(
          name: OrderDetailsWidget.routeName,
          path: OrderDetailsWidget.routePath,
          builder: (context, params) => OrderDetailsWidget(
            booking: params.getParam(
              'booking',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['bookings'],
            ),
          ),
        ),
        FFRoute(
          name: ProcessandoPagamentoWidget.routeName,
          path: ProcessandoPagamentoWidget.routePath,
          builder: (context, params) => ProcessandoPagamentoWidget(
            bookingRef: params.getParam(
              'bookingRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['bookings'],
            ),
            totalPrice: params.getParam(
              'totalPrice',
              ParamType.double,
            ),
            totalDuration: params.getParam(
              'totalDuration',
              ParamType.int,
            ),
            dateFormated: params.getParam(
              'dateFormated',
              ParamType.String,
            ),
            providerRef: params.getParam(
              'providerRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['providers'],
            ),
            serviceList: params.getParam<ServiceCardStruct>(
              'serviceList',
              ParamType.DataStruct,
              isList: true,
              structBuilder: ServiceCardStruct.fromSerializableMap,
            ),
            chatRoomId: params.getParam(
              'chatRoomId',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: ReciboDePagamentoWidget.routeName,
          path: ReciboDePagamentoWidget.routePath,
          builder: (context, params) => ReciboDePagamentoWidget(),
        ),
        FFRoute(
          name: TransactionHistoryWidget.routeName,
          path: TransactionHistoryWidget.routePath,
          builder: (context, params) => TransactionHistoryWidget(),
        ),
        FFRoute(
          name: HomeDashboardWidget.routeName,
          path: HomeDashboardWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(
                  initialPage: 'HomeDashboard',
                  disableResizeToAvoidBottomInset: true,
                )
              : HomeDashboardWidget(),
        ),
        FFRoute(
            name: SearchDarkWidget.routeName,
            path: SearchDarkWidget.routePath,
            builder: (context, params) => params.isEmpty
                ? NavBarPage(
                    initialPage: 'SearchDark',
                    disableResizeToAvoidBottomInset: true,
                  )
                : NavBarPage(
                    initialPage: 'SearchDark',
                    page: SearchDarkWidget(
                      categoryId: params.getParam(
                        'categoryId',
                        ParamType.String,
                      ),
                    ),
                    disableResizeToAvoidBottomInset: true,
                  )),
        FFRoute(
          name: OnBoard1Widget.routeName,
          path: OnBoard1Widget.routePath,
          builder: (context, params) => OnBoard1Widget(),
        ),
        FFRoute(
          name: OnBoard2Widget.routeName,
          path: OnBoard2Widget.routePath,
          builder: (context, params) => OnBoard2Widget(),
        ),
        FFRoute(
          name: OnBoard3Widget.routeName,
          path: OnBoard3Widget.routePath,
          builder: (context, params) => OnBoard3Widget(),
        ),
        FFRoute(
          name: ServiceOrderDetailsWidget.routeName,
          path: ServiceOrderDetailsWidget.routePath,
          builder: (context, params) => ServiceOrderDetailsWidget(
            booking: params.getParam(
              'booking',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['bookings'],
            ),
          ),
        ),
        FFRoute(
          name: AuthRegistroWidget.routeName,
          path: AuthRegistroWidget.routePath,
          builder: (context, params) => AuthRegistroWidget(),
        ),
        FFRoute(
          name: KnowMoreWidget.routeName,
          path: KnowMoreWidget.routePath,
          builder: (context, params) => KnowMoreWidget(),
        ),
        FFRoute(
          name: ProfissionalProfileModernWidget.routeName,
          path: ProfissionalProfileModernWidget.routePath,
          builder: (context, params) => ProfissionalProfileModernWidget(
            providerRef: params.getParam(
              'providerRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['providers'],
            ),
          ),
        ),
        FFRoute(
          name: ExplorarWidget.routeName,
          path: ExplorarWidget.routePath,
          builder: (context, params) => ExplorarWidget(),
        ),
        FFRoute(
          name: BookStepsMainWidget.routeName,
          path: BookStepsMainWidget.routePath,
          builder: (context, params) => BookStepsMainWidget(
            providerRef: params.getParam(
              'providerRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['providers'],
            ),
          ),
        ),
        FFRoute(
          name: ReferralWidget.routeName,
          path: ReferralWidget.routePath,
          builder: (context, params) => ReferralWidget(),
        ),
        FFRoute(
          name: ViewProfileWidget.routeName,
          path: ViewProfileWidget.routePath,
          builder: (context, params) => ViewProfileWidget(),
        ),
        FFRoute(
          name: EditProfileWidget.routeName,
          path: EditProfileWidget.routePath,
          builder: (context, params) => EditProfileWidget(),
        ),
        FFRoute(
          name: ProfessionalProfile2Widget.routeName,
          path: ProfessionalProfile2Widget.routePath,
          builder: (context, params) => ProfessionalProfile2Widget(
            providerRef: params.getParam(
              'providerRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['providers'],
            ),
          ),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
    StructBuilder<T>? structBuilder,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
      structBuilder: structBuilder,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/OnBoard';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Container(
                  color: Colors.transparent,
                  child: Image.asset(
                    'assets/images/splash.png',
                    fit: BoxFit.cover,
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  name: state.name,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(
                  key: state.pageKey, name: state.name, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
