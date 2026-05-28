// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// import '../../../../core/constants/app_colors.dart';

// import '../../dashboard/cubit/notication/notication_state.dart';
// import '../../dashboard/cubit/notication/notification_cubit.dart';
// import '../../dashboard/cubit/notication/notification_model.dart';

// class NotificationPage extends StatefulWidget {
//   const NotificationPage({super.key});

//   @override
//   State<NotificationPage> createState() => _NotificationPageState();
// }

// class _NotificationPageState extends State<NotificationPage>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;

//   @override
//   void initState() {
//     super.initState();

//     _tabController = TabController(length: 3, vsync: this);

//     context.read<NotificationCubit>().getNotifications();
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();

//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,

//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: AppColors.background,

//         title: const Text(
//           "Notifications",
//           style: TextStyle(
//             color: AppColors.textPrimary,
//             fontWeight: FontWeight.w700,
//             fontSize: 20,
//           ),
//         ),

//         actions: [
//           IconButton(
//             onPressed: () {
//               context.read<NotificationCubit>().markAllAsRead();
//             },

//             icon: const Icon(
//               Icons.done_all_rounded,
//               color: AppColors.primary,
//               size: 22,
//             ),
//           ),
//         ],

//         bottom: PreferredSize(
//           preferredSize: const Size.fromHeight(44),

//           child: Container(
//             height: 38,

//             margin: const EdgeInsets.only(left: 16, right: 16, bottom: 12),

//             padding: const EdgeInsets.all(4),

//             decoration: BoxDecoration(
//               color: AppColors.white,

//               borderRadius: BorderRadius.circular(100),

//               border: Border.all(color: AppColors.border),
//             ),

//             child: TabBar(
//               controller: _tabController,

//               dividerColor: Colors.transparent,

//               indicatorSize: TabBarIndicatorSize.tab,

//               indicator: BoxDecoration(
//                 color: AppColors.primary,

//                 borderRadius: BorderRadius.circular(100),
//               ),

//               labelColor: AppColors.white,

//               unselectedLabelColor: AppColors.textSecondary,

//               labelStyle: const TextStyle(
//                 fontSize: 13,
//                 fontWeight: FontWeight.w600,
//               ),

//               unselectedLabelStyle: const TextStyle(
//                 fontSize: 13,
//                 fontWeight: FontWeight.w500,
//               ),

//               splashBorderRadius: BorderRadius.circular(100),

//               overlayColor: WidgetStateProperty.all(Colors.transparent),

//               tabs: const [
//                 Tab(height: 30, text: "All"),

//                 Tab(height: 30, text: "Unread"),

//                 Tab(height: 30, text: "Read"),
//               ],
//             ),
//           ),
//         ),
//       ),
//       body: BlocBuilder<NotificationCubit, NotificationState>(
//         builder: (context, state) {
//           if (state is NotificationLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           if (state is NotificationError) {
//             return Center(
//               child: Text(
//                 state.error,
//                 style: const TextStyle(color: AppColors.textSecondary),
//               ),
//             );
//           }

//           if (state is NotificationLoaded) {
//             final allNotifications = state.notifications;

//             final unreadNotifications = allNotifications
//                 .where((e) => !e.isRead)
//                 .toList();

//             final readNotifications = allNotifications
//                 .where((e) => e.isRead)
//                 .toList();

//             return TabBarView(
//               controller: _tabController,

//               children: [
//                 _notificationList(allNotifications),

//                 _notificationList(unreadNotifications),

//                 _notificationList(readNotifications),
//               ],
//             );
//           }

//           return const SizedBox();
//         },
//       ),
//     );
//   }

//   Widget _notificationList(List<NotificationModel> notifications) {
//     if (notifications.isEmpty) {
//       return Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,

//           children: const [
//             Icon(Icons.notifications_off, size: 70, color: AppColors.border),

//             SizedBox(height: 14),

//             Text(
//               "No Notifications",
//               style: TextStyle(
//                 fontSize: 16,
//                 color: AppColors.textSecondary,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ],
//         ),
//       );
//     }

//     return RefreshIndicator(
//       color: AppColors.primary,

//       onRefresh: () async {
//         await context.read<NotificationCubit>().getNotifications();
//       },

//       child: ListView.builder(
//         padding: const EdgeInsets.all(16),

//         itemCount: notifications.length,

//         itemBuilder: (context, index) {
//           final notification = notifications[index];

//           return _notificationCard(notification);
//         },
//       ),
//     );
//   }

//   Widget _notificationCard(NotificationModel notification) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 14),

//       padding: const EdgeInsets.all(14),

//       decoration: BoxDecoration(
//         color: AppColors.white,

//         borderRadius: BorderRadius.circular(20),

//         border: Border.all(
//           color: notification.isRead
//               ? AppColors.border
//               : AppColors.primary.withOpacity(0.2),
//         ),

//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.03),

//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),

//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,

//         children: [
//           Container(
//             height: 52,
//             width: 52,

//             decoration: BoxDecoration(
//               color: notification.isRead
//                   ? AppColors.border.withOpacity(0.4)
//                   : AppColors.primary.withOpacity(0.1),

//               borderRadius: BorderRadius.circular(16),
//             ),

//             child: Icon(
//               notification.isRead
//                   ? Icons.notifications_none
//                   : Icons.notifications_active,

//               color: notification.isRead
//                   ? AppColors.textSecondary
//                   : AppColors.primary,
//             ),
//           ),

//           const SizedBox(width: 14),

//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,

//               children: [
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Text(
//                         notification.title,

//                         style: TextStyle(
//                           fontSize: 16,

//                           fontWeight: FontWeight.w700,

//                           color: AppColors.textPrimary,
//                         ),
//                       ),
//                     ),

//                     if (!notification.isRead)
//                       Container(
//                         height: 10,
//                         width: 10,

//                         decoration: const BoxDecoration(
//                           color: AppColors.primary,

//                           shape: BoxShape.circle,
//                         ),
//                       ),
//                   ],
//                 ),

//                 const SizedBox(height: 8),

//                 Text(
//                   notification.message,

//                   style: const TextStyle(
//                     fontSize: 14,
//                     height: 1.5,

//                     color: AppColors.textSecondary,
//                   ),
//                 ),

//                 const SizedBox(height: 14),

//                 Row(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         context.read<NotificationCubit>().markAsRead(
//                           notification.id,
//                         );
//                       },

//                       child: Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 14,
//                           vertical: 8,
//                         ),

//                         decoration: BoxDecoration(
//                           color: AppColors.primary.withOpacity(0.08),

//                           borderRadius: BorderRadius.circular(10),
//                         ),

//                         child: const Text(
//                           "Mark Read",

//                           style: TextStyle(
//                             fontSize: 12,

//                             fontWeight: FontWeight.w600,

//                             color: AppColors.primary,
//                           ),
//                         ),
//                       ),
//                     ),

//                     const SizedBox(width: 10),

//                     GestureDetector(
//                       onTap: () {
//                         context.read<NotificationCubit>().deleteNotification(
//                           notification.id,
//                         );
//                       },

//                       child: Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 14,
//                           vertical: 8,
//                         ),

//                         decoration: BoxDecoration(
//                           color: AppColors.danger.withOpacity(0.08),

//                           borderRadius: BorderRadius.circular(10),
//                         ),

//                         child: const Text(
//                           "Delete",

//                           style: TextStyle(
//                             fontSize: 12,

//                             fontWeight: FontWeight.w600,

//                             color: AppColors.danger,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/constants/app_colors.dart';
import '../../dashboard/cubit/notication/notication_state.dart';
import '../../dashboard/cubit/notication/notification_cubit.dart';
import '../../dashboard/cubit/notication/notification_model.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 3, vsync: this);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NotificationCubit>().getNotifications();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F3),

      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primary,
          backgroundColor: AppColors.white,
          strokeWidth: 2.6,
          displacement: 80,

          onRefresh: () async {
            context.read<NotificationCubit>().getNotifications();
          },
          child: Column(
            children: [
              /// ================= HEADER =================
              Container(
                margin: const EdgeInsets.fromLTRB(20, 16, 20, 18),

                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: const [
                              Text(
                                "Notifications",
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.textPrimary,
                                  letterSpacing: -.5,
                                ),
                              ),

                              SizedBox(height: 6),

                              Text(
                                "Stay updated with vault activities",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: AppColors.textSecondary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),

                        GestureDetector(
                          onTap: () {
                            context.read<NotificationCubit>().markAllAsRead();
                          },

                          child: Container(
                            padding: const EdgeInsets.all(14),

                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(18),

                              border: Border.all(color: AppColors.border),

                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(.03),
                                  blurRadius: 18,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),

                            child: const Icon(
                              Icons.done_all_rounded,
                              color: AppColors.primary,
                              size: 22,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    /// ================= MODERN TAB =================
                    Container(
                      height: 58,

                      padding: const EdgeInsets.all(6),

                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(22),

                        border: Border.all(color: AppColors.border),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(.03),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),

                      child: TabBar(
                        controller: _tabController,

                        dividerColor: Colors.transparent,

                        indicatorSize: TabBarIndicatorSize.tab,

                        splashBorderRadius: BorderRadius.circular(18),

                        overlayColor: WidgetStateProperty.all(
                          Colors.transparent,
                        ),

                        indicator: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(18),
                        ),

                        labelColor: Colors.white,

                        unselectedLabelColor: AppColors.textSecondary,

                        labelStyle: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),

                        unselectedLabelStyle: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),

                        tabs: const [
                          Tab(text: "All"),
                          Tab(text: "Unread"),
                          Tab(text: "Read"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              /// ================= BODY =================
              Expanded(
                child: BlocBuilder<NotificationCubit, NotificationState>(
                  builder: (context, state) {
                    if (state is NotificationLoading) {
                      return _notificationShimmer();
                    }

                    if (state is NotificationError) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30),

                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Container(
                                width: 90,
                                height: 90,

                                decoration: BoxDecoration(
                                  color: Colors.red.withOpacity(.08),
                                  shape: BoxShape.circle,
                                ),

                                child: const Icon(
                                  Icons.error_outline_rounded,
                                  size: 40,
                                  color: Colors.red,
                                ),
                              ),

                              const SizedBox(height: 22),

                              Text(
                                state.error,

                                textAlign: TextAlign.center,

                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 15,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    if (state is NotificationLoaded) {
                      final allNotifications = state.notifications;

                      final unreadNotifications = allNotifications
                          .where((e) => !e.isRead)
                          .toList();

                      final readNotifications = allNotifications
                          .where((e) => e.isRead)
                          .toList();

                      return TabBarView(
                        controller: _tabController,

                        children: [
                          _notificationList(allNotifications),

                          _notificationList(unreadNotifications),

                          _notificationList(readNotifications),
                        ],
                      );
                    }

                    return const SizedBox();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ================= LIST =================

  Widget _notificationList(List<NotificationModel> notifications) {
    if (notifications.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Container(
              width: 100,
              height: 100,

              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(.06),
                shape: BoxShape.circle,
              ),

              child: const Icon(
                Icons.notifications_off_outlined,
                size: 42,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: 22),

            const Text(
              "No Notifications Yet",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "All your vault updates & alerts\nwill appear here",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      // physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 120),

      itemCount: notifications.length,

      itemBuilder: (context, index) {
        final notification = notifications[index];

        return _notificationCard(notification);
      },
    );
  }

  /// ================= CARD =================

  Widget _notificationCard(NotificationModel notification) {
    final bool isUnread = !notification.isRead;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: AppColors.white,

        borderRadius: BorderRadius.circular(26),

        border: Border.all(
          color: isUnread
              ? AppColors.primary.withOpacity(.18)
              : AppColors.border,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.03),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          /// ================= ICON =================
          Container(
            width: 58,
            height: 58,

            decoration: BoxDecoration(
              color: isUnread
                  ? AppColors.primary.withOpacity(.10)
                  : const Color(0xFFF3F4EF),

              borderRadius: BorderRadius.circular(18),
            ),

            child: Icon(
              isUnread
                  ? Icons.notifications_active_rounded
                  : Icons.notifications_none_rounded,

              color: isUnread ? AppColors.primary : AppColors.textSecondary,
            ),
          ),

          const SizedBox(width: 14),

          /// ================= CONTENT =================
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Expanded(
                      child: Text(
                        notification.title,

                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                          height: 1.3,
                        ),
                      ),
                    ),

                    if (isUnread)
                      Container(
                        width: 10,
                        height: 10,

                        margin: const EdgeInsets.only(top: 5),

                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 10),

                Text(
                  notification.message,

                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.6,
                    color: AppColors.textSecondary,
                  ),
                ),

                const SizedBox(height: 18),

                Row(
                  children: [
                    if (isUnread)
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            context.read<NotificationCubit>().markAsRead(
                              notification.id,
                            );
                          },

                          child: Container(
                            height: 42,

                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(.08),

                              borderRadius: BorderRadius.circular(14),
                            ),

                            alignment: Alignment.center,

                            child: const Text(
                              "Mark Read",

                              style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                      ),

                    if (isUnread) const SizedBox(width: 10),

                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          context.read<NotificationCubit>().deleteNotification(
                            notification.id,
                          );
                        },

                        child: Container(
                          height: 42,

                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(.08),

                            borderRadius: BorderRadius.circular(14),
                          ),

                          alignment: Alignment.center,

                          child: const Text(
                            "Delete",

                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// ================= SHIMMER =================

  Widget _notificationShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,

      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 120),

        itemCount: 6,

        itemBuilder: (_, index) {
          return Container(
            height: 150,

            margin: const EdgeInsets.only(bottom: 16),

            padding: const EdgeInsets.all(16),

            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(26),
            ),

            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Container(
                  width: 58,
                  height: 58,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Container(
                        height: 16,
                        width: double.infinity,
                        color: Colors.white,
                      ),

                      const SizedBox(height: 12),

                      Container(
                        height: 12,
                        width: double.infinity,
                        color: Colors.white,
                      ),

                      const SizedBox(height: 8),

                      Container(height: 12, width: 180, color: Colors.white),

                      const Spacer(),

                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 42,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: Container(
                              height: 42,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
