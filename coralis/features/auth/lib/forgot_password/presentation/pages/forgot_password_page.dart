import 'package:auth/forgot_password/presentation/bloc/forgot_password/forgot_password_bloc.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';

import '../../../shared/helper/validator_value_helper.dart';
import '../cubit/forgot_password_cubit.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage>
    with MorphemeStatePage<ForgotPasswordPage, ForgotPasswordCubit> {
  @override
  ForgotPasswordCubit setCubit() => locator();

  @override
  Widget buildWidget(BuildContext context) {
    final forgotPasswordState = context.watch<ForgotPasswordBloc>().state;
    // Seleksi step secara reaktif
    final step = context.select((ForgotPasswordCubit element) => element.state.step);

    return Scaffold(
      appBar: AppBar(
        title: Text(step == 1 ? context.s.forgotPassword : "Reset Password"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(ConstantSizes.s16),
        children: [
          MorphemeText.bodyMedium(
            step == 1 
                ? context.s.messageForgotPassword 
                : "Masukkan password baru Anda.",
            color: context.color.grey,
          ),
          const MorphemeSpacing.vertical24(),

          if (step == 1) ...[
            MorphemeTextField(
              key: cubit.emailKey,
              title: context.s.email,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(hintText: context.s.yourEmail),
              validator: ValidatorValueHelper.validatorEmail,
            ),
            const MorphemeSpacing.vertical32(),
            MorphemeButton.elevated(
              isLoading: forgotPasswordState is ForgotPasswordLoading,
              text: "Lanjutkan",
              onPressed: () => cubit.onForgotPasswordPressed(context),
            ),
          ] else ...[
            MorphemeTextField(
              key: cubit.passwordKey,
              title: "Password Baru",
              isPassword: true,
              decoration: const InputDecoration(hintText: "Minimal 6 karakter"),
              validator: ValidatorValueHelper.validatorPassword,
            ),
            const MorphemeSpacing.vertical16(),
            MorphemeTextField(
              key: cubit.confirmPasswordKey,
              title: "Konfirmasi Password Baru",
              isPassword: true,
              decoration: const InputDecoration(hintText: "Ulangi password baru"),
              // VALIDATOR MANUAL AGAR TIDAK UBAH HELPER
              validator: (context, value) {
                if (value != cubit.passwordKey.text) {
                  return ValidatorValue(
                    message: "Password tidak cocok",
                    showStatusMessage: ShowStatusMessage.error,
                  );
                }
                return null;
              },
            ),
            const MorphemeSpacing.vertical32(),
            MorphemeButton.elevated(
              text: "Simpan Password Baru",
              onPressed: () => cubit.onResetPasswordPressed(context),
            ),
          ],
        ],
      ),
    );
  }
}