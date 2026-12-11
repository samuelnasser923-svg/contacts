import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../models/contact.dart';
import '../theme/app_theme.dart';

/// One card in the "Home Screen" grid.
///
/// Measured off the frame: 177 wide, square picture on top, cream info panel
/// 109 tall with the email row, the phone row and the red Delete button.
class ContactCard extends StatelessWidget {
  const ContactCard({super.key, required this.contact, required this.onDelete});

  final Contact contact;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final k = context.k;
    final radius = BorderRadius.circular(16 * k);

    return Container(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 10 * k,
            offset: Offset(0, 4 * k),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 177 * k,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (contact.photo != null)
                    Image.memory(contact.photo!, fit: BoxFit.cover)
                  else
                    Container(
                      color: AppColors.card,
                      padding: EdgeInsets.all(52 * k),
                      child: Lottie.asset(
                        'assets/animations/image_picker.json',
                        fit: BoxFit.contain,
                      ),
                    ),
                  Positioned(
                    left: 7 * k,
                    bottom: 8 * k,
                    child: Container(
                      height: 35 * k,
                      padding: EdgeInsets.symmetric(horizontal: 10 * k),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.cream,
                        borderRadius: BorderRadius.circular(8 * k),
                      ),
                      child: Text(
                        contact.name,
                        style: TextStyle(
                          color: AppColors.bg,
                          fontSize: 14 * k,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              color: AppColors.cream,
              height: 109 * k,
              padding: EdgeInsets.fromLTRB(8 * k, 12 * k, 4 * k, 8 * k),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _InfoRow(
                    icon: Icons.mail_outline_rounded,
                    text: contact.email,
                    k: k,
                  ),
                  SizedBox(height: 6 * k),
                  _InfoRow(
                    icon: Icons.phone_enabled_rounded,
                    text: contact.phone,
                    k: k,
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: onDelete,
                    child: Container(
                      height: 31 * k,
                      decoration: BoxDecoration(
                        color: AppColors.red,
                        borderRadius: BorderRadius.circular(8 * k),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.delete_outline_rounded,
                              size: 14 * k, color: AppColors.cream),
                          SizedBox(width: 6 * k),
                          Text(
                            'Delete',
                            style: TextStyle(
                              color: AppColors.cream,
                              fontSize: 12 * k,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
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

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text, required this.k});

  final IconData icon;
  final String text;
  final double k;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16 * k, color: AppColors.bg),
        SizedBox(width: 6 * k),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppColors.bg,
              fontSize: 12 * k,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}
