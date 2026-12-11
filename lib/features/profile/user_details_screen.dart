import 'package:material_ui/material_ui.dart';
import 'package:tasky/core/constants/app_sizes.dart';
import 'package:tasky/core/constants/storage_key.dart';
import 'package:tasky/core/services/preferences_manager.dart';
import 'package:tasky/core/widgets/custom_text_form_field.dart';

class UserDetailsScreen extends StatefulWidget {
  const UserDetailsScreen({
    super.key,
    required this.userName,
    required this.motivationQuote,
  });

  final String userName;
  final String motivationQuote;

  @override
  State<UserDetailsScreen> createState() => _UserDetailsScreenState();
}

class _UserDetailsScreenState extends State<UserDetailsScreen> {
  final TextEditingController userNameController = TextEditingController();

  final TextEditingController motivationQuoteController =
      TextEditingController();

  final GlobalKey<FormState> _key = GlobalKey();

  @override
  void initState() {
    super.initState();
    userNameController.text = widget.userName;
    motivationQuoteController.text = widget.motivationQuote;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User Details")),
      body: SafeArea(
        child: Padding(
          padding:  EdgeInsets.all(AppSizes.w16),
          child: Form(
            key: _key,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        CustomTextFormField(
                          controller: userNameController,
                          title: "User Name",
                          hintText: "Enter Your Name",
                          maxLines: 1,
                          validator: (String? value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Please Enter Your Name";
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: AppSizes.h20),
                        CustomTextFormField(
                          controller: motivationQuoteController,
                          title: "Motivation Quote",
                          hintText: "One task at a time. One step closer.",
                          maxLines: 5,
                          validator: (String? value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Please Write Your Motivation Quote";
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: AppSizes.h20),
                ElevatedButton(
                  onPressed: () async {
                    if (_key.currentState?.validate() ?? false) {
                      await PreferencesManager().setString(
                        StorageKey.username,
                        userNameController.text,
                      );
                      await PreferencesManager().setString(
                        'motivationQuote',
                        motivationQuoteController.text,
                      );
                      Navigator.pop(context, true);
                    }
                  },
                  child: Text("Save Changes"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
