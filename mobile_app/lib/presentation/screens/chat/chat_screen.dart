import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dio/dio.dart';
import '../../../core/config/routes/app_routes.dart';
import '../../../core/network/api_client.dart';
import '../../../core/utils/helpers.dart';
import '../../../domain/entities/chat_message.dart';
import '../../providers/chat_provider.dart';
import '../../providers/auth_provider.dart';

class ChatScreen extends ConsumerStatefulWidget {
  final String conversationId;
  final String otherUserId;
  final String otherUserName;
  final String? otherUserImage;
  final String otherUserType;

  const ChatScreen({
    super.key,
    required this.conversationId,
    required this.otherUserId,
    required this.otherUserName,
    this.otherUserImage,
    required this.otherUserType,
  });

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final _imagePicker = ImagePicker();
  bool _isAtBottom = true;
  File? _pendingImage;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(chatProvider.notifier).getConversation(widget.conversationId);
      ref.read(chatProvider.notifier).connectToConversation(widget.conversationId);
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    ref.read(chatProvider.notifier).disconnect();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    final atBottom = (maxScroll - currentScroll) < 50;
    if (atBottom != _isAtBottom) {
      setState(() => _isAtBottom = atBottom);
    }
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty && _pendingImage == null) return;

    if (_pendingImage != null) {
      _uploadAndSendImage();
      return;
    }

    ref.read(chatProvider.notifier).sendMessage(
      widget.conversationId,
      text,
    );
    _messageController.clear();
    Future.delayed(const Duration(milliseconds: 100), _scrollToBottom);
  }

  Future<void> _uploadAndSendImage() async {
    if (_pendingImage == null) return;
    try {
      final api = ref.read(apiClientProvider);
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(_pendingImage!.path, filename: 'chat_image.jpg'),
      });
      final uploadRes = await api.upload('/uploads', data: formData);
      final d = uploadRes.data;
      final body = d is Map<String, dynamic> ? (d['data'] as Map<String, dynamic>? ?? d) : d;
      final imageUrl = body['url'] as String? ?? body['image'] as String?;

      if (imageUrl != null) {
        ref.read(chatProvider.notifier).sendMessage(
          widget.conversationId,
          '🖼️ صورة',
          type: 'image',
          metadata: {'imageUrl': imageUrl},
        );
      }
      setState(() => _pendingImage = null);
      Future.delayed(const Duration(milliseconds: 100), _scrollToBottom);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('فشل رفع الصورة: $e'), backgroundColor: Theme.of(context).colorScheme.error),
        );
      }
    }
  }

  Future<void> _pickImage() async {
    final image = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 85,
    );
    if (image != null) {
      setState(() => _pendingImage = File(image.path));
    }
  }

  void _markVisibleAsRead() {
    final state = ref.read(chatProvider);
    final unreadIds = state.messages
        .where((m) => m.senderId == widget.otherUserId && m.status != 'read')
        .map((m) => m.id)
        .toList();
    if (unreadIds.isNotEmpty) {
      ref.read(chatProvider.notifier).markAsRead(unreadIds);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final chatState = ref.watch(chatProvider);
    final authState = ref.watch(authProvider);

    final currentUserId = authState.user?.id ?? authState.captain?.id ?? '';

    ref.listen(chatProvider, (prev, next) {
      if (prev != null && prev.messages.length < next.messages.length && _isAtBottom) {
        Future.delayed(const Duration(milliseconds: 50), _scrollToBottom);
      }
      if (prev != null && prev.messages.length < next.messages.length) {
        _markVisibleAsRead();
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 18.r,
              backgroundColor: colorScheme.primaryContainer,
              backgroundImage: widget.otherUserImage != null
                  ? CachedNetworkImageProvider(widget.otherUserImage!)
                  : null,
              child: widget.otherUserImage == null
                  ? Icon(Icons.person, size: 18.sp, color: colorScheme.onPrimaryContainer)
                  : null,
            ),
            SizedBox(width: 10.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.otherUserName,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
                ),
                Text(
                  chatState.isConnected ? 'متصل الآن' : 'غير متصل',
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: chatState.isConnected ? Colors.green : colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
        centerTitle: false,
        elevation: 0,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: Colors.transparent,
      ),
      body: Column(
        children: [
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                ref.read(chatProvider.notifier).getConversation(widget.conversationId);
              },
              child: chatState.messages.isEmpty && chatState.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : chatState.messages.isEmpty
                      ? Center(
                          child: Padding(
                            padding: EdgeInsets.all(32.w),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.chat_outlined, size: 64.sp, color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4)),
                                SizedBox(height: 16.h),
                                Text(
                                  'لا توجد رسائل بعد',
                                  style: TextStyle(fontSize: 16.sp, color: colorScheme.onSurfaceVariant),
                                ),
                                Text(
                                  'أرسل رسالة لبدء المحادثة',
                                  style: TextStyle(fontSize: 13.sp, color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7)),
                                ),
                              ],
                            ),
                          ),
                        )
                      : ListView.builder(
                          controller: _scrollController,
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                          itemCount: _messageGroupCount(chatState.messages),
                          itemBuilder: (_, index) {
                            final entry = _getMessageGroup(chatState.messages, index);
                            if (entry is DateTime) {
                              return _DateSeparator(date: entry, colorScheme: colorScheme);
                            }
                            final message = entry as ChatMessage;
                            final isMe = message.senderId == currentUserId;
                            return _MessageBubble(
                              message: message,
                              isMe: isMe,
                              colorScheme: colorScheme,
                            );
                          },
                        ),
            ),
          ),
          if (_pendingImage != null)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
              color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: Image.file(
                      _pendingImage!,
                      width: 40.w,
                      height: 40.h,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      'صورة منتظرة',
                      style: TextStyle(fontSize: 13.sp, color: colorScheme.onSurfaceVariant),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.close, size: 18.sp),
                    onPressed: () => setState(() => _pendingImage = null),
                    color: colorScheme.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          Container(
            decoration: BoxDecoration(
              color: colorScheme.surface,
              border: Border(top: BorderSide(color: colorScheme.outlineVariant.withValues(alpha: 0.5))),
            ),
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 6.h),
            child: SafeArea(
              top: false,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  IconButton(
                    icon: Icon(Icons.image_outlined, color: colorScheme.onSurfaceVariant),
                    onPressed: _pickImage,
                  ),
                  Expanded(
                    child: Container(
                      constraints: BoxConstraints(maxHeight: 120.h),
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: TextField(
                        controller: _messageController,
                        textDirection: TextDirection.rtl,
                        textAlign: TextAlign.right,
                        maxLines: null,
                        style: Theme.of(context).textTheme.bodyLarge,
                        decoration: InputDecoration(
                          hintText: 'اكتب رسالة...',
                          hintTextDirection: TextDirection.rtl,
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                          hintStyle: TextStyle(color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7)),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 4.w),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    child: _messageController.text.trim().isNotEmpty || _pendingImage != null
                        ? CircleAvatar(
                            radius: 22.r,
                            backgroundColor: colorScheme.primary,
                            child: IconButton(
                              icon: Icon(Icons.send, size: 20.sp, color: colorScheme.onPrimary),
                              onPressed: _sendMessage,
                            ),
                          )
                        : CircleAvatar(
                            radius: 22.r,
                            backgroundColor: colorScheme.surfaceContainerHighest,
                            child: Icon(Icons.mic, size: 20.sp, color: colorScheme.onSurfaceVariant),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: !_isAtBottom && chatState.messages.isNotEmpty
          ? FloatingActionButton.small(
              onPressed: _scrollToBottom,
              backgroundColor: colorScheme.primaryContainer,
              child: Icon(Icons.keyboard_arrow_down, color: colorScheme.onPrimaryContainer),
            )
          : null,
    );
  }

  int _messageGroupCount(List<ChatMessage> messages) {
    int count = 0;
    DateTime? lastDate;
    for (final msg in messages) {
      final msgDate = msg.createdAt ?? DateTime.now();
      if (lastDate == null || !_isSameDay(lastDate, msgDate)) {
        count++;
        lastDate = msgDate;
      }
      count++;
    }
    return count;
  }

  Object _getMessageGroup(List<ChatMessage> messages, int index) {
    int current = 0;
    DateTime? lastDate;
    for (final msg in messages) {
      final msgDate = msg.createdAt ?? DateTime.now();
      if (lastDate == null || !_isSameDay(lastDate, msgDate)) {
        if (current == index) return msgDate;
        current++;
        lastDate = msgDate;
      }
      if (current == index) return msg;
      current++;
    }
    return messages.last;
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}

class _DateSeparator extends StatelessWidget {
  final DateTime date;
  final ColorScheme colorScheme;

  const _DateSeparator({required this.date, required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    String label;
    if (_isSameDay(date, now)) {
      label = 'اليوم';
    } else if (_isSameDay(date, now.subtract(const Duration(days: 1)))) {
      label = 'أمس';
    } else {
      label = Helpers.formatDate(date);
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      child: Center(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.sp,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}

class _MessageBubble extends StatelessWidget {
  final ChatMessage message;
  final bool isMe;
  final ColorScheme colorScheme;

  const _MessageBubble({
    required this.message,
    required this.isMe,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    final timeStr = message.createdAt != null ? Helpers.formatTime(message.createdAt!) : '';
    final showImage = message.image != null && message.image!.isNotEmpty;
    final showText = message.message != null && message.message!.isNotEmpty;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 3.h),
      child: Column(
        crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            constraints: BoxConstraints(maxWidth: 0.75.sw),
            decoration: BoxDecoration(
              color: isMe ? colorScheme.primary : colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.r),
                topRight: Radius.circular(16.r),
                bottomLeft: Radius.circular(isMe ? 16.r : 4.r),
                bottomRight: Radius.circular(isMe ? 4.r : 16.r),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (showImage)
                  GestureDetector(
                    onTap: () => _showImagePreview(context, message.image!),
                    child: ClipRRect(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
                      child: CachedNetworkImage(
                        imageUrl: message.image!,
                        width: 0.75.sw,
                        height: 200.h,
                        fit: BoxFit.cover,
                        placeholder: (_, __) => Container(
                          height: 200.h,
                          color: colorScheme.surfaceContainerHighest,
                          child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
                        ),
                        errorWidget: (_, __, ___) => Container(
                          height: 200.h,
                          color: colorScheme.surfaceContainerHighest,
                          child: Icon(Icons.broken_image, color: colorScheme.onSurfaceVariant),
                        ),
                      ),
                    ),
                  ),
                if (showText)
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      12.w,
                      showImage ? 8.h : 10.h,
                      12.w,
                      showImage ? 4.h : 6.h,
                    ),
                    child: Text(
                      message.message!,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: isMe ? colorScheme.onPrimary : colorScheme.onSurface,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                  ),
                Padding(
                  padding: EdgeInsets.fromLTRB(10.w, 0, 10.w, 4.h),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    textDirection: TextDirection.rtl,
                    children: [
                      Text(
                        timeStr,
                        style: TextStyle(
                          fontSize: 10.sp,
                          color: isMe ? colorScheme.onPrimary.withValues(alpha: 0.7) : colorScheme.onSurfaceVariant,
                        ),
                      ),
                      if (isMe) ...[
                        SizedBox(width: 4.w),
                        Icon(
                          message.status == 'read' ? Icons.done_all : Icons.done,
                          size: 14.sp,
                          color: message.status == 'read'
                              ? Colors.blue.shade300
                              : isMe
                                  ? colorScheme.onPrimary.withValues(alpha: 0.7)
                                  : colorScheme.onSurfaceVariant,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showImagePreview(BuildContext context, String imageUrl) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
            elevation: 0,
          ),
          body: Center(
            child: InteractiveViewer(
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.contain,
                placeholder: (_, __) => const CircularProgressIndicator(color: Colors.white),
                errorWidget: (_, __, ___) => const Icon(Icons.broken_image, color: Colors.white, size: 64),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
