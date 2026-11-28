import 'dart:async';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';

class OemGuidesScreen extends StatefulWidget {
  const OemGuidesScreen({super.key});

  @override
  State<OemGuidesScreen> createState() => _OemGuidesScreenState();
}

class _OemGuidesScreenState extends State<OemGuidesScreen> {
  String _manufacturer = 'Unknown';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    unawaited(_detectManufacturer());
  }

  Future<void> _detectManufacturer() async {
    if (!Platform.isAndroid) {
      setState(() {
        _manufacturer = 'Not Android';
        _loading = false;
      });
      return;
    }

    final deviceInfo = DeviceInfoPlugin();
    final androidInfo = await deviceInfo.androidInfo;
    setState(() {
      _manufacturer = androidInfo.manufacturer.toLowerCase();
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Background Settings Guide'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          const Icon(Icons.phone_android, size: 36),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Detected Device Manufacturer:',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  _manufacturer.toUpperCase(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onPrimaryContainer,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Manufacturer Specific Instructions',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 12),
                  _buildInstructionsCard(_manufacturer),
                ],
              ),
            ),
    );
  }

  Widget _buildInstructionsCard(String manufacturer) {
    if (manufacturer.contains('xiaomi') || manufacturer.contains('redmi')) {
      return _buildGuideCard(
        title: 'Xiaomi / Redmi (MIUI / HyperOS)',
        steps: const [
          'Open System Settings -> Apps -> Manage Apps -> Medication Reminder.',
          'Enable "Autostart".',
          'Tap "Battery Saver" and select "No restrictions".',
          'In Permissions, allow "Display pop-up windows while running in background".',
        ],
      );
    } else if (manufacturer.contains('samsung')) {
      return _buildGuideCard(
        title: 'Samsung (One UI)',
        steps: const [
          'Open Device Care / Device Maintenance -> Battery.',
          'Tap "Background usage limits".',
          'Ensure Medication Reminder is NOT in "Sleeping apps" or "Deep sleeping apps".',
          'Add Medication Reminder to "Never auto-sleeping apps".',
        ],
      );
    } else if (manufacturer.contains('oppo') || manufacturer.contains('realme')) {
      return _buildGuideCard(
        title: 'Oppo / Realme (ColorOS / Realme UI)',
        steps: const [
          'Open App Info -> Battery Usage.',
          'Enable "Allow background activity" and "Allow auto-launch".',
          'In Phone Manager -> Privacy permissions -> Startup manager, allow Medication Reminder.',
        ],
      );
    } else if (manufacturer.contains('huawei') || manufacturer.contains('honor')) {
      return _buildGuideCard(
        title: 'Huawei / Honor (EMUI / Magic UI)',
        steps: const [
          'Open Settings -> Battery -> App Launch.',
          'Find Medication Reminder and turn off "Manage automatically".',
          'Enable "Auto-launch", "Secondary launch", and "Run in background".',
        ],
      );
    } else if (manufacturer.contains('vivo')) {
      return _buildGuideCard(
        title: 'Vivo (Funtouch OS)',
        steps: const [
          'Open iManager -> App Manager -> Autostart manager.',
          'Enable Autostart for Medication Reminder.',
          'Open Battery -> High background power consumption, turn ON for Medication Reminder.',
        ],
      );
    }

    return _buildGuideCard(
      title: 'Standard Android Device',
      steps: const [
        'Open System Settings -> Apps -> Medication Reminder.',
        'Tap "Battery" or "App battery usage".',
        'Select "Unrestricted" or "Don\'t optimize".',
        'Ensure Notifications are set to Allowed and High Priority.',
      ],
    );
  }

  Widget _buildGuideCard({
    required String title,
    required List<String> steps,
  }) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const Divider(height: 24),
            ...steps.asMap().entries.map((entry) {
              final idx = entry.key + 1;
              final step = entry.value;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 12,
                      child: Text(
                        '$idx',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        step,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
