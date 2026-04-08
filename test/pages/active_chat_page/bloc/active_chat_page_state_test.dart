import 'package:chatbot_app/models/enums/plans.dart';
import 'package:chatbot_app/pages/active_chat_page/bloc/active_chat_page_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ActiveChatPageState', () {
    test('copyWith updates userPlan and clears nullable fields explicitly', () {
      const initialState = ActiveChatPageState(
        userName: 'A',
        userPlan: Plans.free,
        errorMessage: 'failed',
      );

      final nextState = initialState.copyWith(
        userPlan: Plans.pro,
        clearErrorMessage: true,
      );

      expect(nextState.userPlan, Plans.pro);
      expect(nextState.errorMessage, isNull);
    });
  });
}
