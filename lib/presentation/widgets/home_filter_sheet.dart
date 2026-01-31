import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../logic/cubit/home/home_cubit.dart';
import '../../../l10n/app_localizations.dart';

class HomeFilterSheet extends StatefulWidget {
  const HomeFilterSheet({super.key});

  @override
  State<HomeFilterSheet> createState() => _HomeFilterSheetState();
}

class _HomeFilterSheetState extends State<HomeFilterSheet> {
  String? selectedCity;
  String? selectedRegion;
  RangeValues priceRange = const RangeValues(50, 500);
  RangeValues areaRange = const RangeValues(40, 400);

<<<<<<< HEAD
=======
  // 🏙️ المدن والمناطق باللغتين
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
  final Map<String, Map<String, List<String>>> regionsMap = {
    "ar": {
      "دمشق": ["المزة", "برزة", "كفرسوسة", "القابون"],
      "حلب": ["الحمدانية", "السيف", "العزيزية"],
      "حمص": ["الإنشاءات", "الغوطة", "الحميدية"],
      "اللاذقية": ["الكورنيش", "المشروع", "الزراعة"],
    },
    "en": {
      "Damascus": ["Mazzeh", "Barzeh", "Kafr Souseh", "Qaboun"],
      "Aleppo": ["Hamra", "Seif AlDawla", "Aziziyeh"],
      "Homs": ["Inshaat", "Ghotiya", "Hamidiyah"],
      "Latakia": ["Corniche", "Mashroua", "Sisiyeh"],
    },
  };

<<<<<<< HEAD
  final Map<String, int> governorateMap = {
    "Damascus": 1,
    "Aleppo": 2,
    "Homs": 3,
    "Latakia": 4,
  };

  final Map<String, int> cityMap = {
    "Mazzeh": 1,
    "Barzeh": 2,
    "Kafr Souseh": 3,
    "Qaboun": 4,
    "Hamra": 5,
    "Aziziyeh": 6,
  };

=======
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final lang = Localizations.localeOf(context).languageCode;
    final cities = regionsMap[lang]!.keys.toList();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: SingleChildScrollView(
<<<<<<< HEAD
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Text(
            t.filterOptions,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          DropdownButtonFormField<String>(
            value: selectedCity,
            decoration: InputDecoration(
              labelText: t.city,
              border: const OutlineInputBorder(),
            ),
            items: cities
                .map(
                  (city) => DropdownMenuItem(value: city, child: Text(city)),
            )
                .toList(),
            onChanged: (v) {
              setState(() {
                selectedCity = v;
                selectedRegion = null;
              });
            },
          ),
          const SizedBox(height: 16),

          DropdownButtonFormField<String>(
            value: selectedRegion,
            decoration: InputDecoration(
              labelText: t.region,
              border: const OutlineInputBorder(),
            ),
            items: selectedCity == null
                ? []
                : regionsMap[lang]![selectedCity]!
                .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                .toList(),
            onChanged: (v) => setState(() => selectedRegion = v),
          ),
          const SizedBox(height: 20),

          Text(
            t.pricePerDay,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
          ),
          RangeSlider(
            values: priceRange,
            min: 50,
            max: 500,
            divisions: 9,
            activeColor: theme.colorScheme.primary,
            labels: RangeLabels(
              "${priceRange.start.round()} \$",
              "${priceRange.end.round()} \$",
            ),
            onChanged: (values) {
              setState(() => priceRange = values);
            },
          ),
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
          Text("${t.from} ${priceRange.start.round()} \$"),
      Text("${t.to} ${priceRange.end.round()} \$"),
              ],
          ),
              const SizedBox(height: 24),

              Text(
                t.area,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              RangeSlider(
                values: areaRange,
                min: 40,
                max: 400,
                divisions: 9,
                activeColor: theme.colorScheme.primary,
                labels: RangeLabels(
                  "${areaRange.start.round()} m²",
                  "${areaRange.end.round()} m²",
                ),
                onChanged: (values) {
                  setState(() => areaRange = values);
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("${t.from} ${areaRange.start.round()} m²"),
                  Text("${t.to} ${areaRange.end.round()} m²"),
                ],
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 20,
                    ),
                  ),

                  onPressed: () async {
                    final governorateId = governorateMap[selectedCity];
                    final cityId = cityMap[selectedRegion];

                    // ✅ طباعة للمراقبة
                    print("🏙️ اختيار المستخدم:");
                    print("Governorate: $governorateId, City: $cityId");
                    print("Price: ${priceRange.start} - ${priceRange.end}");
                    print("Area: ${areaRange.start} - ${areaRange.end}");

                    // ✅ نفذ الفلترة
                    await context.read<HomeCubit>().applyFilters({
                      "governorate_id": governorateId,
                      "city_id": cityId,
                      "minPrice": priceRange.start,
                      "maxPrice": priceRange.end,
                      "minArea": areaRange.start,
                      "maxArea": areaRange.end,
                    });

                    // ✅ بعد انتهاء الفلترة، أغلق النافذة
                    if (context.mounted) Navigator.pop(context);
                  },


                  child: Text(
                    t.applyFilter,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
      ),
    );
  }
}
=======
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t.filterOptions,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // 📍 المحافظة
            DropdownButtonFormField<String>(
              value: selectedCity,
              decoration: InputDecoration(
                labelText: t.city,
                border: const OutlineInputBorder(),
              ),
              items: cities
                  .map(
                    (city) => DropdownMenuItem(value: city, child: Text(city)),
                  )
                  .toList(),
              onChanged: (v) {
                setState(() {
                  selectedCity = v;
                  selectedRegion = null;
                });
              },
            ),
            const SizedBox(height: 16),

            // 🏘️ المنطقة
            DropdownButtonFormField<String>(
              value: selectedRegion,
              decoration: InputDecoration(
                labelText: t.region,
                border: const OutlineInputBorder(),
              ),
              items: selectedCity == null
                  ? []
                  : regionsMap[lang]![selectedCity]!
                        .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                        .toList(),
              onChanged: (v) => setState(() => selectedRegion = v),
            ),
            const SizedBox(height: 20),

            // 💵 مجال السعر
            Text(
              t.pricePerDay,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            RangeSlider(
              values: priceRange,
              min: 50,
              max: 500,
              divisions: 9,
              activeColor: theme.colorScheme.primary,
              labels: RangeLabels(
                "${priceRange.start.round()} \$",
                "${priceRange.end.round()} \$",
              ),
              onChanged: (values) {
                setState(() => priceRange = values);
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("${t.from} ${priceRange.start.round()} \$"),
                Text("${t.to} ${priceRange.end.round()} \$"),
              ],
            ),
            const SizedBox(height: 24),

            // 📏 مجال المساحة
            Text(
              t.area,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            RangeSlider(
              values: areaRange,
              min: 40,
              max: 400,
              divisions: 9,
              activeColor: theme.colorScheme.primary,
              labels: RangeLabels(
                "${areaRange.start.round()} m²",
                "${areaRange.end.round()} m²",
              ),
              onChanged: (values) {
                setState(() => areaRange = values);
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("${t.from} ${areaRange.start.round()} m²"),
                Text("${t.to} ${areaRange.end.round()} m²"),
              ],
            ),
            const SizedBox(height: 30),

            // ✅ زر تطبيق الفلترة
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 20,
                  ),
                ),
                onPressed: () {
                  context.read<HomeCubit>().applyFilters({
                    "city": selectedCity,
                    "region": selectedRegion,
                    "minPrice": priceRange.start,
                    "maxPrice": priceRange.end,
                    "minArea": areaRange.start,
                    "maxArea": areaRange.end,
                  });
                  Navigator.pop(context);
                },
                child: Text(
                  t.applyFilter,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
>>>>>>> 6b1b1f6e40d613b0d99f6360050437f81b11f6d2
