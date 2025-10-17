import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:football/config/config.dart';
import 'package:football/config/theme.dart';
import 'package:football/data/hive/hive.dart';
import 'package:football/model/league.dart';
import 'package:football/model/news.dart';
import 'package:football/screens/news/news_details.dart';
import 'package:football/screens/home/scorers_screen.dart';
import 'package:football/screens/team/team_details_screen.dart';
import 'package:football/utils/storage_util.dart';
import 'package:football/viewmodel/provider.dart';
import 'package:football/viewmodel/live_matches_provider.dart';
import 'package:football/viewmodel/team_details_provider.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:logging/logging.dart';
import 'package:provider/provider.dart';
import 'screens/screen.dart';
import 'package:theme_mode_handler/theme_mode_handler.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  print('✅ Flutter initialized');
  
  await di.init();
  print('✅ Dependency injection initialized');

  //hive - works on all platforms including web
  await Hive.initFlutter();
  print('✅ Hive initialized');
  
  await HiveSetup.init();
  print('✅ Hive boxes opened');

  // Set default home.
  Widget defaultHome = OnBoardingScreen();
  final hasBeenBoarded = await StorageUtil.getBoolean(StorageUtil.HAS_BOARDED);
  print('✅ Has been boarded: $hasBeenBoarded');
  
  if(hasBeenBoarded == true){
    defaultHome = HomeScreen();
    print('✅ Starting with HomeScreen');
  } else {
    print('✅ Starting with OnBoardingScreen');
  }

  _setUpLogging();

  runApp(MyApp(launcher: defaultHome));
  print('✅ App started');
}

void _setUpLogging(){
  Logger.root.level = Level.ALL;
  Logger.root.onRecord.listen((rec) {
    print("${rec.level.name}: ${rec.time}");
  });
}

class MyApp extends StatelessWidget {
  final Widget launcher;

  const MyApp({super.key, required this.launcher});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => di.injector<NewsProvider>()),
        ChangeNotifierProvider(create: (context) => di.injector<FootballProvider>()),
        ChangeNotifierProvider(create: (context) => di.injector<LiveMatchesProvider>()),
        ChangeNotifierProvider(create: (context) => di.injector<TeamDetailsProvider>())
      ],
      child: ThemeModeHandler(
        manager: AppTheme(),
        builder: (ThemeMode themeMode) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Football',
            darkTheme: ThemeData.dark().copyWith(
              scaffoldBackgroundColor: Palette.backgroundColorDark,
              appBarTheme: Styles.appBarTheme,
              colorScheme: ColorScheme.dark(secondary: Colors.blueAccent),
              cardColor: Palette.darkGrey,
              hoverColor: Palette.darkGrey,
              highlightColor: Colors.white54,
              brightness: Brightness.dark
            ),
            theme: ThemeData.light().copyWith(
              primaryColor: Colors.blue,
              scaffoldBackgroundColor: Palette.backgroundColor,
              appBarTheme: Styles.appBarTheme,
              colorScheme: ColorScheme.light(secondary: Colors.blueAccent),
              cardColor: Colors.white,
              hoverColor: Palette.lightWhite,
              highlightColor: Colors.black54,
              visualDensity: VisualDensity.adaptivePlatformDensity,
                brightness: Brightness.light
            ),
            home: launcher,
            themeMode: themeMode,
            onGenerateRoute: (RouteSettings settings){
              var routes = <String, WidgetBuilder>{
                '/footballDetails': (context) => FootballDetailsScreen(settings.arguments as League),
                '/newsDetails': (context) => NewsDetailsScreen(settings.arguments as News),
                //others
              };
              WidgetBuilder? builder = routes[settings.name];
              if (builder == null) return null;
              return MaterialPageRoute(builder: (ctx) => builder(ctx));
            },
            routes: {
              '/home': (context) => HomeScreen(),
              '/search': (context) => SearchScreen(),
              '/table': (context) => TableScreen(),
              '/scorers': (context) {
                final args = ModalRoute.of(context)!.settings.arguments as League;
                return ScorersScreen(args);
              },
              '/team-details': (context) {
                final args = ModalRoute.of(context)!.settings.arguments as int;
                return TeamDetailsScreen(teamId: args);
              },
            },
          );
        },
      ),
    );
  }
}
