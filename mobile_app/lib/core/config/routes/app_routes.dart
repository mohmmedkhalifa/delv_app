import 'package:flutter/material.dart';
import 'package:delv_mobile/presentation/screens/auth/login_screen.dart';
import 'package:delv_mobile/presentation/screens/auth/customer_register_screen.dart';
import 'package:delv_mobile/presentation/screens/auth/captain_register_screen.dart';
import 'package:delv_mobile/presentation/screens/customer/customer_home_screen.dart';
import 'package:delv_mobile/presentation/screens/customer/create_order_screen.dart';
import 'package:delv_mobile/presentation/screens/customer/select_captain_screen.dart';
import 'package:delv_mobile/presentation/screens/customer/track_order_screen.dart';
import 'package:delv_mobile/presentation/screens/customer/order_history_screen.dart';
import 'package:delv_mobile/presentation/screens/customer/customer_profile_screen.dart';
import 'package:delv_mobile/presentation/screens/customer/customer_complaints_screen.dart';
import 'package:delv_mobile/presentation/screens/captain/captain_home_screen.dart';
import 'package:delv_mobile/presentation/screens/captain/incoming_orders_screen.dart';
import 'package:delv_mobile/presentation/screens/captain/order_management_screen.dart';
import 'package:delv_mobile/presentation/screens/captain/delivery_history_screen.dart';
import 'package:delv_mobile/presentation/screens/captain/earnings_screen.dart';
import 'package:delv_mobile/presentation/screens/captain/subscription_status_screen.dart';
import 'package:delv_mobile/presentation/screens/captain/manual_subscription_screen.dart';
import 'package:delv_mobile/presentation/screens/captain/captain_profile_screen.dart';
import 'package:delv_mobile/presentation/screens/captain/captain_complaints_screen.dart';
import 'package:delv_mobile/presentation/screens/chat/chat_list_screen.dart';
import 'package:delv_mobile/presentation/screens/chat/chat_screen.dart';
import 'package:delv_mobile/presentation/screens/notifications/notifications_screen.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String customerRegister = '/customer/register';
  static const String captainRegister = '/captain/register';

  static const String customerHome = '/customer/home';
  static const String customerCreateOrder = '/customer/create-order';
  static const String customerSelectCaptain = '/customer/select-captain';
  static const String customerTrackOrder = '/customer/track-order';
  static const String customerOrderHistory = '/customer/order-history';
  static const String customerProfile = '/customer/profile';
  static const String customerComplaints = '/customer/complaints';

  static const String captainHome = '/captain/home';
  static const String captainIncomingOrders = '/captain/incoming-orders';
  static const String captainOrderManagement = '/captain/order-management';
  static const String captainDeliveryHistory = '/captain/delivery-history';
  static const String captainEarnings = '/captain/earnings';
  static const String captainSubscription = '/captain/subscription';
  static const String captainManualSubscription = '/captain/manual-subscription';
  static const String captainProfile = '/captain/profile';
  static const String captainComplaints = '/captain/complaints';

  static const String chatList = '/chat-list';
  static const String chat = '/chat';
  static const String notifications = '/notifications';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final uri = Uri.parse(settings.name ?? '/');
    final path = uri.path;
    final queryParams = uri.queryParameters;
    final args = settings.arguments;

    WidgetBuilder builder;

    switch (path) {
      case splash:
        builder = (_) => const SizedBox();
      case login:
        builder = (_) => const LoginScreen();
      case customerRegister:
        builder = (_) => const CustomerRegisterScreen();
      case captainRegister:
        builder = (_) => const CaptainRegisterScreen();
      case customerHome:
        builder = (_) => const CustomerHomeScreen();
      case customerCreateOrder:
        builder = (_) => const CreateOrderScreen();
      case customerSelectCaptain:
        final a = args is Map<String, dynamic> ? args : <String, dynamic>{};
        builder = (_) => SelectCaptainScreen(
          orderId: a['orderId'] as String? ?? '',
        );
      case customerTrackOrder:
        final a = args is Map<String, dynamic> ? args : <String, dynamic>{};
        builder = (_) => TrackOrderScreen(
          orderId: a['orderId'] as String? ?? '',
        );
      case customerOrderHistory:
        builder = (_) => const OrderHistoryScreen();
      case customerProfile:
        builder = (_) => const CustomerProfileScreen();
      case customerComplaints:
        builder = (_) => const CustomerComplaintsScreen();
      case captainHome:
        builder = (_) => const CaptainHomeScreen();
      case captainIncomingOrders:
        builder = (_) => const IncomingOrdersScreen();
      case captainOrderManagement:
        final a = args is Map<String, dynamic> ? args : <String, dynamic>{};
        builder = (_) => OrderManagementScreen(
          orderId: a['orderId'] as String? ?? '',
        );
      case captainDeliveryHistory:
        builder = (_) => const DeliveryHistoryScreen();
      case captainEarnings:
        builder = (_) => const EarningsScreen();
      case captainSubscription:
        builder = (_) => const SubscriptionStatusScreen();
      case captainManualSubscription:
        builder = (_) => const ManualSubscriptionScreen();
      case captainProfile:
        builder = (_) => const CaptainProfileScreen();
      case captainComplaints:
        builder = (_) => const CaptainComplaintsScreen();
      case chatList:
        builder = (_) => const ChatListScreen();
      case chat:
        builder = (_) {
          final a = args is Map<String, dynamic>
              ? args
              : <String, dynamic>{};
          return ChatScreen(
            conversationId: a['conversationId'] as String? ?? '',
            otherUserId: a['otherUserId'] as String? ?? '',
            otherUserName: a['otherUserName'] as String? ?? '',
            otherUserImage: a['otherUserImage'] as String?,
            otherUserType: a['otherUserType'] as String? ?? 'captain',
          );
        };
      case notifications:
        builder = (_) => const NotificationsScreen();
      default:
        builder = (_) => const SizedBox();
    }

    return MaterialPageRoute(
      builder: builder,
      settings: settings,
    );
  }
}
