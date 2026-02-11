import 'package:flutter/material.dart';
import 'package:flutter_ticketing_apps/core/components/spaces.dart';
import 'package:flutter_ticketing_apps/core/constants/colors.dart';
import 'package:flutter_ticketing_apps/core/extensions/build_context_ext.dart';
import 'package:flutter_ticketing_apps/ui/home/payment_success_screen.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:timer_count_down/timer_count_down.dart';

class PaymentQrisDialog extends StatelessWidget {
  const PaymentQrisDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Show this QR code to customer'),
          const SpaceHeight(24),
          InkWell(
            onTap: () => context.pushReplacement(PaymentSuccessScreen()),
            child: SizedBox(
              width: 200,
              height: 200,
              child: QrImageView(
                data: 'https://www.instagram.com/iniwaan?igsh=YmFlYnJhZDl4MGZm&utm_source=qr',
                version: QrVersions.auto,
              ),
            ),
          ),
          const SpaceHeight(24),
          Countdown(
            seconds: 60,
            build: (context, time) {
              return Text(
                '${time.toInt()}s',
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
