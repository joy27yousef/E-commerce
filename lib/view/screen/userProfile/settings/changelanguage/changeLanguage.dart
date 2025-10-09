import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';

class ChangeLanguage extends StatelessWidget {
  const ChangeLanguage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ListTile(
              leading: SizedBox(
                height: 18,
                width: 24,
                child: CountryFlag.fromCountryCode('gb'),
              ),
              title: Text(
                'English',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            SizedBox(height: 10),
            Divider(color: Colors.grey.shade300),
            SizedBox(height: 10),
            ListTile(
              leading: SizedBox(
                height: 18,
                width: 24,
                child: CountryFlag.fromCountryCode('sa'),
              ),
              title: Text(
                'Arabic',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
