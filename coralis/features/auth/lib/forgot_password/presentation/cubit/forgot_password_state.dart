part of 'forgot_password_cubit.dart';

class ForgotPasswordStateCubit extends Equatable {
  final int step; 

  const ForgotPasswordStateCubit({required this.step});

  // Nilai awal wajib 1
  factory ForgotPasswordStateCubit.initial() => const ForgotPasswordStateCubit(step: 1);

  ForgotPasswordStateCubit copyWith({
    int? step,
  }) {
    return ForgotPasswordStateCubit(
      step: step ?? this.step,
    );
  }

  @override
  List<Object?> get props => [step];
}