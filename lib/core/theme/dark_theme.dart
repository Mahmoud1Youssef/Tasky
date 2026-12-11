import 'package:material_ui/material_ui.dart';
import 'package:tasky/core/constants/app_sizes.dart';

ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    primaryContainer: Color(0xFF282828),
    secondary: Color(0xFFFFFCFC),
  ),
  scaffoldBackgroundColor: Color(0xFF181818),
  appBarTheme: AppBarTheme(
    titleTextStyle: TextStyle(color: Color(0xFFFFFCFC), fontSize: AppSizes.sp20),
    centerTitle: true,
    iconTheme: IconThemeData(color: Color(0xFFFFFCFC)),
    backgroundColor: Color(0xFF181818),
  ),
  switchTheme: SwitchThemeData(
    trackColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return Color(0xFF15B86C);
      }
      return Colors.white;
    }),
    thumbColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return Colors.white;
      }
      return Color(0xFF9E9E9E);
    }),
    trackOutlineColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return Colors.transparent;
      }
      return Color(0xFF9E9E9E);
    }),
    trackOutlineWidth: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return 0;
      }
      return AppSizes.w2;
    }),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Color(0xFF15B86C),
      foregroundColor: Color(0xFFFFFCFC),
      textStyle: TextStyle(fontSize: AppSizes.sp14, fontWeight: FontWeight(500)),
      minimumSize: Size.fromHeight(AppSizes.h40),
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(foregroundColor: Color(0xFFFFFCFC)),
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: Color(0xFF15B86C),
    foregroundColor: Color(0xFFFFFCFC),
    extendedTextStyle: TextStyle(fontSize: AppSizes.sp14, fontWeight: FontWeight(500)),
  ),
  textTheme: TextTheme(
    displaySmall: TextStyle(
      color: Color(0xFFFFFCFC),
      fontSize: AppSizes.sp24,
      fontWeight: FontWeight(400),
    ),
    displayMedium: TextStyle(
      color: Color(0xFFFFFFFF),
      fontSize: AppSizes.sp28,
      fontWeight: FontWeight(400),
    ),
    displayLarge: TextStyle(
      color: Color(0xFFFFFCFC),
      fontSize: AppSizes.sp32,
      fontWeight: FontWeight(400),
    ),
    titleSmall: TextStyle(
      color: Color(0xFFC6C6C6),
      fontSize: AppSizes.sp14,
      fontWeight: FontWeight(400),
    ),
    titleMedium: TextStyle(
      color: Color(0xFFFFFCFC),
      fontSize: AppSizes.sp16,
      fontWeight: FontWeight(400),
    ),
    //For Done Task
    titleLarge: TextStyle(
      color: Color(0xFFA0A0A0),
      fontSize: AppSizes.sp16,
      fontWeight: FontWeight.w400,
      decoration: TextDecoration.lineThrough,
      decorationColor: Color(0xFF49454F),
      overflow: TextOverflow.ellipsis,
    ),
    labelSmall: TextStyle(
      color: Color(0xFFFFFCFC),
      fontSize: AppSizes.sp20,
      fontWeight: FontWeight.w400,
    ),
    labelMedium: TextStyle(color: Colors.white, fontSize: AppSizes.sp16),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Color(0xFF282828),
    hintStyle: TextStyle(
      color: Color(0xFF6D6D6D),
      fontWeight: FontWeight.w400,
      fontSize: AppSizes.sp16,
    ),
    border: OutlineInputBorder(
      borderSide: BorderSide.none,
      borderRadius: BorderRadius.circular(AppSizes.r16),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Colors.red, width: AppSizes.w1),
      borderRadius: BorderRadius.circular(AppSizes.r16),
    ),
  ),
  checkboxTheme: CheckboxThemeData(
    side: BorderSide(color: Color(0xFF6E6E6E), width: AppSizes.w2),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.r4)),
  ),
  iconTheme: IconThemeData(color: Color(0xFFFFFCFC)),
  listTileTheme: ListTileThemeData(
    titleTextStyle: TextStyle(
      color: Color(0xFFFFFCFC),
      fontSize: AppSizes.sp16,
      fontWeight: FontWeight.w400,
    ),
  ),
  dividerTheme: DividerThemeData(color: Color(0xFF6E6E6E)),
  textSelectionTheme: TextSelectionThemeData(
    cursorColor: Colors.white,
    selectionColor: Colors.white70,
    selectionHandleColor: Colors.green,
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: Color(0xFF181818),
    type: BottomNavigationBarType.fixed,
    selectedItemColor: Color(0xFF15B86C),
    unselectedItemColor: Color(0xFFC6C6C6),
  ),
  splashFactory: NoSplash.splashFactory,
  popupMenuTheme: PopupMenuThemeData(
    color: Color(0xFF181818),
    elevation: 2,
    shape: RoundedRectangleBorder(
      // side: BorderSide(color: Color(0xFF15B86C)),
      borderRadius: BorderRadius.circular(AppSizes.r16),
    ),
    labelTextStyle: WidgetStateProperty.all(
      TextStyle(
        color: Color(0xFFFFFCFC),
        fontSize: AppSizes.sp18,
        fontWeight: FontWeight(400),
      ),
    ),
  ),
);
