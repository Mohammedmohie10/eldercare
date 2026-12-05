import 'dart:async';

import 'package:eldersafe_app/core/providers/fall_provider.dart';
import 'package:eldersafe_app/core/utils/app_routes.dart';
import 'package:eldersafe_app/core/widgets/push_banner.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FallAlertListener extends StatefulWidget {
  final Widget child;

  const FallAlertListener({super.key, required this.child});

  @override
  State<FallAlertListener> createState() => _FallAlertListenerState();
}

class _FallAlertListenerState extends State<FallAlertListener> {
  StreamSubscription<void>? _subscription;

  @override
  void initState() {
    super.initState();
    _subscription =
        context.read<FallProvider>().alertRaised.listen((_) => _showBanner());
  }

  void _showBanner() {
    PushBanner.show(
      title: 'ElderSafe · الآن',
      body: 'احتمال سقوط. اضغط للتفاصيل.',
      onTap: () => AppRoutes.navigatorKey.currentState
          ?.pushNamed(AppRoutes.alertRoutename),
    );
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}