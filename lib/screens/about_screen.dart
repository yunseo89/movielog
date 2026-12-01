import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../theme/app_text_styles.dart';
import '../view_models/about_view_model.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final version = context.watch<AboutViewModel>().versionLabel;
    return Scaffold(
      appBar: AppBar(title: const Text('앱 정보'), centerTitle: true),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 32),
            Center(
              child: Image.asset('assets/logos/movielog_logo.png', width: 96),
            ),
            const SizedBox(height: 16),
            const Text(
              'MovieLog',
              textAlign: TextAlign.center,
              style: AppTextStyles.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              '버전 $version',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodySmall,
            ),
            const SizedBox(height: 32),
            Card.outlined(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '영화 정보 · TMDB',
                      style: AppTextStyles.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    Image.asset(
                      'assets/logos/tmdb_logo.png',
                      width: 88,
                      semanticLabel: 'TMDB',
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'This product uses the TMDB API but is not endorsed or certified by TMDB.',
                      style: AppTextStyles.bodyMedium,
                    ),
                    const SizedBox(height: 8),
                    const SelectableText(
                      'https://www.themoviedb.org',
                      style: AppTextStyles.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
            TextButton(
              onPressed: () => showLicensePage(
                context: context,
                applicationName: 'MovieLog',
              ),
              child: const Text('오픈소스 라이선스 보기'),
            ),
          ],
        ),
      ),
    );
  }
}
