import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../appquanty/Hints.dart';
import '../../appquanty/VlaidationFile.dart';
import '../../appquanty/constSize.dart';
import '../../appquanty/constantcolor.dart';
import 'model_registration.dart';

class RegNameField extends StatelessWidget {
  final TextEditingController controller;

  const RegNameField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return RegTextField(
      controller: controller,
      hintText: patientnameHint,
      validator: Validation.validateName,
      isDate: false,
    );
  }
}

class RegAddressField extends StatelessWidget {
  final TextEditingController controller;

  const RegAddressField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return RegTextField(
      controller: controller,
      hintText: addressHint,
      isDate: false,
    );
  }
}

class RegGenderSelector extends StatelessWidget {
  final String? selectedGender;
  final Function(String?) onChanged;

  const RegGenderSelector({
    super.key,
    required this.selectedGender,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      child: Row(
        children: [
          Text(
            newRegdata.genderLabel,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: Kh5),
          ),
          Expanded(
            child: Wrap(
              spacing: 2,
              children: genderOptions.map((gender) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Radio<String>(
                      value: gender.value,
                      groupValue: selectedGender,
                      activeColor: KdoctorHeaderBlue,
                      onChanged: onChanged,
                    ),
                    Text(
                      gender.label,
                      style: TextStyle(color: Kdark, fontSize: Kh6),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class RegMobileField extends StatelessWidget {
  final TextEditingController controller;

  const RegMobileField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return RegTextField(
      validator: Validation.validateMobile,
      controller: controller,
      hintText: mobileHints,
      isDate: false,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
    );
  }
}

class RegEmailField extends StatelessWidget {
  final TextEditingController controller;

  const RegEmailField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return RegTextField(
      validator: Validation.validateEmail,
      controller: controller,
      hintText: emailHint,
      isDate: false,
    );
  }
}

class RegDOBField extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onTap;

  const RegDOBField({super.key, required this.controller, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return RegTextField(
      controller: controller,
      hintText: DobHint,
      isDate: true,
      onTap: onTap,
    );
  }
}

class RegSecondaryContactField extends StatelessWidget {
  final TextEditingController controller;

  const RegSecondaryContactField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return RegTextField(
      validator: Validation.validateMobile,
      controller: controller,
      hintText: secondHint,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      isDate: false,
    );
  }
}

class RegReferredBy extends StatelessWidget {
  final String? selectedRefer;
  final Function(String?) onChanged;

  const RegReferredBy({super.key, required this.selectedRefer, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 10),
      child: Row(
        children: [
          Text(
            newRegdata.referLabel,
            style: TextStyle(fontWeight: FontWeight.w500, fontSize: Kh5),
          ),
          Expanded(
            child: Wrap(
              spacing: 5,
              children: referTypes.map((referred) => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Radio<String>(
                    value: referred.value,
                    groupValue: selectedRefer,
                    activeColor: KdoctorHeaderBlue,
                    onChanged: onChanged,
                  ),
                  Text(
                    referred.name,
                    style: TextStyle(color: Kdark, fontSize: Kh6),
                  ),
                ],
              )).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
