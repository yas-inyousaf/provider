import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:statemanagment/providers/themeprovider/theme.dart';
import 'info.dart';
import 'infocard.dart';

class HomesScreens extends StatelessWidget {
  const HomesScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Session 2"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          Consumer<Themeprovider>(
            builder: (context, theme, _) => IconButton(
              onPressed: () => theme.toggleTheme(),
              icon: Icon(
                theme.isDarkMode ? Icons.dark_mode : Icons.light_mode,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Consumer Widget",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Consumer<Themeprovider>(
              child: const Padding(
                padding: EdgeInsets.only(top: 9),
                child: Text(
                  'This label never rebuilds (passed as child)',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              builder: (context, theme, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    child!,
                    const SizedBox(height: 12),
                    InfoCard(
                      label: "Current Theme",
                      value: theme.isDarkMode ? "Dark Mode" : "Light Mode",
                    ),
                    InfoCard(
                      label: "Accent Color",
                      value: theme.accentColor,
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
