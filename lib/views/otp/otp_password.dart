import 'package:blink_solution/controllers/otp_controller.dart';
import 'package:blink_solution/utils/constants.dart';
import 'package:blink_solution/views/widgets/Copyright_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class OtpPasswordscreen extends StatelessWidget {
  const OtpPasswordscreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    OtpController otpController = Get.put(OtpController());
    // TODO: implement build
    return Scaffold(
      bottomNavigationBar: CopyrightBar(),
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: whiteColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {
            Get.back();
          },
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          decoration: const BoxDecoration(color: primaryColor),
          child: Column(
            children: [
              const SizedBox(height: 40),
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 30,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.lock, color: primaryColor, size: 60),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'OTP Password',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Un code a été envoyé à vote adresse email'.tr,
                style: TextStyle(fontSize: 18, color: Colors.white),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.015),
              Expanded(
                child: Container(
                  width: MediaQuery.sizeOf(context).width,

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(60),
                    ),
                    color: whiteColor,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          otpBox(
                            context,
                            otpController,
                            otpController.firstNumberTextController,
                            otpController.firstFocusNode,
                            otpController.secondFocusNode,
                            null,
                          ),
                          otpBox(
                            context,
                            otpController,
                            otpController.secondNumberTextController,
                            otpController.secondFocusNode,
                            otpController.thirdFocusNode,
                            otpController.firstFocusNode,
                          ),
                          otpBox(
                            context,
                            otpController,
                            otpController.thirdNumberTextController,
                            otpController.thirdFocusNode,
                            otpController.fourthFocusNode,
                            otpController.secondFocusNode,
                          ),
                          otpBox(
                            context,
                            otpController,
                            otpController.fourthNumberTextController,
                            otpController.fourthFocusNode,
                            otpController.fifthFocusNode,
                            otpController.thirdFocusNode,
                          ),
                          otpBox(
                            context,
                            otpController,
                            otpController.fifthNumberTextController,
                            otpController.fifthFocusNode,
                            otpController.sixthFocusNode,
                            otpController.fourthFocusNode,
                          ),
                          otpBox(
                            context,
                            otpController,
                            otpController.sixthNumberTextController,
                            otpController.sixthFocusNode,
                            null,
                            otpController.fifthFocusNode,
                          ),
                        ],
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.05,
                      ),
                      Text(
                        "Pas de code",
                        style: TextStyle(
                          fontSize: MediaQuery.of(context).size.height * 0.02,
                          color: primaryColor,
                        ),
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.015,
                      ),
                      Obx(
                        () => otpController.resendTime.value == 0
                            ? InkWell(
                                onTap: () {
                                  otpController.resendPasswordOtp();
                                },
                                child: Text(
                                  'Renvoyer code',
                                  style: TextStyle(
                                    fontSize:
                                        MediaQuery.of(context).size.height *
                                        0.021,
                                    color: warningColor,
                                  ),
                                ),
                              )
                            : const SizedBox(),
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.015,
                      ),
                      Obx(
                        () => otpController.resendTime.value != 0
                            ? Text(
                                'Vous pourrez renvoyer aprés ${otpController.strFormatting(otpController.resendTime.value)} secondes',

                                style: TextStyle(
                                  fontSize:
                                      MediaQuery.of(context).size.height * 0.02,
                                  color: primaryColor,
                                ),
                              )
                            : const SizedBox(),
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.01,
                      ),
                      Obx(
                        () => Text(
                          otpController.invalidOtp.value ? 'Otp invalide' : '',
                          style: TextStyle(
                            fontSize:
                                MediaQuery.of(context).size.height * 0.022,
                            color: warningColor,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.012,
                      ),
                      Center(
                        child: Container(
                          width: MediaQuery.of(context).size.width * 0.5,
                          height: MediaQuery.of(context).size.height * 0.07,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: primaryColor,
                          ),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              surfaceTintColor: Colors.transparent,
                              padding: EdgeInsets.symmetric(
                                vertical: 14,
                                horizontal: 24,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(50),
                              ),
                            ),
                            onPressed: () {
                              otpController.checkPasswordOTP();
                            },
                            child: Text(
                              "Verifier".tr,
                              style: TextStyle(
                                fontSize:
                                    MediaQuery.of(context).size.height * 0.025,
                                fontWeight: FontWeight.w600,
                                color: whiteColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget otpBox(
  BuildContext context,
  OtpController otpController,
  TextEditingController controller,
  FocusNode? nowFocusNode,
  FocusNode? nextFocusNode,
  FocusNode? previousFocusNode,
) {
  return SizedBox(
    width: 40,
    child: TextField(
      cursorColor: primaryColor,
      controller: controller,
      focusNode: nowFocusNode,
      textAlign: TextAlign.center,
      maxLength: 1,
      keyboardType: TextInputType.number,
      style: TextStyle(
        fontSize: MediaQuery.of(context).size.height * 0.035,
        color: primaryColor,
      ),
      decoration: InputDecoration(
        counterText: '',
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: primaryColor),
        ),
      ),
      onChanged: (value) {
        if (value.isEmpty && nowFocusNode!.previousFocus()) {
          FocusScope.of(context).requestFocus(previousFocusNode);
        } else if (value.length == 1 && nextFocusNode != null) {
          FocusScope.of(context).requestFocus(nextFocusNode);
        }

        // final otp = otpController.firstNumberTextController.text +
        //     otpController.secondNumberTextController.text +
        //     otpController.thirdNumberTextController.text +
        //     otpController.fourthNumberTextController.text +
        //     otpController.fifthNumberTextController.text +
        //     otpController.sixthNumberTextController.text;
        // if (otp.length == 6) {
        //   otpController.verifyOTP();
        // }

        otpController.invalidOtp.value = false;
      },
    ),
  );
}
