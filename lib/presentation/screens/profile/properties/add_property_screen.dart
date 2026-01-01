import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/app_theme.dart';
import '../../../../data/models/home.dart';
import '../../../../data/models/user_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../logic/cubit/home/home_cubit.dart';
import '../../../widgets/app_widgets.dart';

class AddPropertyScreen extends StatefulWidget {
  final Home? homeToEdit;

  const AddPropertyScreen({super.key, this.homeToEdit});

  @override
  State<AddPropertyScreen> createState() => _AddPropertyScreenState();
}

class _AddPropertyScreenState extends State<AddPropertyScreen> {
  final _formKey = GlobalKey<FormState>();
  final List<File> _images = [];
  final picker = ImagePicker();

  String? title;
  String? description;
  String? category;
  String? governorate;
  String? city;
  double? price;

  final Map<String, List<String>> cityMap = {
    "Damascus": ["Mazzeh", "Barzeh", "Kafr Souseh"],
    "Aleppo": ["New City", "Aziziyeh"],
    "Homs": ["Fairouzeh", "Inshaat"],
  };

  Future<void> _pickImage() async {
    final XFile? picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) setState(() => _images.add(File(picked.path)));
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.homeToEdit == null ? t.addProperty : t.editProperty),
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(t.photos, style: theme.textTheme.titleMedium),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ..._images.map(
                    (img) => Image.file(
                      img,
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  GestureDetector(
                    onTap: _pickImage,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        border: Border.all(color: theme.dividerColor),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.add_a_photo,
                        color: AppTheme.blue,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              AppTextField(
                label: t.listingTitle,
                initialValue: widget.homeToEdit?.title ?? '',
                onSaved: (v) => title = v,
              ),
              AppTextField(
                label: t.description,
                initialValue: widget.homeToEdit?.description ?? '',
                maxLines: 3,
                onSaved: (v) => description = v,
              ),
              AppDropdownField(
                label: t.propertyType,
                value: category,
                items: ["House", "Apartment", "Villa"],
                onChanged: (v) => setState(() => category = v),
              ),
              AppTextField(
                label: t.pricePerDay,
                keyboardType: TextInputType.number,
                onSaved: (v) => price = double.tryParse(v ?? '0'),
              ),
              AppDropdownField(
                label: t.governorate,
                value: governorate,
                items: cityMap.keys.toList(),
                onChanged: (v) => setState(() {
                  governorate = v;
                  city = null;
                }),
              ),
              if (governorate != null)
                AppDropdownField(
                  label: t.city,
                  value: city,
                  items: cityMap[governorate]!,
                  onChanged: (v) => setState(() => city = v),
                ),

              const SizedBox(height: 24),
              AppPrimaryButton(
                label: t.save,
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();

                    final newHome = Home(
                      id: DateTime.now().millisecondsSinceEpoch,
                      title: title ?? '',
                      description: description ?? '',
                      category: category ?? '',
                      governorate: governorate ?? '',
                      city: city ?? '',
                      area: 100,
                      pricePerDay: price ?? 0,
                      rating: 0,
                      images: _images.map((e) => e.path).toList(),
                      owner: UserModel(
                        name: "Alex Doe",
                        phone: "+1 123-456-7890",
                        imageUrl: "assets/images/user.jpg",
                      ),
                    );

                    context.read<HomeCubit>().addHome(newHome);
                    Navigator.pop(context);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
