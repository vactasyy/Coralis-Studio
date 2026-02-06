import 'package:auth/forgot_password/presentation/bloc/forgot_password/forgot_password_bloc.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import '../../data/models/body/forgot_password_body.dart';

part 'forgot_password_state.dart';

class ForgotPasswordCubit extends MorphemeCubit<ForgotPasswordStateCubit> {
  ForgotPasswordCubit({required this.forgotPasswordBloc}) 
      : super(ForgotPasswordStateCubit.initial());

  final ForgotPasswordBloc forgotPasswordBloc;

  // Keys untuk ambil input
  final emailKey = GlobalKey<MorphemeTextFieldState>();
  final passwordKey = GlobalKey<MorphemeTextFieldState>();
  final confirmPasswordKey = GlobalKey<MorphemeTextFieldState>();

  // Variabel penampung email agar tidak hilang saat pindah step
  String _email = '';

  @override
  List<BlocProvider> blocProviders(BuildContext context) => [
        BlocProvider<ForgotPasswordBloc>(create: (context) => forgotPasswordBloc),
      ];

  @override
  List<BlocListener> blocListeners(BuildContext context) => [
        BlocListener<ForgotPasswordBloc, ForgotPasswordState>(listener: _listenerForgotPassword),
      ];

  // Fungsi Step 1: Cek Email
  void onForgotPasswordPressed(BuildContext context) {
    emailKey.validate();
    if (emailKey.isValid) {
      _email = emailKey.text; // <--- SIMPAN EMAIL KE VARIABEL
      forgotPasswordBloc.add(FetchForgotPassword(ForgotPasswordBody(email: _email)));
    }
  }

  // Fungsi Step 2: Update Password Baru
  void onResetPasswordPressed(BuildContext context) async {
    passwordKey.validate();
    confirmPasswordKey.validate();

    if (passwordKey.isValid && confirmPasswordKey.isValid) {
      try {
        // Log untuk memastikan data ada sebelum kirim
        debugPrint("Resetting for: $_email with new pass: ${passwordKey.text}");

        await locator<MorphemeHttp>().post(
          MorphemeEndpoints.resetPassword,
          body: {
            'email': _email, // Pakai variabel penampung
            'newPassword': passwordKey.text,
          },
        );
        
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Password Berhasil Diperbarui!"), backgroundColor: Colors.green),
          );
          context.pop(); // Kembali ke halaman Login
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Gagal memperbarui password"), backgroundColor: Colors.red),
          );
        }
      }
    }
  }

  void _listenerForgotPassword(BuildContext context, ForgotPasswordState forgotState) {
    if (forgotState is ForgotPasswordFailed) {
      forgotState.failure.showSnackbar(context);
    } else if (forgotState is ForgotPasswordSuccess) {
      emit(state.copyWith(step: 2)); // Pindah ke tampilan Password Baru
    }
  }

  @override
  void dispose() {
    forgotPasswordBloc.close();
    super.dispose();
  }
}