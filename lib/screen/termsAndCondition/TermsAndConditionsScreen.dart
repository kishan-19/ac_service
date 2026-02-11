import 'package:ac_service/network/base_class.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../constant/colors.dart';
import '../../widgets/common_widget.dart';
import '../../widgets/no_internet.dart';

class TermsAndConditionsScreen extends StatefulWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  BaseState<TermsAndConditionsScreen> createState() =>
      _TermsAndConditionsScreenState();
}

class _TermsAndConditionsScreenState extends BaseState<TermsAndConditionsScreen> {
  bool isAccepted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            Navigator.pop(context);
          },
          child: getBackArrow(),
        ),
        backgroundColor: white,
        elevation: 0,
        centerTitle: false,
        title: getTitle("Terms & Conditions".toUpperCase()),
        titleSpacing: 0,
      ),
      body:!isOnline ? MyNoInternetWidget(() {}) : Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              physics: BouncingScrollPhysics(),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  SectionTitle("1. Acceptance of Terms"),
                  SectionText(
                    "By using this application, you agree to comply with these Terms & Conditions.",
                  ),

                  SectionTitle("2. App Usage"),
                  SectionText(
                    "This app manages AC service jobs, technicians, services, payments, invoices, and leads.",
                  ),

                  SectionTitle("3. Admin & Technician Roles"),
                  SectionText(
                    "Admins manage jobs, technicians, services, and payments. "
                        "Technicians handle assigned jobs and update job status.",
                  ),

                  SectionTitle("4. Job & Payment Rules"),
                  SectionText(
                    "Job updates and payment details must be accurate. "
                        "Invoices are generated based on provided data.",
                  ),

                  SectionTitle("5. Account Security"),
                  SectionText(
                    "Users must keep their login credentials secure. "
                        "Any misuse of the account is the user's responsibility.",
                  ),

                  SectionTitle("6. Changes to Terms"),
                  SectionText(
                    "Terms may be updated anytime. Continued use means acceptance.",
                  ),

                ],
              ),
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 5,
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Checkbox(
                      value: isAccepted,
                      onChanged: (value) {
                        setState(() {
                          isAccepted = value ?? false;
                        });
                      },
                    ),
                    const Expanded(
                      child: Text(
                        "I have read and agree to the Terms & Conditions",
                      ),
                    ),
                  ],
                ),
                const Gap(10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: isAccepted
                        ? () {
                      Navigator.pop(context, true);
                    }
                        : null,
                    child: const Text("Accept & Continue"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  @override
  void castStatefulWidget() {
    widget is TermsAndConditionsScreen;
  }
}

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class SectionText extends StatelessWidget {
  final String text;
  const SectionText(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: getRegularTextStyle(color: blackLight),
    );
  }
}
