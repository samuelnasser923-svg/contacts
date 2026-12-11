import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';

import '../models/contact.dart';
import '../theme/app_theme.dart';

/// Frames "Bottom Nav Bar Screen" / "Bottom Nav bar Keyboard Open" /
/// "Bottom Nav bar Data Entered": the add-contact sheet.
///
/// Measured off the frame: sheet radius 24, 16 side padding, avatar box
/// 144 x 144 at x 20 (radius 24, 1 px cream border), preview column from
/// x 172, three outlined fields 59 tall (radius 12, 9 apart) and a cream
/// button 59 tall 17 below them. Sheet top lands at 407.
Future<Contact?> showAddContactSheet(BuildContext context) {
  return showModalBottomSheet<Contact>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: const Color(0xEE27303D),
    builder: (_) => const AddContactSheet(),
  );
}

class AddContactSheet extends StatefulWidget {
  const AddContactSheet({super.key});

  @override
  State<AddContactSheet> createState() => _AddContactSheetState();
}

class _AddContactSheetState extends State<AddContactSheet> {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _phone = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  Uint8List? _photo;
  bool _nameMissing = false;

  @override
  void initState() {
    super.initState();
    for (final controller in [_name, _email, _phone]) {
      controller.addListener(() => setState(() {
            if (_name.text.trim().isNotEmpty) _nameMissing = false;
          }));
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    final XFile? file = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1200,
      imageQuality: 90,
    );
    if (file == null) return;
    final bytes = await file.readAsBytes();
    if (!mounted) return;
    setState(() => _photo = bytes);
  }

  void _submit() {
    if (_name.text.trim().isEmpty) {
      setState(() => _nameMissing = true);
      return;
    }
    Navigator.of(context).pop(Contact(
      name: _name.text.trim(),
      email:
          _email.text.trim().isEmpty ? 'example@email.com' : _email.text.trim(),
      phone:
          _phone.text.trim().isEmpty ? '+20000000000' : _phone.text.trim(),
      photo: _photo,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final k = context.k;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final safeBottom = MediaQuery.paddingOf(context).bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.bg,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24 * k)),
        ),
        padding:
            EdgeInsets.fromLTRB(16 * k, 18 * k, 16 * k, 16 * k + safeBottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 4 * k),
                  child: GestureDetector(
                    onTap: _pickPhoto,
                    child: Container(
                      width: 144 * k,
                      height: 144 * k,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24 * k),
                        border: Border.all(color: AppColors.cream, width: 1),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(23 * k),
                        child: _photo != null
                            ? Image.memory(_photo!, fit: BoxFit.cover)
                            : Padding(
                                padding: EdgeInsets.all(26 * k),
                                child: Lottie.asset(
                                  'assets/animations/image_picker.json',
                                  fit: BoxFit.contain,
                                ),
                              ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8 * k),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(top: 17 * k),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _preview(
                          _name.text.isEmpty ? 'User Name' : _name.text,
                          k,
                          16,
                          FontWeight.w500,
                        ),
                        SizedBox(height: 8 * k),
                        _rule(),
                        SizedBox(height: 10 * k),
                        _preview(
                          _email.text.isEmpty
                              ? 'example@email.com'
                              : _email.text,
                          k,
                          14,
                          FontWeight.w400,
                        ),
                        SizedBox(height: 8 * k),
                        _rule(),
                        SizedBox(height: 8 * k),
                        _preview(
                          _phone.text.isEmpty
                              ? '+20000000000'
                              : _phone.text,
                          k,
                          14,
                          FontWeight.w400,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 17 * k),
            _field(
              controller: _name,
              hint: 'Enter User Name',
              k: k,
              error: _nameMissing,
            ),
            SizedBox(height: 9 * k),
            _field(
              controller: _email,
              hint: 'Enter User Email',
              k: k,
              keyboard: TextInputType.emailAddress,
            ),
            SizedBox(height: 9 * k),
            _field(
              controller: _phone,
              hint: 'Enter User Phone',
              k: k,
              keyboard: TextInputType.phone,
            ),
            SizedBox(height: 17 * k),
            GestureDetector(
              onTap: _submit,
              child: Container(
                height: 59 * k,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.cream,
                  borderRadius: BorderRadius.circular(12 * k),
                ),
                child: Text(
                  'Enter user',
                  style: TextStyle(
                    color: AppColors.bg,
                    fontSize: 18 * k,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _preview(String text, double k, double size, FontWeight weight) {
    return Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: AppColors.cream,
        fontSize: size * k,
        fontWeight: weight,
      ),
    );
  }

  Widget _rule() => Container(
        height: 1,
        color: AppColors.cream.withValues(alpha: 0.9),
      );

  Widget _field({
    required TextEditingController controller,
    required String hint,
    required double k,
    TextInputType? keyboard,
    bool error = false,
  }) {
    return SizedBox(
      height: 59 * k,
      child: TextField(
        controller: controller,
        keyboardType: keyboard,
        cursorColor: AppColors.cream,
        textAlignVertical: TextAlignVertical.center,
        style: TextStyle(color: AppColors.cream, fontSize: 16 * k),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: error ? AppColors.red : AppColors.cream,
            fontSize: 16 * k,
          ),
          contentPadding:
              EdgeInsets.symmetric(horizontal: 14 * k, vertical: 19 * k),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12 * k),
            borderSide: BorderSide(
                color: error ? AppColors.red : AppColors.cream, width: 1),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12 * k),
            borderSide: BorderSide(
                color: error ? AppColors.red : AppColors.cream, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12 * k),
            borderSide: const BorderSide(color: AppColors.cream, width: 1.4),
          ),
        ),
      ),
    );
  }
}
