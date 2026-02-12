import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../shared/models/message.dart';
import '../../../../shared/services/websocket_service.dart';
import '../../domain/entities/message_entity.dart';
import '../../domain/usecases/get_messages.dart';
import '../../domain/usecases/send_message.dart';
import '../../domain/usecases/mark_messages_as_read.dart';
import 'chat_event.dart';
import 'chat_state.dart';

/// 聊天 BLoC
@injectable
class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final GetMessages getMessages;
  final SendMessage sendMessage;
  final MarkMessagesAsRead markMessagesAsRead;
  final WebSocketService _webSocketService;

  String? _currentConversationId;
  int _currentPage = 1;
  final int _pageSize = 20;

  // WebSocket 订阅
  StreamSubscription<Message>? _messageSubscription;
  StreamSubscription<TypingStatus>? _typingSubscription;
  StreamSubscription<ReadReceipt>? _readReceiptSubscription;

  ChatBloc({
    required this.getMessages,
    required this.sendMessage,
    required this.markMessagesAsRead,
    required WebSocketService webSocketService,
  })  : _webSocketService = webSocketService,
        super(const ChatInitial()) {
    on<ChatLoadMessagesRequested>(_onLoadMessages);
    on<ChatLoadMoreMessagesRequested>(_onLoadMoreMessages);
    on<ChatSendTextMessage>(_onSendTextMessage);
    on<ChatSendImageMessage>(_onSendImageMessage);
    on<ChatMessageReceived>(_onMessageReceived);
    on<ChatMessageRead>(_onMessageRead);
    on<ChatTypingStatusChanged>(_onTypingStatusChanged);
    on<ChatSendTypingStatus>(_onSendTypingStatus);

    // 订阅 WebSocket 流
    _subscribeToWebSocket();
  }

  Future<void> _onLoadMessages(
    ChatLoadMessagesRequested event,
    Emitter<ChatState> emit,
  ) async {
    emit(const ChatLoading());
    _currentConversationId = event.conversationId;
    _currentPage = 1;

    final result = await getMessages(
      GetMessagesParams(
        conversationId: event.conversationId,
        page: _currentPage,
        size: _pageSize,
      ),
    );

    result.fold(
      (failure) => emit(ChatError(message: failure.message)),
      (messages) {
        // 标记消息为已读
        _markMessagesAsRead(messages);

        emit(ChatMessagesLoaded(
          messages: messages,
          conversationId: event.conversationId,
          otherUserId: event.otherUserId,
          otherUserName: event.otherUserName,
          otherUserAvatar: event.otherUserAvatar,
          hasMore: messages.length >= _pageSize,
        ));
      },
    );
  }

  Future<void> _onLoadMoreMessages(
    ChatLoadMoreMessagesRequested event,
    Emitter<ChatState> emit,
  ) async {
    if (state is! ChatMessagesLoaded) return;

    final currentState = state as ChatMessagesLoaded;
    if (!currentState.hasMore) return;

    _currentPage++;

    final result = await getMessages(
      GetMessagesParams(
        conversationId: currentState.conversationId,
        page: _currentPage,
        size: _pageSize,
      ),
    );

    result.fold(
      (failure) {
        _currentPage--; // 回滚页码
        emit(ChatError(message: failure.message));
      },
      (newMessages) {
        if (newMessages.isEmpty) {
          _currentPage--; // 回滚页码
        }

        final allMessages = [...currentState.messages, ...newMessages];
        emit(currentState.copyWith(
          messages: allMessages,
          hasMore: newMessages.length >= _pageSize,
        ));
      },
    );
  }

  Future<void> _onSendTextMessage(
    ChatSendTextMessage event,
    Emitter<ChatState> emit,
  ) async {
    if (state is! ChatMessagesLoaded) return;

    final currentState = state as ChatMessagesLoaded;
    if (event.content.trim().isEmpty) return;

    // 创建临时消息
    final tempMessage = MessageEntity(
      id: 'temp_${DateTime.now().millisecondsSinceEpoch}',
      conversationId: currentState.conversationId,
      senderId: 'current_user', // TODO: 从当前用户信息获取
      content: event.content,
      type: MessageType.text,
      createdAt: DateTime.now(),
      isRead: false,
    );

    // 立即显示临时消息
    final updatedMessages = [tempMessage, ...currentState.messages];
    emit(ChatSending(
      messages: updatedMessages,
      conversationId: currentState.conversationId,
      otherUserId: currentState.otherUserId,
      otherUserName: currentState.otherUserName,
      otherUserAvatar: currentState.otherUserAvatar,
    ));

    // 发送消息
    final result = await sendMessage(
      SendMessageParams(
        conversationId: currentState.conversationId,
        content: event.content,
        type: MessageType.text,
      ),
    );

    result.fold(
      (failure) {
        // 发送失败，移除临时消息
        emit(ChatError(message: failure.message));
      },
      (sentMessage) {
        // 发送成功，替换临时消息
        final finalMessages = [sentMessage, ...currentState.messages];
        emit(currentState.copyWith(messages: finalMessages));
      },
    );
  }

  Future<void> _onSendImageMessage(
    ChatSendImageMessage event,
    Emitter<ChatState> emit,
  ) async {
    if (state is! ChatMessagesLoaded) return;

    final currentState = state as ChatMessagesLoaded;

    // 创建临时消息
    final tempMessage = MessageEntity(
      id: 'temp_${DateTime.now().millisecondsSinceEpoch}',
      conversationId: currentState.conversationId,
      senderId: 'current_user',
      content: event.imagePath,
      type: MessageType.image,
      createdAt: DateTime.now(),
      isRead: false,
    );

    // 立即显示临时消息
    final updatedMessages = [tempMessage, ...currentState.messages];
    emit(ChatSending(
      messages: updatedMessages,
      conversationId: currentState.conversationId,
      otherUserId: currentState.otherUserId,
      otherUserName: currentState.otherUserName,
      otherUserAvatar: currentState.otherUserAvatar,
    ));

    // 发送消息
    final result = await sendMessage(
      SendMessageParams(
        conversationId: currentState.conversationId,
        content: event.imagePath,
        type: MessageType.image,
      ),
    );

    result.fold(
      (failure) {
        emit(ChatError(message: failure.message));
      },
      (sentMessage) {
        final finalMessages = [sentMessage, ...currentState.messages];
        emit(currentState.copyWith(messages: finalMessages));
      },
    );
  }

  Future<void> _onMessageReceived(
    ChatMessageReceived event,
    Emitter<ChatState> emit,
  ) async {
    if (state is! ChatMessagesLoaded) return;

    final currentState = state as ChatMessagesLoaded;

    // 检查是否是当前会话的消息
    if (event.message.conversationId != currentState.conversationId) {
      return;
    }

    // 标记消息为已读
    await markMessagesAsRead(
      MarkMessagesAsReadParams(
        conversationId: currentState.conversationId,
      ),
    );

    // 添加新消息到列表顶部
    final updatedMessages = [event.message, ...currentState.messages];
    emit(currentState.copyWith(messages: updatedMessages));
  }

  Future<void> _onMessageRead(
    ChatMessageRead event,
    Emitter<ChatState> emit,
  ) async {
    if (state is! ChatMessagesLoaded) return;

    final currentState = state as ChatMessagesLoaded;

    // 更新消息的已读状态
    final updatedMessages = currentState.messages.map((msg) {
      if (msg.id == event.messageId) {
        return msg.copyWith(isRead: true);
      }
      return msg;
    }).toList();

    emit(currentState.copyWith(messages: updatedMessages));
  }

  Future<void> _markMessagesAsRead(List<MessageEntity> messages) async {
    if (_currentConversationId != null) {
      await markMessagesAsRead(
        MarkMessagesAsReadParams(
          conversationId: _currentConversationId!,
        ),
      );
    }
  }

  // ============ WebSocket 集成 ============

  /// 订阅 WebSocket 流
  void _subscribeToWebSocket() {
    // 订阅新消息
    _messageSubscription = _webSocketService.messageStream.listen(
      (message) {
        add(ChatMessageReceived(message: _mapMessageToEntity(message)));
      },
    );

    // 订阅输入状态
    _typingSubscription = _webSocketService.typingStream.listen(
      (typingStatus) {
        add(ChatTypingStatusChanged(
          userId: typingStatus.userId,
          isTyping: typingStatus.isTyping,
        ));
      },
    );

    // 订阅已读回执
    _readReceiptSubscription = _webSocketService.readReceiptStream.listen(
      (readReceipt) {
        add(ChatMessageRead(messageId: readReceipt.conversationId));
      },
    );
  }

  /// 处理输入状态变更
  Future<void> _onTypingStatusChanged(
    ChatTypingStatusChanged event,
    Emitter<ChatState> emit,
  ) async {
    if (state is! ChatMessagesLoaded) return;

    final currentState = state as ChatMessagesLoaded;

    // 只处理当前聊天对象的输入状态
    if (event.userId == currentState.otherUserId) {
      emit(currentState.copyWith(isOtherUserTyping: event.isTyping));
    }
  }

  /// 发送输入状态
  Future<void> _onSendTypingStatus(
    ChatSendTypingStatus event,
    Emitter<ChatState> emit,
  ) async {
    if (_currentConversationId == null) return;

    try {
      await _webSocketService.sendTypingStatus(
        conversationId: _currentConversationId!,
        toUserId: event.toUserId,
        isTyping: event.isTyping,
      );
    } catch (e) {
      // 发送失败不处理
    }
  }

  /// 将 Message 模型映射为 MessageEntity
  MessageEntity _mapMessageToEntity(Message message) {
    return MessageEntity(
      id: message.id,
      conversationId: message.conversationId,
      senderId: message.senderId,
      content: message.content,
      type: message.type,
      createdAt: message.createdAt,
      isRead: message.isRead,
      isRecalled: message.isRecalled,
      metadata: message.metadata,
    );
  }

  @override
  Future<void> close() async {
    await _messageSubscription?.cancel();
    await _typingSubscription?.cancel();
    await _readReceiptSubscription?.cancel();
    return super.close();
  }
}
