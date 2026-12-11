import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:space_launches/common/locale/locale_cubit.dart';
import 'package:space_launches/common/navigation/app_router.dart';
import 'package:space_launches/common/network/dio_client.dart';
import 'package:space_launches/common/settings/settings_storage.dart';
import 'package:space_launches/common/theme/app_theme.dart';
import 'package:space_launches/common/theme/theme_cubit.dart';
import 'package:space_launches/features/launch/data/api/launch_api.dart';
import 'package:space_launches/features/launch/data/data_sources/i_local_launch_data_source.dart';
import 'package:space_launches/features/launch/data/data_sources/local_launch_data_source.dart';
import 'package:space_launches/features/launch/data/data_sources/network_launch_data_source.dart';
import 'package:space_launches/features/launch/data/favorites_repository.dart';
import 'package:space_launches/features/launch/data/launch_repository.dart';
import 'package:space_launches/features/launch/domain/i_favorites_repository.dart';
import 'package:space_launches/features/launch/domain/i_launch_repository.dart';
import 'package:space_launches/features/launch/presentation/bloc/favorites/favorites_cubit.dart';
import 'package:space_launches/features/launch/presentation/bloc/list/launch_list_bloc.dart';
import 'package:space_launches/features/launch/presentation/bloc/list/launch_list_event.dart';
import 'package:space_launches/l10n/app_localizations.dart';

class App extends StatelessWidget {
  const App({super.key, required this.settings});

  final SettingsStorage settings;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<ILocalLaunchDataSource>(
      create: (_) => LocalLaunchDataSource(SharedPreferencesAsync()),
      child: RepositoryProvider<ILaunchRepository>(
        create: (context) => LaunchRepository(
          NetworkLaunchDataSource(LaunchApi(DioClient.create())),
          context.read<ILocalLaunchDataSource>(),
        ),
        child: RepositoryProvider<IFavoritesRepository>(
          create: (context) =>
              FavoritesRepository(context.read<ILocalLaunchDataSource>()),
          child: MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) =>
                    LaunchListBloc(context.read<ILaunchRepository>())
                      ..add(const LaunchListStarted()),
              ),
              BlocProvider(create: (_) => ThemeCubit(settings)),
              BlocProvider(create: (_) => LocaleCubit(settings)),
              BlocProvider(
                create: (context) =>
                    FavoritesCubit(context.read<IFavoritesRepository>())
                      ..load(),
              ),
            ],
            child: BlocBuilder<ThemeCubit, ThemeMode>(
              builder: (context, themeMode) => BlocBuilder<LocaleCubit, Locale>(
                builder: (context, locale) => MaterialApp.router(
                  routerConfig: AppRouter.router,
                  onGenerateTitle: (context) =>
                      AppLocalizations.of(context).appTitle,
                  debugShowCheckedModeBanner: false,
                  theme: AppTheme.light,
                  darkTheme: AppTheme.dark,
                  themeMode: themeMode,
                  locale: locale,
                  localizationsDelegates:
                      AppLocalizations.localizationsDelegates,
                  supportedLocales: AppLocalizations.supportedLocales,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
