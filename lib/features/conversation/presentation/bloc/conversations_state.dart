import 'package:chat_app/features/conversation/domain/entities/conversation_entity.dart';

abstract class ConversationsState {}

class ConversationsInitial extends ConversationsState {}

class ConversationsLoading extends ConversationsState {}

class ConversationLoaded extends ConversationsState {
  final List<ConversationEntity> conversations;

  ConversationLoaded(this.conversations);
}

class ConversationsError extends ConversationsState {
  final String message;
  ConversationsError(this.message);
}
