import 'package:flutter_bloc/flutter_bloc.dart';
import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatInitial());

  //  تحميل الرسائل (مبدئيًا بيانات محلية)
  void loadMessages() {
    emit(ChatLoading());
    Future.delayed(const Duration(milliseconds: 800), () {
      emit(
        ChatLoaded([
          {"text": "Hi, is the apartment available?", "isMe": false},
          {"text": "Yes! You can visit tomorrow.", "isMe": true},
        ]),
      );
    });
  }

  void sendMessage(String text) {
    if (state is ChatLoaded) {
      final messages = List<Map<String, dynamic>>.from(
        (state as ChatLoaded).messages,
      );
      messages.add({"text": text, "isMe": true});
      emit(ChatLoaded(messages));
    }
  }
}
