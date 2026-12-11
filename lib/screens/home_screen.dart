import 'package:flutter/material.dart';

import '../models/contact.dart';
import '../theme/app_theme.dart';
import '../widgets/add_contact_sheet.dart';
import '../widgets/contact_card.dart';
import '../widgets/empty_state.dart';

/// Frames "Home Screen" / "Home Screen Count Full".
///
/// Measured off the frame: the wordmark sits at 25,23 (119 x 41), the grid
/// starts 90 from the top, cards are 177 wide with 16 gutters, and the round
/// buttons are 56 x 56, 16 from the right edge and 16 from the bottom.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Contact> _contacts = <Contact>[];

  Future<void> _addContact() async {
    final contact = await showAddContactSheet(context);
    if (contact == null) return;
    setState(() => _contacts.insert(0, contact));
  }

  Future<void> _clearAll() async {
    final confirmed = await showDialog<bool>(
      context: context,
      barrierColor: const Color(0xEE27303D),
      builder: (dialogContext) {
        final k = dialogContext.k;
        return Dialog(
          backgroundColor: AppColors.bg,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20 * k),
          ),
          child: Padding(
            padding: EdgeInsets.all(20 * k),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Delete all contacts?',
                  style: TextStyle(
                    color: AppColors.cream,
                    fontSize: 17 * k,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 8 * k),
                Text(
                  'This removes every contact in the list.',
                  style: TextStyle(
                    color: AppColors.cream.withValues(alpha: 0.75),
                    fontSize: 14 * k,
                  ),
                ),
                SizedBox(height: 18 * k),
                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.of(dialogContext).pop(false),
                        child: Container(
                          height: 44 * k,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10 * k),
                            border: Border.all(color: AppColors.cream),
                          ),
                          child: Text(
                            'Cancel',
                            style: TextStyle(
                                color: AppColors.cream, fontSize: 14 * k),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10 * k),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.of(dialogContext).pop(true),
                        child: Container(
                          height: 44 * k,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: AppColors.red,
                            borderRadius: BorderRadius.circular(10 * k),
                          ),
                          child: Text(
                            'Delete all',
                            style: TextStyle(
                                color: AppColors.cream, fontSize: 14 * k),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
    if (confirmed == true) {
      setState(_contacts.clear);
    }
  }

  @override
  Widget build(BuildContext context) {
    final k = context.k;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Column(
              children: [
                SizedBox(
                  height: 90 * k,
                  child: Stack(
                    children: [
                      Positioned(
                        left: 25 * k,
                        top: 23 * k,
                        child: Image.asset(
                          'assets/images/logo.png',
                          width: 119 * k,
                          height: 41 * k,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: _contacts.isEmpty
                      ? const EmptyState()
                      : GridView.builder(
                          padding: EdgeInsets.fromLTRB(
                              16 * k, 0, 16 * k, 100 * k),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 16 * k,
                            mainAxisSpacing: 16 * k,
                            childAspectRatio: 177 / 286,
                          ),
                          itemCount: _contacts.length,
                          itemBuilder: (context, index) {
                            final contact = _contacts[index];
                            return ContactCard(
                              contact: contact,
                              onDelete: () =>
                                  setState(() => _contacts.remove(contact)),
                            );
                          },
                        ),
                ),
              ],
            ),
            Positioned(
              right: 16 * k,
              bottom: 16 * k,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (_contacts.isNotEmpty) ...[
                    _RoundButton(
                      size: 56,
                      k: k,
                      color: AppColors.red,
                      icon: Icons.delete_outline_rounded,
                      iconColor: AppColors.cream,
                      onTap: _clearAll,
                    ),
                    SizedBox(height: 9 * k),
                  ],
                  _RoundButton(
                    size: 56,
                    k: k,
                    color: AppColors.cream,
                    icon: Icons.add_rounded,
                    iconColor: AppColors.bg,
                    onTap: _addContact,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.size,
    required this.k,
    required this.color,
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });

  final double size;
  final double k;
  final Color color;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size * k,
        height: size * k,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16 * k),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 12 * k,
              offset: Offset(0, 4 * k),
            ),
          ],
        ),
        child: Icon(icon, size: 26 * k, color: iconColor),
      ),
    );
  }
}
