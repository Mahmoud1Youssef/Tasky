import 'dart:io';
import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tasky/core/constants/app_sizes.dart';
import 'package:tasky/core/constants/storage_key.dart';
import 'package:tasky/core/services/preferences_manager.dart';
import 'package:tasky/core/theme/theme_controller.dart';
import 'package:tasky/core/widgets/custom_svg_picture.dart';
import 'package:tasky/features/profile/user_details_screen.dart';
import 'package:tasky/features/welcome/welcome_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late String? userName;
  late String? motivationQuote;
  String? userImagePath;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() async {
    setState(() {
      userName = PreferencesManager().getString(StorageKey.username) ?? "Guest";
      motivationQuote =
          PreferencesManager().getString(StorageKey.motivationQuote) ??
          "One task at a time. One step closer.";
      userImagePath = PreferencesManager().getString(StorageKey.userImage);
      isLoading = false;
    });
  }

  void _showAlertDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Log Out"),
          content: Text("Are you sure you want to log out"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () async {
                PreferencesManager().remove(StorageKey.username);
                PreferencesManager().remove(StorageKey.motivationQuote);
                PreferencesManager().remove(StorageKey.tasks);
                PreferencesManager().remove(StorageKey.userImage);
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (BuildContext context) {
                      return WelcomeScreen();
                    },
                  ),
                  (Route<dynamic> route) => false,
                );
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: Text("Log Out"),
            ),
          ],
        );
      },
    );
  }

  void showImageSourceDialog(
    BuildContext context,
    Function(XFile) selectedFile,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return SimpleDialog(
          title: Text(
            "Choose Image Source",
            style: Theme.of(context).textTheme.titleMedium,
          ),
          children: [
            SimpleDialogOption(
              onPressed: () async {
                Navigator.pop(context);
                XFile? image = await ImagePicker().pickImage(
                  source: ImageSource.camera,
                );
                if (image != null) {
                  selectedFile(image);
                }
              },
              padding: EdgeInsets.all(AppSizes.w16),
              child: Row(
                children: [
                  Icon(Icons.camera_alt),
                  SizedBox(width: AppSizes.w8),
                  Text("Camera"),
                ],
              ),
            ),
            SimpleDialogOption(
              onPressed: () async {
                Navigator.pop(context);
                XFile? image = await ImagePicker().pickImage(
                  source: ImageSource.gallery,
                );
                if (image != null) {
                  selectedFile(image);
                }
              },
              padding: EdgeInsets.all(AppSizes.w16),
              child: Row(
                children: [
                  Icon(Icons.photo_library),
                  SizedBox(width: AppSizes.w8),
                  Text("Gallery"),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  void _saveImage(XFile file) async {
    final appDir = await getApplicationDocumentsDirectory();
    final newFile = await File(file.path).copy('${appDir.path}/${file.name}');
    await PreferencesManager().setString(StorageKey.userImage, newFile.path);
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? Center(
            child: CircularProgressIndicator(
              color: Color(0xFFFFFCFC),
              backgroundColor: Color(0xFF15B86C),
              strokeWidth: 3,
            ),
          )
        : Padding(
            padding: EdgeInsets.all(AppSizes.w16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "My Profile",
                  style: Theme.of(context).textTheme.labelSmall,
                ),
                SizedBox(height: AppSizes.h16),
                Center(
                  child: Column(
                    children: [
                      Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: ThemeController.isDark()
                                  ? null
                                  : Border.all(color: Color(0xFFD1DAD6)),
                            ),
                            child: CircleAvatar(
                              backgroundImage: userImagePath == null
                                  ? AssetImage('assets/images/img.png')
                                  : FileImage(File(userImagePath!)),
                              radius: AppSizes.r60,
                              backgroundColor: Colors.transparent,
                            ),
                          ),
                          GestureDetector(
                            onTap: () async {
                              showImageSourceDialog(context, (XFile file) {
                                _saveImage(file);
                                setState(() {
                                  userImagePath = file.path;
                                });
                              });
                            },
                            child: Container(
                              width: AppSizes.w34,
                              height: AppSizes.h34,
                              decoration: BoxDecoration(
                                color: Theme.of(
                                  context,
                                ).colorScheme.primaryContainer,
                                shape: BoxShape.circle,
                                border: ThemeController.isDark()
                                    ? null
                                    : Border.all(color: Color(0xFFD1DAD6)),
                              ),
                              child: Icon(Icons.camera_alt, size: AppSizes.r18),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: AppSizes.h8),
                      Text(
                        userName!,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                      Text(
                        motivationQuote!,
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: AppSizes.h24),
                Text(
                  "Profile Info",
                  style: Theme.of(context).textTheme.labelSmall,
                ),
                SizedBox(height: AppSizes.h16),
                Column(
                  children: [
                    ListTile(
                      onTap: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (BuildContext context) {
                              return UserDetailsScreen(
                                userName: userName!,
                                motivationQuote: motivationQuote!,
                              );
                            },
                          ),
                        );
                        if (result != null && result) {
                          _loadData();
                        }
                      },
                      contentPadding: EdgeInsets.zero,
                      leading: CustomSvgPicture(
                        path: 'assets/images/profile.svg',
                      ),
                      trailing: CustomSvgPicture(
                        path: 'assets/images/arrow.svg',
                      ),
                      title: Text("User Details"),
                    ),
                    Divider(thickness: AppSizes.w1),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CustomSvgPicture(path: 'assets/images/mode.svg'),
                      trailing: ValueListenableBuilder(
                        valueListenable: ThemeController.themeNotifier,
                        builder: (context, value, Widget? child) {
                          return Switch(
                            value: value == ThemeMode.dark,
                            onChanged: (value) async {
                              ThemeController.toggleTheme();
                            },
                          );
                        },
                      ),
                      title: Text("Dark Mode"),
                    ),

                    Divider(thickness: AppSizes.w1),
                    ListTile(
                      onTap: () {
                        _showAlertDialog();
                      },
                      contentPadding: EdgeInsets.zero,
                      leading: CustomSvgPicture(
                        path: 'assets/images/log_out.svg',
                      ),
                      trailing: CustomSvgPicture(
                        path: 'assets/images/arrow.svg',
                      ),

                      title: Text("Log Out"),
                    ),
                  ],
                ),
              ],
            ),
          );
  }
}
