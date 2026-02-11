import 'package:flutter/material.dart';
import 'package:flutter_ticketing_apps/core/components/button.dart';
import 'package:flutter_ticketing_apps/core/components/spaces.dart';
import 'package:flutter_ticketing_apps/core/constants/colors.dart';

class LogoutTicketDialog extends StatefulWidget {
  const LogoutTicketDialog({super.key});

  @override
  State<LogoutTicketDialog> createState() => _LogoutTicketDialogState();
}

class _LogoutTicketDialogState extends State<LogoutTicketDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Logout'),
          SpaceHeight(12),
          Text(
            'Apakah anda yakin ingin logout',
            style: TextStyle(
              fontSize: 16,
              color: AppColors.black.withOpacity(65 / 100),
            ),
          ),
          SpaceHeight(12),
          Row(
            children: [
              Flexible(
                child: Button.filled(
                  onPressed: () {},
                  color: AppColors.buttonCancel,
                  height: 44,
                  fontSize: 14,
                  borderRadius: 8,
                  textColor: AppColors.grey,
                  label: 'Batalkan',
                ),
              ),
              Flexible(
                child: Button.filled(
                  onPressed: () {}, 
                  borderRadius: 8,
                  height: 44,
                  fontSize: 14,
                  label: 'Logout',
              ),
              )
            ],
          
          ),
        ],
      ),
    );
  }
}
