import 'package:auth/register/presentation/bloc/register/register_bloc.dart';
import 'package:auth/register/data/models/body/register_body.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';

part 'register_state.dart';

class RegisterCubit extends MorphemeCubit<RegisterStateCubit> {
  RegisterCubit({
    required this.registerBloc,
  }) : super(const RegisterStateCubit());

  final RegisterBloc registerBloc;

  // Key untuk validasi TextField
  final emailKey = GlobalKey<MorphemeTextFieldState>();
  final passwordKey = GlobalKey<MorphemeTextFieldState>();

  @override
  List<BlocProvider> blocProviders(BuildContext context) => [
        BlocProvider<RegisterBloc>(create: (context) => registerBloc),
      ];
  @override
  List<BlocListener> blocListeners(BuildContext context) => [
        BlocListener<RegisterBloc, RegisterState>(listener: _listenerRegister),
      ];
  @override
  void dispose() {
    registerBloc.close();
    super.dispose();
  }

  bool _isValid() => emailKey.isValid && passwordKey.isValid;

  void _setValidate() {
    emailKey.validate();
    passwordKey.validate();
  }

  void onSignUpWithEmailPressed(BuildContext context) {
    _setValidate();
    if (_isValid()) {
      registerBloc.add(
        FetchRegister(
          RegisterBody(
            email: emailKey.text,
            password: passwordKey.text,
          ),
        ),
      );
    }
  }

  void onLoginPressed(BuildContext context) => context.pop();

  void _listenerRegister(BuildContext context, RegisterState state) {
    // Menggunakan pengecekan 'is' untuk menghindari error generator maybeWhen
    if (state is RegisterFailed) {
      state.failure.showSnackbar(context);
    } else if (state is RegisterSuccess) {
      // Menggunakan ScaffoldMessenger standar agar tidak merah
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Registration Successful! Please login."),
          backgroundColor: Colors.green,
        ),
      );
      // Kembali ke halaman login
      context.pop();
    }
  }

  void listenerRegisterBloc(BuildContext context, RegisterState state) {
    state.when(
      onFailed: (state) {
        // handle failed state
      },
      onSuccess: (state) {
        // handle success state
      },
    );
  }
}
