import 'package:core/core.dart';

class ForgotPasswordBody extends Equatable {
  const ForgotPasswordBody({
    this.rawBody,
    this.email,
  });

  final Map<String, dynamic>? rawBody;
  final String? email;

  Map<String, dynamic> toMap() {
    return {
      if (rawBody?.isNotEmpty ?? false) ...rawBody ?? {},
      if (email != null) 'email': email,
    };
  }

  @override
  List<Object?> get props => [
        rawBody,
        email,
      ];
}
