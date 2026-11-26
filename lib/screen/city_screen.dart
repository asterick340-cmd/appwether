import 'package:flutter/material.dart';
import 'package:weather_app/data/cities_data.dart';
import 'package:weather_app/utils/colors.dart';
import 'package:weather_app/utils/text_styles.dart';
import 'package:weather_app/widgets/custom_btn.dart';

class CitySelectionScreen extends StatelessWidget {
  const CitySelectionScreen({super.key, required this.currentCity});

  final String currentCity;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColor.gradientTop, AppColor.gradientBottom],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Row(
                  children: [
                    RoundIconButton(
                      icon: Icons.arrow_back_ios_new,
                      iconSize: 18,
                      onTap: () => Navigator.pop(context),
                    ),
                    const Expanded(
                      child: Center(
                        child: Text(
                          'Выберите город',
                          style: AppTextStyle.screenTitle,
                        ),
                      ),
                    ),
                    const SizedBox(width: 44),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: cityList.length,
                  itemBuilder: (context, index) {
                    final city = cityList[index];
                    final isSelected = city['name'] == currentCity;

                    return GestureDetector(
                      onTap: () => Navigator.pop(context, city),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        height: 58,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.white
                              : Colors.white.withAlpha(50),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              size: 20,
                              color: isSelected
                                  ? AppColor.primaryBlue
                                  : Colors.white,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                city['name'],
                                style: isSelected
                                    ? AppTextStyle.cityItemSelected
                                    : AppTextStyle.cityItem.copyWith(
                                        color: Colors.white,
                                      ),
                              ),
                            ),
                            if (isSelected)
                              const Icon(
                                Icons.check_circle,
                                color: AppColor.primaryBlue,
                                size: 22,
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}