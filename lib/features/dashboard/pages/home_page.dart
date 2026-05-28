// import 'package:fl_chart/fl_chart.dart'
//     show PieChart, PieChartData, PieChartSectionData;
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:go_router/go_router.dart';
// import 'package:share_plus/share_plus.dart';
// import '../../../app.dart';
// import '../../../core/constants/app_colors.dart';
// import '../../../core/widgets/app_snakbar.dart';
// import '../bottom_nav_bar.dart';
// import '../cubit/valut_cubit/vault_cubit.dart';
// import '../cubit/valut_cubit/vault_model.dart';
// import '../widgets/header.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> with RouteAware {
//   int _selectedNavIndex = 0;

//   @override
//   void initState() {
//     super.initState();

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       context.read<VaultCubit>().getMyVaults();
//     });
//   }

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     routeObserver.subscribe(this, ModalRoute.of(context)! as PageRoute);
//   }

//   @override
//   void didPopNext() {
//     // 👇 triggers when coming back to Home
//     context.read<VaultCubit>().getMyVaults();
//   }

//   @override
//   void dispose() {
//     routeObserver.unsubscribe(this);
//     super.dispose();
//   }

//   /*
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,

//       bottomNavigationBar: const AppBottomNavBar(currentIndex: 0),

//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           context.push('/create-vault');
//         },
//         backgroundColor: AppColors.primary,
//         foregroundColor: Colors.white,
//         tooltip: 'Create New Vault',
//         child: const Icon(Icons.add),
//       ),
//       body: SafeArea(
//         child: RefreshIndicator(
//           onRefresh: () async {
//             context.read<VaultCubit>().getMyVaults();
//           },
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.all(20),
//             physics: const AlwaysScrollableScrollPhysics(),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Header(),
//                 const SizedBox(height: 24),
//                 const Text(
//                   "My Vaults",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
//                 ),
//                 const SizedBox(height: 16),
//                 BlocConsumer<VaultCubit, VaultState>(
//                   listener: (context, state) {
//                     if (state is VaultFailure) {
//                       context.showSnackbar(
//                         message: state.error,
//                         backgroundColor: AppColors.danger,
//                       );
//                     }
//                     if (state is VaultDeleted) {
//                       context.showSnackbar(
//                         message: state.message,
//                         backgroundColor: AppColors.success,
//                       );
//                       context.read<VaultCubit>().getMyVaults();
//                     }
//                   },
//                   builder: (context, state) {
//                     if (state is VaultLoading) {
//                       return const Center(child: CircularProgressIndicator());
//                     }

//                     if (state is VaultsLoaded) {
//                       final vaults = state.vaults;

//                       final totalVaults = vaults.length;
//                       final lockedVaults = vaults
//                           .where((e) => e.isLocked)
//                           .length;
//                       final unlockedVaults = vaults
//                           .where((e) => !e.isLocked)
//                           .length;

//                       if (vaults.isEmpty) {
//                         return Center(
//                           child: Column(
//                             children: [
//                               const SizedBox(height: 40),
//                               Icon(
//                                 Icons.security,
//                                 size: 80,
//                                 color: AppColors.textSecondary.withOpacity(.3),
//                               ),
//                               const SizedBox(height: 20),
//                               const Text(
//                                 "No Vaults Yet",
//                                 style: TextStyle(
//                                   fontSize: 18,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                               const SizedBox(height: 8),
//                               const Text(
//                                 "Create your first vault to get started",
//                                 style: TextStyle(
//                                   color: AppColors.textSecondary,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         );
//                       }

//                       return Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           /// ---------- OVERVIEW ----------
//                           Row(
//                             children: [
//                               Expanded(
//                                 child: _StatsCard(
//                                   title: "Total",
//                                   value: totalVaults.toString(),
//                                   icon: Icons.folder_copy_outlined,
//                                 ),
//                               ),
//                               const SizedBox(width: 10),
//                               Expanded(
//                                 child: _StatsCard(
//                                   title: "Locked",
//                                   value: lockedVaults.toString(),
//                                   icon: Icons.lock_outline,
//                                 ),
//                               ),
//                               const SizedBox(width: 10),
//                               Expanded(
//                                 child: _StatsCard(
//                                   title: "Unlocked",
//                                   value: unlockedVaults.toString(),
//                                   icon: Icons.lock_open_outlined,
//                                 ),
//                               ),
//                             ],
//                           ),

//                           const SizedBox(height: 20),

//                           const Text(
//                             "Recent Vaults",
//                             style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w700,
//                             ),
//                           ),

//                           const SizedBox(height: 12),

//                           // ListView.builder(
//                           //   shrinkWrap: true,
//                           //   physics: const NeverScrollableScrollPhysics(),
//                           //   itemCount: vaults.length,
//                           //   itemBuilder: (context, index) {
//                           //     return VaultCard(vault: vaults[index]);
//                           //   },
//                           // ),
//                           GridView.builder(
//                             shrinkWrap: true,
//                             physics: const NeverScrollableScrollPhysics(),
//                             itemCount: vaults.length,
//                             gridDelegate:
//                                 const SliverGridDelegateWithFixedCrossAxisCount(
//                                   crossAxisCount: 2,
//                                   mainAxisSpacing: 12,
//                                   crossAxisSpacing: 12,
//                                   childAspectRatio: 0.78,
//                                 ),
//                             itemBuilder: (context, index) {
//                               return VaultCard(vault: vaults[index]);
//                             },
//                           ),
//                         ],
//                       );
//                     }

//                     if (state is VaultFailure) {
//                       return Center(child: Text(state.error));
//                     }

//                     return const SizedBox.shrink();
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   */

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F6FA),

//       bottomNavigationBar: const AppBottomNavBar(currentIndex: 0),

//       floatingActionButton: FloatingActionButton(
//         onPressed: () => context.push('/create-vault'),
//         backgroundColor: AppColors.primary,
//         child: const Icon(Icons.add, color: AppColors.background),
//       ),

//       body: SafeArea(
//         child: RefreshIndicator(
//           onRefresh: () async {
//             context.read<VaultCubit>().getMyVaults();
//           },

//           child: BlocBuilder<VaultCubit, VaultState>(
//             builder: (context, state) {
//               if (state is VaultLoading) {
//                 return const Center(child: CircularProgressIndicator());
//               }

//               if (state is! VaultsLoaded) {
//                 return const SizedBox();
//               }

//               final vaults = state.vaults;

//               final total = vaults.length;
//               final locked = vaults.where((e) => e.isLocked).length;
//               final unlocked = vaults.where((e) => !e.isLocked).length;

//               return CustomScrollView(
//                 physics: const AlwaysScrollableScrollPhysics(
//                   parent: BouncingScrollPhysics(),
//                 ),

//                 slivers: [
//                   /// HEADER (optional app header)
//                   SliverToBoxAdapter(
//                     child: Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 20),
//                       child: const Header(),
//                     ),
//                   ),

//                   const SliverToBoxAdapter(child: SizedBox(height: 10)),

//                   /// DASHBOARD PIE + STATS
//                   SliverToBoxAdapter(child: _header(total, locked, unlocked)),

//                   const SliverToBoxAdapter(child: SizedBox(height: 20)),

//                   /// FILTERS
//                   SliverToBoxAdapter(child: _quickFilters()),

//                   const SliverToBoxAdapter(child: SizedBox(height: 20)),

//                   /// GRID
//                   _vaultGrid(vaults),

//                   const SliverToBoxAdapter(child: SizedBox(height: 20)),
//                 ],
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }

// Widget _header(int total, int locked, int unlocked) {
//   final lockedPercent = total == 0 ? 0.0 : locked / total;
//   final unlockedPercent = total == 0 ? 0.0 : unlocked / total;

//   return Padding(
//     padding: const EdgeInsets.all(20),
//     child: Container(
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(24),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 20,
//             offset: const Offset(0, 10),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           /// PIE CHART
//           SizedBox(
//             height: 110,
//             width: 110,
//             child: PieChart(
//               PieChartData(
//                 sectionsSpace: 2,
//                 centerSpaceRadius: 35,
//                 sections: [
//                   PieChartSectionData(
//                     value: locked.toDouble(),
//                     color: Colors.redAccent,
//                     radius: 18,
//                     title: '',
//                   ),
//                   PieChartSectionData(
//                     value: unlocked.toDouble(),
//                     color: Colors.green,
//                     radius: 18,
//                     title: '',
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           const SizedBox(width: 16),

//           /// STATS
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   "Vault Overview",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
//                 ),

//                 const SizedBox(height: 10),

//                 _miniRow("Total", total, Colors.blue),
//                 const SizedBox(height: 6),
//                 _miniRow("Locked", locked, Colors.red),
//                 const SizedBox(height: 6),
//                 _miniRow("Unlocked", unlocked, Colors.green),
//               ],
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }

// Widget _miniRow(String label, int value, Color color) {
//   return Row(
//     children: [
//       Container(
//         width: 10,
//         height: 10,
//         decoration: BoxDecoration(color: color, shape: BoxShape.circle),
//       ),
//       const SizedBox(width: 8),
//       Expanded(
//         child: Text(
//           label,
//           style: const TextStyle(fontSize: 13, color: Colors.grey),
//         ),
//       ),
//       Text(
//         value.toString(),
//         style: TextStyle(fontWeight: FontWeight.w700, color: color),
//       ),
//     ],
//   );
// }

// Widget _miniStat(String label, int value, Color color) {
//   return Column(
//     children: [
//       Text(
//         "$value",
//         style: TextStyle(
//           fontSize: 18,
//           fontWeight: FontWeight.bold,
//           color: color,
//         ),
//       ),
//       const SizedBox(height: 4),
//       Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
//     ],
//   );
// }

// Widget _quickFilters() {
//   return SizedBox(
//     height: 40,
//     child: ListView(
//       scrollDirection: Axis.horizontal,
//       padding: const EdgeInsets.symmetric(horizontal: 20),
//       children: const [
//         _Chip("All"),
//         _Chip("Locked"),
//         _Chip("Unlocked"),
//         _Chip("Biometric"),
//         _Chip("OTP"),
//         _Chip("Location"),
//       ],
//     ),
//   );
// }

// class _Chip extends StatelessWidget {
//   final String label;
//   const _Chip(this.label);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(right: 10),
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Text(label),
//     );
//   }
// }

// Widget _vaultGrid(List<VaultModel> vaults) {
//   return SliverPadding(
//     padding: const EdgeInsets.symmetric(horizontal: 20),
//     sliver: SliverGrid(
//       delegate: SliverChildBuilderDelegate((context, index) {
//         final v = vaults[index];
//         return _vaultTile(v, context);
//       }, childCount: vaults.length),
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         mainAxisSpacing: 12,
//         crossAxisSpacing: 12,
//         childAspectRatio: 0.85,
//       ),
//     ),
//   );
// }

// Widget _vaultTile(VaultModel vault, BuildContext context) {
//   final image = vault.files.isNotEmpty ? vault.files.first.fileUrl : null;

//   return GestureDetector(
//     onTap: () {
//       context.push('/vault-detail/${vault.id}');
//     },
//     child: Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Expanded(
//             child: ClipRRect(
//               borderRadius: const BorderRadius.vertical(
//                 top: Radius.circular(18),
//               ),
//               child: Stack(
//                 children: [
//                   if (image != null)
//                     Image.network(
//                       image,
//                       width: double.infinity,
//                       fit: BoxFit.cover,
//                     )
//                   else
//                     Container(color: Colors.grey.shade200),

//                   Positioned(
//                     top: 10,
//                     right: 10,
//                     child: Icon(
//                       vault.isLocked ? Icons.lock : Icons.lock_open,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           Padding(
//             padding: const EdgeInsets.all(10),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   vault.title,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(fontWeight: FontWeight.w600),
//                 ),

//                 const SizedBox(height: 4),

//                 Row(
//                   children: [
//                     Icon(
//                       _icon(vault.unlockMethod),
//                       size: 14,
//                       color: Colors.grey,
//                     ),
//                     const SizedBox(width: 5),
//                     Text(
//                       vault.unlockMethod ?? "None",
//                       style: const TextStyle(fontSize: 12, color: Colors.grey),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }

// IconData _icon(String? method) {
//   switch (method) {
//     case "biometric":
//       return Icons.fingerprint;
//     case "otp":
//       return Icons.password;
//     case "location":
//       return Icons.location_on;
//     default:
//       return Icons.security;
//   }
// }

// class _StatsCard extends StatelessWidget {
//   final String title;
//   final String value;
//   final IconData icon;

//   const _StatsCard({
//     required this.title,
//     required this.value,
//     required this.icon,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: AppColors.border),
//       ),
//       child: Column(
//         children: [
//           Icon(icon, size: 22, color: AppColors.primary),
//           const SizedBox(height: 8),
//           Text(
//             value,
//             style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
//           ),
//           const SizedBox(height: 2),
//           Text(
//             title,
//             style: const TextStyle(
//               fontSize: 12,
//               color: AppColors.textSecondary,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class VaultCard extends StatelessWidget {
//   final VaultModel vault;

//   const VaultCard({super.key, required this.vault});
//   IconData _unlockMethodIcon(String method) {
//     switch (method.toLowerCase()) {
//       case 'biometric':
//         return Icons.fingerprint;

//       case 'location':
//         return Icons.location_on;

//       case 'otp':
//         return Icons.password;

//       default:
//         return Icons.security;
//     }
//   }

//   Color _unlockMethodColor(String method) {
//     switch (method.toLowerCase()) {
//       case 'biometric':
//         return Colors.purple;

//       case 'location':
//         return Colors.blue;

//       case 'otp':
//         return Colors.orange;

//       default:
//         return Colors.grey;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final coverImage = vault.files.isNotEmpty
//         ? vault.files.first.fileUrl
//         : null;

//     return Container(
//       margin: const EdgeInsets.only(bottom: 18),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: AppColors.border),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(.05),
//             blurRadius: 15,
//             offset: const Offset(0, 5),
//           ),
//         ],
//       ),
//       child: InkWell(
//         borderRadius: BorderRadius.circular(20),
//         onTap: () {
//           context.push('/vault-detail/${vault.id}');
//           if (context.mounted) {
//             context.read<VaultCubit>().getMyVaults();
//           }
//         },
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// IMAGE
//             ClipRRect(
//               borderRadius: const BorderRadius.vertical(
//                 top: Radius.circular(20),
//               ),
//               child: SizedBox(
//                 height: 180,
//                 width: double.infinity,
//                 child: coverImage != null
//                     ? Image.network(coverImage, fit: BoxFit.cover)
//                     : Container(
//                         color: Colors.grey.shade100,
//                         child: const Center(
//                           child: Icon(
//                             Icons.image_outlined,
//                             size: 60,
//                             color: Colors.grey,
//                           ),
//                         ),
//                       ),
//               ),
//             ),

//             Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 children: [
//                   /// TITLE
//                   Row(
//                     children: [
//                       Expanded(
//                         child: Text(
//                           vault.title,
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                           style: const TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.w700,
//                             color: AppColors.textPrimary,
//                           ),
//                         ),
//                       ),

//                       PopupMenuButton<String>(
//                         onSelected: (value) async {
//                           switch (value) {
//                             case "view":
//                               context.push('/vault-detail/${vault.id}');
//                               break;

//                             case "unlock":
//                               context.push('/vault-detail/${vault.id}');
//                               break;

//                             case "edit":
//                               context.push('/edit-vault/${vault.id}');
//                               break;

//                             case "share":
//                               await _shareVault();
//                               break;

//                             case "details":
//                               _showVaultInfo(context);
//                               break;

//                             case "delete":
//                               _showDeleteConfirmation(context);
//                               break;
//                           }
//                         },
//                         itemBuilder: (_) => [
//                           const PopupMenuItem(
//                             value: "view",
//                             child: Row(
//                               children: [
//                                 Icon(Icons.visibility_outlined),
//                                 SizedBox(width: 10),
//                                 Text("View"),
//                               ],
//                             ),
//                           ),

//                           if (vault.isLocked)
//                             const PopupMenuItem(
//                               value: "unlock",
//                               child: Row(
//                                 children: [
//                                   Icon(Icons.lock_open),
//                                   SizedBox(width: 10),
//                                   Text("Unlock"),
//                                 ],
//                               ),
//                             ),

//                           const PopupMenuItem(
//                             value: "edit",
//                             child: Row(
//                               children: [
//                                 Icon(Icons.edit_outlined),
//                                 SizedBox(width: 10),
//                                 Text("Edit"),
//                               ],
//                             ),
//                           ),

//                           const PopupMenuItem(
//                             value: "share",
//                             child: Row(
//                               children: [
//                                 Icon(Icons.share_outlined),
//                                 SizedBox(width: 10),
//                                 Text("Share"),
//                               ],
//                             ),
//                           ),

//                           const PopupMenuItem(
//                             value: "details",
//                             child: Row(
//                               children: [
//                                 Icon(Icons.info_outline),
//                                 SizedBox(width: 10),
//                                 Text("Details"),
//                               ],
//                             ),
//                           ),

//                           const PopupMenuDivider(),

//                           const PopupMenuItem(
//                             value: "delete",
//                             child: Row(
//                               children: [
//                                 Icon(Icons.delete_outline, color: Colors.red),
//                                 SizedBox(width: 10),
//                                 Text(
//                                   "Delete",
//                                   style: TextStyle(color: Colors.red),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),

//                   const SizedBox(height: 10),

//                   /// DESCRIPTION
//                   Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       vault.description?.isNotEmpty == true
//                           ? vault.description!
//                           : "No description available",
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                       style: const TextStyle(
//                         color: AppColors.textSecondary,
//                         height: 1.4,
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 14),

//                   Wrap(
//                     spacing: 8,
//                     runSpacing: 8,
//                     children: [
//                       _statusChip(
//                         vault.isPublic ? Icons.public : Icons.lock_outline,
//                         vault.isPublic ? "Public" : "Private",
//                         vault.isPublic ? AppColors.success : AppColors.warning,
//                       ),

//                       _statusChip(
//                         vault.isLocked ? Icons.lock : Icons.lock_open,
//                         vault.isLocked ? "Locked" : "Unlocked",
//                         vault.isLocked ? AppColors.danger : AppColors.success,
//                       ),

//                       if (vault.unlockMethod != null)
//                         _statusChip(
//                           _unlockMethodIcon(vault.unlockMethod!),
//                           vault.unlockMethod!.toUpperCase(),
//                           _unlockMethodColor(vault.unlockMethod!),
//                         ),
//                     ],
//                   ),

//                   const SizedBox(height: 16),

//                   Divider(color: AppColors.border, height: 1),

//                   const SizedBox(height: 16),

//                   /// BOTTOM DETAILS
//                   Row(
//                     children: [
//                       Expanded(
//                         child: _infoTile(
//                           Icons.folder_outlined,
//                           "${vault.files.length}",
//                           "Files",
//                         ),
//                       ),

//                       Expanded(
//                         child: _infoTile(
//                           Icons.calendar_month,
//                           "${vault.unlockDate.day}/${vault.unlockDate.month}",
//                           "Unlock",
//                         ),
//                       ),

//                       Expanded(
//                         child: _infoTile(
//                           Icons.schedule,
//                           _remainingDays(vault.unlockDate),
//                           "Remaining",
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _vaultAnalyticsChart({
//     required int total,
//     required int locked,
//     required int unlocked,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: AppColors.border),
//       ),
//       child: Row(
//         children: [
//           SizedBox(
//             height: 120,
//             width: 120,
//             child: PieChart(
//               PieChartData(
//                 sectionsSpace: 2,
//                 centerSpaceRadius: 35,
//                 sections: [
//                   PieChartSectionData(
//                     value: locked.toDouble(),
//                     color: AppColors.danger,
//                     title: '',
//                     radius: 18,
//                   ),
//                   PieChartSectionData(
//                     value: unlocked.toDouble(),
//                     color: AppColors.success,
//                     title: '',
//                     radius: 18,
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           const SizedBox(width: 16),

//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "Vault Overview",
//                 style: TextStyle(fontWeight: FontWeight.w700),
//               ),
//               const SizedBox(height: 8),

//               _legend("Locked", AppColors.danger, locked),
//               const SizedBox(height: 6),
//               _legend("Unlocked", AppColors.success, unlocked),
//               const SizedBox(height: 6),
//               _legend("Total", Colors.black, total),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _legend(String title, Color color, int value) {
//     return Row(
//       children: [
//         Container(
//           width: 10,
//           height: 10,
//           decoration: BoxDecoration(color: color, shape: BoxShape.circle),
//         ),
//         const SizedBox(width: 6),
//         Text("$title: $value"),
//       ],
//     );
//   }

//   Future<void> _shareVault() async {
//     final String vaultLink = "https://vaultguard.app/vault/${vault.id}";

//     final String message =
//         '''
// 🔐 Vault Shared With You

// Title: ${vault.title}

// Description:
// ${vault.description ?? "No description"}

// Unlock Method:
// ${vault.unlockMethod ?? "None"}

// Open Vault:
// $vaultLink

// Shared securely via Vault Guard.
// ''';

//     await SharePlus.instance.share(
//       ShareParams(text: message, subject: 'Vault Guard - ${vault.title}'),
//     );
//   }

//   void _showVaultInfo(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: const Text("Vault Information"),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text("Title: ${vault.title}"),
//             const SizedBox(height: 8),
//             Text("Type: ${vault.vaultType}"),
//             const SizedBox(height: 8),
//             Text("Unlock Method: ${vault.unlockMethod ?? "None"}"),
//             const SizedBox(height: 8),
//             Text("Files: ${vault.files.length}"),
//             const SizedBox(height: 8),
//             Text("Status: ${vault.status}"),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text("Close"),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _statusChip(IconData icon, String text, Color color) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
//       decoration: BoxDecoration(
//         color: color.withOpacity(.10),
//         borderRadius: BorderRadius.circular(50),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: 14, color: color),
//           const SizedBox(width: 6),
//           Text(
//             text,
//             style: TextStyle(
//               color: color,
//               fontWeight: FontWeight.w600,
//               fontSize: 12,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _infoTile(IconData icon, String value, String label) {
//     return Column(
//       children: [
//         Icon(icon, size: 22, color: AppColors.primary),
//         const SizedBox(height: 6),
//         Text(
//           value,
//           style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
//         ),
//         const SizedBox(height: 2),
//         Text(
//           label,
//           style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
//         ),
//       ],
//     );
//   }

//   String _remainingDays(DateTime unlockDate) {
//     final diff = unlockDate.difference(DateTime.now());

//     if (diff.isNegative) {
//       return "Ready";
//     }

//     if (diff.inDays > 0) {
//       return "${diff.inDays}d";
//     }

//     if (diff.inHours > 0) {
//       return "${diff.inHours}h";
//     }

//     return "${diff.inMinutes}m";
//   }

//   void _showDeleteConfirmation(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: const Text("Delete Vault"),
//         content: const Text("Are you sure you want to delete this vault?"),
//         actions: [
//           TextButton(
//             onPressed: () {
//           context.pop();
//             },
//             child: const Text("Cancel"),
//           ),
//           TextButton(
//             onPressed: () {
//           context.pop();
//               context.read<VaultCubit>().deleteVault(vault.id);
//             },
//             child: const Text(
//               "Delete",
//               style: TextStyle(color: AppColors.danger),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

/*
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../app.dart';
import '../../../core/constants/app_colors.dart';
import '../bottom_nav_bar.dart';
import '../cubit/valut_cubit/vault_cubit.dart';
import '../cubit/valut_cubit/vault_model.dart';
import '../widgets/header.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with RouteAware {
  String selectedFilter = "All";

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<VaultCubit>().getMyVaults();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)! as PageRoute);
  }

  @override
  void didPopNext() {
    // 👇 triggers when coming back to Home
    context.read<VaultCubit>().getMyVaults();
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      bottomNavigationBar: const AppBottomNavBar(currentIndex: 0),

      floatingActionButton: FloatingActionButton(
        elevation: 0,
        backgroundColor: AppColors.primary,
        onPressed: () {
          context.push('/create-vault');
        },

        child: const Icon(Icons.add_rounded, color: AppColors.white),
      ),

      body: SafeArea(
        child: BlocBuilder<VaultCubit, VaultState>(
          builder: (context, state) {
            if (state is VaultLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is VaultFailure) {
              return Center(child: Text(state.error));
            }

            if (state is VaultsLoaded) {
              final vaults = state.vaults;

              final filteredVaults = _filterVaults(vaults);

              final totalVaults = vaults.length;

              final lockedVaults = vaults.where((e) => e.isLocked).length;

              final unlockedVaults = vaults.where((e) => !e.isLocked).length;

              return RefreshIndicator(
                color: AppColors.primary,

                onRefresh: () async {
                  context.read<VaultCubit>().getMyVaults();
                },

                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(),

                  slivers: [
                    /// HEADER
                    const SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        child: Header(),
                      ),
                    ),

                    /// OVERVIEW CARD
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),

                        child: _overviewCard(
                          totalVaults,
                          lockedVaults,
                          unlockedVaults,
                        ),
                      ),
                    ),

                    const SliverToBoxAdapter(child: SizedBox(height: 20)),

                    /// FILTERS
                    SliverToBoxAdapter(child: _filters()),

                    const SliverToBoxAdapter(child: SizedBox(height: 20)),

                    /// EMPTY
                    if (filteredVaults.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,

                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,

                            children: [
                              Icon(
                                Icons.folder_off_outlined,
                                size: 80,
                                color: AppColors.border,
                              ),

                              const SizedBox(height: 16),

                              const Text(
                                "No Vaults Found",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),

                              const SizedBox(height: 8),

                              const Text(
                                "Create a new vault to get started",
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                    /// GRID
                    if (filteredVaults.isNotEmpty)
                      SliverPadding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),

                        sliver: SliverGrid(
                          delegate: SliverChildBuilderDelegate((
                            context,
                            index,
                          ) {
                            return VaultCard(vault: filteredVaults[index]);
                          }, childCount: filteredVaults.length),

                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 14,
                                crossAxisSpacing: 14,
                                childAspectRatio: 0.72,
                              ),
                        ),
                      ),

                    const SliverToBoxAdapter(child: SizedBox(height: 100)),
                  ],
                ),
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }

  List<VaultModel> _filterVaults(List<VaultModel> vaults) {
    switch (selectedFilter) {
      case "Locked":
        return vaults.where((e) => e.isLocked).toList();

      case "Unlocked":
        return vaults.where((e) => !e.isLocked).toList();

      case "Biometric":
        return vaults.where((e) => e.unlockMethod == "biometric").toList();

      case "OTP":
        return vaults.where((e) => e.unlockMethod == "otp").toList();

      case "Location":
        return vaults.where((e) => e.unlockMethod == "location").toList();

      default:
        return vaults;
    }
  }

  Widget _overviewCard(int total, int locked, int unlocked) {
    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: AppColors.white,

        borderRadius: BorderRadius.circular(28),

        border: Border.all(color: AppColors.border),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),

      child: Row(
        children: [
          /// PIE CHART
          SizedBox(
            height: 120,
            width: 120,

            child: PieChart(
              PieChartData(
                centerSpaceRadius: 34,

                sectionsSpace: 3,

                sections: [
                  PieChartSectionData(
                    value: locked.toDouble(),
                    color: AppColors.danger,
                    radius: 18,
                    title: '',
                  ),

                  PieChartSectionData(
                    value: unlocked.toDouble(),
                    color: AppColors.success,
                    radius: 18,
                    title: '',
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(width: 20),

          /// STATS
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Text(
                  "Vault Overview",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),

                const SizedBox(height: 16),

                _statTile("Total Vaults", total.toString(), AppColors.primary),

                const SizedBox(height: 10),

                _statTile("Locked", locked.toString(), AppColors.danger),

                const SizedBox(height: 10),

                _statTile("Unlocked", unlocked.toString(), AppColors.success),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statTile(String title, String value, Color color) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,

          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
        ),

        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: color,
            fontSize: 15,
          ),
        ),
      ],
    );
  }

  Widget _filters() {
    final filters = [
      "All",
      "Locked",
      "Unlocked",
      "Biometric",
      "OTP",
      "Location",
    ];

    return SizedBox(
      height: 42,

      child: ListView.builder(
        scrollDirection: Axis.horizontal,

        padding: const EdgeInsets.symmetric(horizontal: 20),

        itemCount: filters.length,

        itemBuilder: (context, index) {
          final filter = filters[index];

          final isSelected = selectedFilter == filter;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedFilter = filter;
              });
            },

            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),

              margin: const EdgeInsets.only(right: 10),

              padding: const EdgeInsets.symmetric(horizontal: 18),

              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.white,

                borderRadius: BorderRadius.circular(50),

                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.border,
                ),
              ),

              child: Center(
                child: Text(
                  filter,

                  style: TextStyle(
                    fontSize: 13,

                    fontWeight: FontWeight.w600,

                    color: isSelected
                        ? AppColors.white
                        : AppColors.textSecondary,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class VaultCard extends StatelessWidget {
  final VaultModel vault;

  const VaultCard({super.key, required this.vault});

  @override
  Widget build(BuildContext context) {
    final image = vault.files.isNotEmpty ? vault.files.first.fileUrl : null;

    return GestureDetector(
      onTap: () {
        context.push('/vault-detail/${vault.id}');
      },

      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,

          borderRadius: BorderRadius.circular(24),

          border: Border.all(color: AppColors.border),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// IMAGE
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),

                child: Stack(
                  children: [
                    Positioned.fill(
                      child: image != null
                          ? Image.network(image, fit: BoxFit.cover)
                          : Container(
                              color: Colors.grey.shade100,

                              child: const Center(
                                child: Icon(
                                  Icons.image_outlined,
                                  size: 50,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                    ),

                    Positioned(
                      top: 12,
                      right: 12,

                      child: Container(
                        padding: const EdgeInsets.all(8),

                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.4),

                          shape: BoxShape.circle,
                        ),

                        child: Icon(
                          vault.isLocked ? Icons.lock : Icons.lock_open,

                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /// CONTENT
            Padding(
              padding: const EdgeInsets.all(14),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    vault.title,

                    maxLines: 1,

                    overflow: TextOverflow.ellipsis,

                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    vault.description ?? "No description",

                    maxLines: 2,

                    overflow: TextOverflow.ellipsis,

                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.4,
                      color: AppColors.textSecondary,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Row(
                  //   children: [
                  //     _tag(
                  //       vault.isLocked ? "Locked" : "Unlocked",

                  //       vault.isLocked ? AppColors.danger : AppColors.success,
                  //     ),

                  //     const SizedBox(width: 6),

                  //     if (vault.unlockMethod != null)
                  //       _tag(
                  //         vault.unlockMethod!.toUpperCase(),

                  //         AppColors.primary,
                  //       ),
                  //   ],
                  // ),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      _tag(
                        vault.isLocked ? "Locked" : "Unlocked",

                        vault.isLocked ? AppColors.danger : AppColors.success,
                      ),

                      if (vault.unlockMethod != null)
                        _tag(
                          vault.unlockMethod!.toUpperCase(),
                          AppColors.primary,
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Icon(
                        Icons.folder_outlined,
                        size: 16,
                        color: AppColors.textSecondary,
                      ),

                      const SizedBox(width: 5),

                      Text(
                        "${vault.files.length} Files",

                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),

                      const Spacer(),

                      Text(
                        _remaining(vault.unlockDate),

                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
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

  Widget _tag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),

      decoration: BoxDecoration(
        color: color.withOpacity(0.10),

        borderRadius: BorderRadius.circular(50),
      ),

      child: Text(
        text,

        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }

  String _remaining(DateTime date) {
    final diff = date.difference(DateTime.now());

    if (diff.isNegative) {
      return "Ready";
    }

    if (diff.inDays > 0) {
      return "${diff.inDays}d";
    }

    if (diff.inHours > 0) {
      return "${diff.inHours}h";
    }

    return "${diff.inMinutes}m";
  }
}


*/

import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart'
    show CachedNetworkImage;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

import '../../../app.dart';
import '../../../core/constants/app_colors.dart';
import '../../dashboard/bottom_nav_bar.dart';
import '../cubit/notication/profile_cubit.dart/profile_cubit.dart';
import '../cubit/notication/profile_cubit.dart/profile_state.dart';
import '../cubit/valut_cubit/vault_cubit.dart';
import '../cubit/valut_cubit/vault_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with RouteAware {
  String selectedFilter = "All";

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<VaultCubit>().getMyVaults();

      context.read<ProfileCubit>().getProfile();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)! as PageRoute);
  }

  @override
  void didPopNext() {
    // 👇 triggers when coming back to Home
    context.read<VaultCubit>().getMyVaults();
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  Widget homePageShimmer() {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),

      padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),

      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade200,
        highlightColor: Colors.grey.shade100,

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            /// ================= HEADER =================
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Container(
                        width: 180,
                        height: 30,

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Container(
                        width: 230,
                        height: 14,

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  width: 54,
                  height: 54,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            /// ================= OVERVIEW CARD =================
            Container(
              height: 190,

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
            ),

            const SizedBox(height: 26),

            /// ================= QUICK STATS =================
            Row(
              children: List.generate(3, (index) {
                return Expanded(
                  child: Container(
                    margin: EdgeInsets.only(right: index != 2 ? 12 : 0),

                    height: 120,

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 32),

            /// ================= SECTION TITLE =================
            Row(
              children: [
                Container(
                  width: 120,
                  height: 20,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),

                const Spacer(),

                Container(
                  width: 70,
                  height: 18,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            /// ================= RECENT VAULTS =================
            GridView.builder(
              shrinkWrap: true,

              physics: const NeverScrollableScrollPhysics(),

              itemCount: 4,

              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: .74,
              ),

              itemBuilder: (_, index) {
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                  ),
                );
              },
            ),

            const SizedBox(height: 28),

            /// ================= NOMINEES =================
            Container(
              width: 140,
              height: 20,

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            const SizedBox(height: 18),

            SizedBox(
              height: 74,

              child: ListView.builder(
                scrollDirection: Axis.horizontal,

                itemCount: 5,

                itemBuilder: (_, index) {
                  return Container(
                    margin: const EdgeInsets.only(right: 14),

                    child: Column(
                      children: [
                        Container(
                          width: 54,
                          height: 54,

                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Container(
                          width: 44,
                          height: 10,

                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F3),

      // bottomNavigationBar: const LiquidBottomNavBar(currentIndex: 0),
      // bottomNavigationBar: AppBottomNavBar(currentIndex: 0),
      // floatingActionButton: FloatingActionButton(
      //   elevation: 0,
      //   backgroundColor: AppColors.primary,
      //   shape: const CircleBorder(),
      //   onPressed: () {
      //     context.push('/create-vault');
      //   },
      //   child: const Icon(Icons.add, color: Colors.white),
      // ),
      body: SafeArea(
        child: BlocBuilder<VaultCubit, VaultState>(
          builder: (context, state) {
            if (state is VaultLoading) {
              // return const Center(child: CircularProgressIndicator());
              return homePageShimmer();
            }

            if (state is! VaultsLoaded) {
              return const SizedBox();
            }

            final vaults = state.vaults;

            final totalVaults = vaults.length;

            final lockedVaults = vaults.where((e) => e.isLocked).length;

            final unlockedVaults = vaults.where((e) => !e.isLocked).length;

            List<VaultModel> filteredVaults = vaults;

            switch (selectedFilter) {
              case "Locked":
                filteredVaults = vaults.where((e) => e.isLocked).toList();
                break;

              case "Unlocked":
                filteredVaults = vaults.where((e) => !e.isLocked).toList();
                break;

              case "OTP":
                filteredVaults = vaults
                    .where((e) => e.unlockMethod == "otp")
                    .toList();
                break;

              case "Biometric":
                filteredVaults = vaults
                    .where((e) => e.unlockMethod == "biometric")
                    .toList();
                break;

              case "Location":
                filteredVaults = vaults
                    .where((e) => e.unlockMethod == "location")
                    .toList();
                break;
            }

            return RefreshIndicator(
              // onRefresh: () async {
              //   context.read<VaultCubit>().getMyVaults();
              // },
              color: AppColors.primary,
              backgroundColor: AppColors.white,
              strokeWidth: 2.6,
              displacement: 80,

              onRefresh: () async {
                context.read<VaultCubit>().getMyVaults();
              },
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),

                padding: const EdgeInsets.fromLTRB(20, 16, 20, 120),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// ================= HEADER =================
                    Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,

                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                          ),

                          child: const Icon(
                            Icons.security_rounded,
                            size: 28,
                            color: AppColors.primary,
                          ),
                        ),

                        const Spacer(),

                        GestureDetector(
                          onTap: () {
                            context.go('/notification');
                          },
                          child: _iconButton(Icons.notifications_none_rounded),
                        ),

                        const SizedBox(width: 12),

                        // Container(
                        //   width: 48,
                        //   height: 48,

                        //   decoration: BoxDecoration(
                        //     borderRadius: BorderRadius.circular(18),

                        //     image: const DecorationImage(
                        //       image: NetworkImage("https://i.pravatar.cc/300"),
                        //       fit: BoxFit.cover,
                        //     ),s
                        //   ),
                        // ),
                        BlocBuilder<ProfileCubit, ProfileState>(
                          builder: (context, state) {
                            String? imageUrl;

                            if (state is ProfileLoaded) {
                              imageUrl = state
                                  .profile
                                  .profileImage; // 👈 change field name if different
                            }

                            return GestureDetector(
                              onTap: () {
                                context.go('/profile');
                              },
                              child: Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(18),
                                  child:
                                      (imageUrl != null && imageUrl.isNotEmpty)
                                      ? CachedNetworkImage(
                                          imageUrl: imageUrl,
                                          fit: BoxFit.cover,
                                          placeholder: (context, url) =>
                                              const Center(
                                                child:
                                                    CircularProgressIndicator(
                                                      strokeWidth: 2,
                                                    ),
                                              ),
                                          errorWidget: (context, url, error) =>
                                              const Icon(
                                                Icons.person,
                                                size: 30,
                                              ),
                                        )
                                      : const Icon(Icons.person, size: 30),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    /// ================= TITLE =================
                    const Text(
                      "Your\nVault Space",
                      style: TextStyle(
                        height: 1.05,
                        fontSize: 42,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),

                    const SizedBox(height: 28),

                    /// ================= FILTERS =================
                    SizedBox(
                      height: 46,

                      child: ListView(
                        scrollDirection: Axis.horizontal,

                        children: [
                          _filterIcon(),

                          const SizedBox(width: 10),

                          ...[
                            "All",
                            "Locked",
                            "Unlocked",
                            "Biometric",
                            "OTP",
                            "Location",
                          ].map(
                            (e) => Padding(
                              padding: const EdgeInsets.only(right: 10),

                              child: _filterChip(e),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 28),

                    /// ================= ANALYTICS CARD =================
                    Container(
                      padding: const EdgeInsets.all(22),

                      decoration: BoxDecoration(
                        color: const Color(0xFFE8EBF3),
                        borderRadius: BorderRadius.circular(34),
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// USERS
                          Row(
                            children: [
                              SizedBox(
                                width: 110,
                                height: 40,

                                child: Stack(
                                  children: [
                                    _profile(0),
                                    _profile(28),
                                    _profile(56),

                                    Positioned(
                                      left: 84,
                                      child: Container(
                                        width: 40,
                                        height: 40,

                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: Colors.white,
                                            width: 2,
                                          ),
                                        ),

                                        alignment: Alignment.center,

                                        child: const Text(
                                          "+${5}",
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const Spacer(),

                              Container(
                                width: 42,
                                height: 42,

                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),

                                child: const Icon(Icons.more_horiz),
                              ),
                            ],
                          ),

                          const SizedBox(height: 24),

                          const Text(
                            "Updated just now",
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 13,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Expanded(
                                child: Text(
                                  "Vault Security\nOverview",
                                  style: TextStyle(
                                    fontSize: 30,
                                    height: 1.1,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                              ),

                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    "$totalVaults",
                                    style: const TextStyle(
                                      fontSize: 42,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),

                                  const Text(
                                    "Vaults",
                                    style: TextStyle(
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          const SizedBox(height: 26),

                          /// ================= MINI STATS =================
                          Row(
                            children: [
                              Expanded(
                                child: _analyticsTile(
                                  title: "Locked",
                                  value: lockedVaults.toString(),
                                  icon: Icons.lock_outline_rounded,
                                  progress: totalVaults == 0
                                      ? 0
                                      : lockedVaults / totalVaults,
                                ),
                              ),

                              const SizedBox(width: 14),

                              Expanded(
                                child: _analyticsTile(
                                  title: "Unlocked",
                                  value: unlockedVaults.toString(),
                                  icon: Icons.lock_open_rounded,
                                  progress: totalVaults == 0
                                      ? 0
                                      : unlockedVaults / totalVaults,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    /// ================= SECTION =================
                    Row(
                      children: [
                        const Text(
                          "Recent Vaults",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        const Spacer(),

                        TextButton(
                          onPressed: () {
                            context.go('/vaults');
                          },
                          child: const Text("View All"),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    /// ================= VAULTS =================
                    ListView.builder(
                      itemCount: filteredVaults.length > 4
                          ? 4
                          : filteredVaults.length,

                      shrinkWrap: true,

                      physics: const NeverScrollableScrollPhysics(),

                      itemBuilder: (context, index) {
                        final vault = filteredVaults[index];

                        return _vaultCard(vault);
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _filterChip(String text) {
    final bool isSelected = selectedFilter == text;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilter = text;
        });
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),

        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),

        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),

        child: Text(
          text,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }

  Widget _filterIcon() {
    return Container(
      width: 46,
      height: 46,

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),

      child: Stack(
        children: [
          const Center(child: Icon(Icons.tune_rounded)),

          Positioned(
            right: 10,
            top: 8,

            child: Container(
              width: 10,
              height: 10,

              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _vaultCard(VaultModel vault) {
    final image = vault.files.isNotEmpty ? vault.files.first.fileUrl : null;

    return GestureDetector(
      onTap: () async {
        await context.push('/vault-detail/${vault.id}');
        if (mounted) {
          context.read<VaultCubit>().getMyVaults();
        }
      },

      child: Container(
        height: 140,

        margin: const EdgeInsets.only(bottom: 16),

        decoration: BoxDecoration(borderRadius: BorderRadius.circular(28)),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),

          child: Stack(
            children: [
              /// IMAGE
              Positioned.fill(
                child: image != null
                    ? Image.network(image, fit: BoxFit.cover)
                    : Container(color: Colors.grey.shade300),
              ),

              /// BLUR
              if (vault.isLocked)
                Positioned.fill(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),

                    child: Container(color: Colors.black.withOpacity(.18)),
                  ),
                ),

              /// GRADIENT
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withOpacity(.75),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),

              /// CONTENT
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.all(18),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,

                    children: [
                      Text(
                        vault.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,

                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        vault.description ?? "No description",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,

                        style: TextStyle(color: Colors.white.withOpacity(.85)),
                      ),

                      const SizedBox(height: 12),

                      Row(
                        children: [
                          _badge(vault.isLocked ? "Locked" : "Unlocked"),

                          const SizedBox(width: 8),

                          _badge(vault.unlockMethod?.toUpperCase() ?? "NONE"),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _badge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),

      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.16),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white24),
      ),

      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _analyticsTile({
    required String title,
    required String value,
    required IconData icon,
    required double progress,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,

            decoration: BoxDecoration(
              border: Border.all(color: AppColors.border),
              shape: BoxShape.circle,
            ),

            child: Icon(icon),
          ),

          const SizedBox(height: 18),

          Text(
            value,
            style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w700),
          ),

          const SizedBox(height: 4),

          Text(title, style: const TextStyle(color: AppColors.textSecondary)),

          const SizedBox(height: 14),

          ClipRRect(
            borderRadius: BorderRadius.circular(20),

            child: LinearProgressIndicator(
              minHeight: 6,
              value: progress,
              backgroundColor: Colors.grey.shade200,
              valueColor: const AlwaysStoppedAnimation(AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _iconButton(IconData icon) {
    return Container(
      width: 48,
      height: 48,

      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),

      child: Icon(icon),
    );
  }

  Widget _profile(double left) {
    return Positioned(
      left: left,
      child: Container(
        width: 40,
        height: 40,

        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2),

          image: DecorationImage(
            image: NetworkImage(
              "https://i.pravatar.cc/300?img=${left.toInt()}",
            ),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

// /// ================= LIQUID NAV BAR =================

// class LiquidBottomNavBar extends StatelessWidget {
//   final int currentIndex;

//   const LiquidBottomNavBar({super.key, required this.currentIndex});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.fromLTRB(18, 0, 18, 24),
//       padding: const EdgeInsets.symmetric(horizontal: 10),

//       height: 74,

//       decoration: BoxDecoration(
//         color: const Color(0xFFDDE8D4),
//         borderRadius: BorderRadius.circular(40),

//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(.06),
//             blurRadius: 20,
//             offset: const Offset(0, 10),
//           ),
//         ],
//       ),

//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,

//         children: [
//           _navItem(context, icon: Icons.home_rounded, index: 0, route: '/home'),

//           _navItem(
//             context,
//             icon: Icons.lock_outline_rounded,
//             index: 1,
//             route: '/vaults',
//           ),

//           const SizedBox(width: 50),

//           _navItem(
//             context,
//             icon: Icons.notifications_none_rounded,
//             index: 2,
//             route: '/notification',
//           ),

//           _navItem(
//             context,
//             icon: Icons.person_outline_rounded,
//             index: 3,
//             route: '/profile',
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _navItem(
//     BuildContext context, {
//     required IconData icon,
//     required int index,
//     required String route,
//   }) {
//     final bool selected = currentIndex == index;

//     return GestureDetector(
//       onTap: () {
//         context.go(route);
//       },

//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 250),

//         width: 52,
//         height: 52,

//         decoration: BoxDecoration(
//           color: selected ? Colors.white : Colors.transparent,
//           shape: BoxShape.circle,
//         ),

//         child: Icon(icon, color: AppColors.primary),
//       ),
//     );
//   }
// }
