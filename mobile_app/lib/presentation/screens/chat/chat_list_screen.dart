import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/config/routes/app_routes.dart';
import '../../../core/network/api_client.dart';
import '../../../core/utils/helpers.dart';
import '../../providers/auth_provider.dart';

class Conversation {
  final String id;
  final String otherUserId;
  final String otherUserName;
  final String? otherUserImage;
  final String? otherUserType;
  final String? lastMessage;
  final String? lastMessageType;
  final DateTime? lastMessageTime;
  final int unreadCount;
  final bool isOnline;

  Conversation({
    required this.id,
    required this.otherUserId,
    required this.otherUserName,
    this.otherUserImage,
    this.otherUserType,
    this.lastMessage,
    this.lastMessageType,
    this.lastMessageTime,
    this.unreadCount = 0,
    this.isOnline = false,
  });

  factory Conversation.fromJson(Map<String, dynamic> json) {
    return Conversation(
      id: json['id'] as String? ?? '',
      otherUserId: json['otherUserId'] as String? ?? json['other_user_id'] as String? ?? '',
      otherUserName: json['otherUserName'] as String? ?? json['other_user_name'] as String? ?? '',
      otherUserImage: json['otherUserImage'] as String? ?? json['other_user_image'] as String?,
      otherUserType: json['otherUserType'] as String? ?? json['other_user_type'] as String?,
      lastMessage: json['lastMessage'] as String? ?? json['last_message'] as String?,
      lastMessageType: json['lastMessageType'] as String? ?? json['last_message_type'] as String?,
      lastMessageTime: json['lastMessageTime'] != null
          ? DateTime.parse(json['lastMessageTime'] as String)
          : json['last_message_time'] != null
              ? DateTime.parse(json['last_message_time'] as String)
              : null,
      unreadCount: json['unreadCount'] as int? ?? json['unread_count'] as int? ?? 0,
      isOnline: json['isOnline'] as bool? ?? json['is_online'] as bool? ?? false,
    );
  }
}

final _conversationsProvider = FutureProvider.autoDispose<List<Conversation>>((ref) async {
  final api = ref.watch(apiClientProvider);
  final res = await api.get('/chat/conversations');
  final d = res.data;
  final list = d is List<dynamic>
      ? d
      : (d is Map<String, dynamic> ? d['data'] as List<dynamic>? ?? d['conversations'] as List<dynamic>? ?? [] : []);
  return list.map((e) => Conversation.fromJson(e as Map<String, dynamic>)).toList();
});

class ChatListScreen extends ConsumerStatefulWidget {
  const ChatListScreen({super.key});

  @override
  ConsumerState<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends ConsumerState<ChatListScreen> {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final conversationsAsync = ref.watch(_conversationsProvider);
    final authState = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'المحادثات',
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: Colors.transparent,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(_conversationsProvider);
        },
        child: conversationsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(
            child: Padding(
              padding: EdgeInsets.all(32.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.error_outline, size: 64.sp, color: colorScheme.error),
                  SizedBox(height: 16.h),
                  Text('حدث خطأ', style: Theme.of(context).textTheme.titleMedium),
                  SizedBox(height: 8.h),
                  Text(
                    'تعذر تحميل المحادثات',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
                  ),
                  SizedBox(height: 16.h),
                  FilledButton.icon(
                    onPressed: () => ref.invalidate(_conversationsProvider),
                    icon: const Icon(Icons.refresh),
                    label: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            ),
          ),
          data: (conversations) {
            if (conversations.isEmpty) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.all(32.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.chat_bubble_outline, size: 72.sp, color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4)),
                      SizedBox(height: 16.h),
                      Text(
                        'لا توجد محادثات حالياً',
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurface,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'عندما تبدأ محادثة مع كابتن، ستظهر هنا',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              );
            }
            return ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(vertical: 8.h),
              itemCount: conversations.length,
              separatorBuilder: (_, __) => Divider(height: 1, indent: 72.w, color: colorScheme.outlineVariant.withValues(alpha: 0.5)),
              itemBuilder: (_, index) {
                final conv = conversations[index];
                return _ConversationTile(
                  conversation: conv,
                  colorScheme: colorScheme,
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.chat,
                      arguments: {
                        'conversationId': conv.id,
                        'otherUserId': conv.otherUserId,
                        'otherUserName': conv.otherUserName,
                        'otherUserImage': conv.otherUserImage,
                        'otherUserType': conv.otherUserType ?? (authState.userType == 'customer' ? 'captain' : 'customer'),
                      },
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _ConversationTile extends StatelessWidget {
  final Conversation conversation;
  final ColorScheme colorScheme;
  final VoidCallback onTap;

  const _ConversationTile({
    required this.conversation,
    required this.colorScheme,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        child: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 26.r,
                  backgroundColor: colorScheme.primaryContainer,
                  backgroundImage: conversation.otherUserImage != null
                      ? CachedNetworkImageProvider(conversation.otherUserImage!)
                      : null,
                  child: conversation.otherUserImage == null
                      ? Icon(Icons.person, size: 28.sp, color: colorScheme.onPrimaryContainer)
                      : null,
                ),
                if (conversation.isOnline)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 12.r,
                      height: 12.r,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                        border: Border.all(color: colorScheme.surface, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          conversation.otherUserName,
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: conversation.unreadCount > 0 ? FontWeight.w700 : FontWeight.w500,
                            color: colorScheme.onSurface,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (conversation.lastMessageTime != null)
                        Text(
                          Helpers.timeAgo(conversation.lastMessageTime!),
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          conversation.lastMessage ?? 'بدون رسائل',
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: conversation.unreadCount > 0 ? colorScheme.onSurface : colorScheme.onSurfaceVariant,
                            fontWeight: conversation.unreadCount > 0 ? FontWeight.w600 : FontWeight.normal,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (conversation.unreadCount > 0) ...[
                        SizedBox(width: 8.w),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                          decoration: BoxDecoration(
                            color: colorScheme.error,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          constraints: BoxConstraints(minWidth: 20.w, minHeight: 20.h),
                          child: Text(
                            conversation.unreadCount > 99 ? '99+' : conversation.unreadCount.toString(),
                            style: TextStyle(
                              fontSize: 11.sp,
                              color: colorScheme.onError,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
