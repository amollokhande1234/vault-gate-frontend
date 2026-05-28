// import 'dart:ui';
// import 'package:flutter/material.dart';

// import '../../../core/constants/app_colors.dart';
// import '../../dashboard/bottom_nav_bar.dart';

// class VaultsPage extends StatelessWidget {
//   const VaultsPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F6FA),
//       bottomNavigationBar: const AppBottomNavBar(currentIndex: 1),

//       // floatingActionButton: FloatingActionButton(
//       //   onPressed: () {},
//       //   backgroundColor: AppColors.primary,
//       //   child: const Icon(Icons.add, color: AppColors.background),
//       // ),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _header(),

//               const SizedBox(height: 20),

//               _searchBar(),

//               const SizedBox(height: 20),

//               _filterChips(),

//               const SizedBox(height: 20),

//               Expanded(
//                 child: ListView.builder(
//                   itemCount: 6,
//                   physics: const BouncingScrollPhysics(),
//                   itemBuilder: (_, index) {
//                     final isLocked = index % 2 == 0;

//                     return _vaultCard(
//                       title: "Vault ${index + 1}",
//                       subtitle: "12 files • Private",
//                       isLocked: isLocked,
//                       unlockMethod: index % 3 == 0
//                           ? "Biometric"
//                           : index % 3 == 1
//                           ? "OTP"
//                           : "Location",
//                       image:
//                           "https://images.unsplash.com/photo-1522071820081-009f0129c71c",
//                     );
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _header() {
//     return const Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           "Vaults",
//           style: TextStyle(
//             fontSize: 28,
//             fontWeight: FontWeight.w800,
//             color: Colors.black,
//           ),
//         ),
//         SizedBox(height: 4),
//         Text(
//           "Your encrypted memories & files",
//           style: TextStyle(color: Colors.grey),
//         ),
//       ],
//     );
//   }

//   Widget _searchBar() {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20),
//         ],
//       ),
//       child: const TextField(
//         decoration: InputDecoration(
//           icon: Icon(Icons.search),
//           hintText: "Search vaults...",
//           border: InputBorder.none,
//         ),
//       ),
//     );
//   }

//   Widget _filterChips() {
//     return SizedBox(
//       height: 40,
//       child: ListView(
//         scrollDirection: Axis.horizontal,
//         children: [
//           _chip("All", true),
//           _chip("Locked", false),
//           _chip("Unlocked", false),
//           _chip("Biometric", false),
//         ],
//       ),
//     );
//   }

//   Widget _chip(String label, bool selected) {
//     return Container(
//       margin: const EdgeInsets.only(right: 10),
//       padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
//       decoration: BoxDecoration(
//         color: selected ? Colors.black : Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       child: Text(
//         label,
//         style: TextStyle(
//           color: selected ? Colors.white : Colors.black,
//           fontWeight: FontWeight.w500,
//         ),
//       ),
//     );
//   }

//   Widget _vaultCard({
//     required String title,
//     required String subtitle,
//     required bool isLocked,
//     required String unlockMethod,
//     required String image,
//   }) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(20),
//         child: Stack(
//           children: [
//             /// Background Image
//             Image.network(
//               image,
//               height: 160,
//               width: double.infinity,
//               fit: BoxFit.cover,
//             ),

//             /// Blur if locked
//             if (isLocked)
//               Positioned.fill(
//                 child: BackdropFilter(
//                   filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
//                   child: Container(color: Colors.black.withOpacity(0.25)),
//                 ),
//               ),

//             /// Content
//             Positioned.fill(
//               child: Container(
//                 padding: const EdgeInsets.all(16),
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     begin: Alignment.bottomCenter,
//                     end: Alignment.topCenter,
//                     colors: [Colors.black.withOpacity(0.7), Colors.transparent],
//                   ),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.end,
//                   children: [
//                     Text(
//                       title,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 18,
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ),

//                     const SizedBox(height: 4),

//                     Text(
//                       subtitle,
//                       style: TextStyle(color: Colors.white.withOpacity(0.8)),
//                     ),

//                     const SizedBox(height: 10),

//                     Row(
//                       children: [
//                         _badge(isLocked ? "Locked" : "Unlocked", isLocked),

//                         const SizedBox(width: 8),

//                         _badge(unlockMethod, false),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _badge(String text, bool danger) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//       decoration: BoxDecoration(
//         color: danger
//             ? Colors.red.withOpacity(0.8)
//             : Colors.white.withOpacity(0.2),
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: Colors.white30),
//       ),
//       child: Text(
//         text,
//         style: const TextStyle(
//           color: Colors.white,
//           fontSize: 12,
//           fontWeight: FontWeight.w600,
//         ),
//       ),
//     );
//   }
// }

// vaults_page.dart

/* prev Version 

import 'dart:ui';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:vault_guard/features/dashboard/widgets/header.dart' show Header;

import '../../../core/constants/app_colors.dart';
import '../../dashboard/bottom_nav_bar.dart';
import '../../dashboard/cubit/valut_cubit/vault_cubit.dart';
import '../../dashboard/cubit/valut_cubit/vault_model.dart';

class VaultsPage extends StatefulWidget {
  const VaultsPage({super.key});

  @override
  State<VaultsPage> createState() => _VaultsPageState();
}

class _VaultsPageState extends State<VaultsPage> {
  String selectedFilter = "All";

  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<VaultCubit>().getMyVaults();
    });
  }

  /*

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      bottomNavigationBar: const AppBottomNavBar(currentIndex: 1),

      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () {
          context.push('/create-vault');
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),

      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            context.read<VaultCubit>().getMyVaults();
          },

          child: BlocBuilder<VaultCubit, VaultState>(
            builder: (context, state) {
              if (state is VaultLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is VaultFailure) {
                return Center(child: Text(state.error));
              }

              if (state is VaultsLoaded) {
                final allVaults = state.vaults;

                /// CURRENT USER VAULTS
                final myVaults = allVaults.where((vault) {
                  return vault.nominee == null;
                }).toList();

                /// NOMINEE VAULTS
                final nomineeVaults = allVaults.where((vault) {
                  return vault.nominee != null;
                }).toList();

                final filteredVaults = _applyFilters(myVaults);

                return CustomScrollView(
                  physics: const BouncingScrollPhysics(),

                  slivers: [
                    /// HEADER
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                        child: _header(),
                      ),
                    ),

                    /// SEARCH
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: _searchBar(),
                      ),
                    ),

                    /// FILTERS
                    SliverToBoxAdapter(child: _filters()),

                    const SliverToBoxAdapter(child: SizedBox(height: 20)),

                    /// MY VAULTS TITLE
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: _sectionTitle(
                          "My Vaults",
                          filteredVaults.length,
                        ),
                      ),
                    ),

                    const SliverToBoxAdapter(child: SizedBox(height: 14)),

                    /// MY VAULTS GRID
                    filteredVaults.isEmpty
                        ? SliverToBoxAdapter(child: _emptyState())
                        : _vaultGrid(filteredVaults),

                    /// NOMINEE SECTION
                    if (nomineeVaults.isNotEmpty) ...[
                      const SliverToBoxAdapter(child: SizedBox(height: 28)),

                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: _sectionTitle(
                            "Nominee Access",
                            nomineeVaults.length,
                          ),
                        ),
                      ),

                      const SliverToBoxAdapter(child: SizedBox(height: 14)),

                      _vaultGrid(nomineeVaults, nominee: true),
                    ],

                    const SliverToBoxAdapter(child: SizedBox(height: 100)),
                  ],
                );
              }

              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }

  List<VaultModel> _applyFilters(List<VaultModel> vaults) {
    List<VaultModel> filtered = vaults;

    /// SEARCH
    if (searchController.text.trim().isNotEmpty) {
      filtered = filtered.where((vault) {
        return vault.title.toLowerCase().contains(
          searchController.text.toLowerCase(),
        );
      }).toList();
    }

    /// FILTERS
    switch (selectedFilter) {
      case "Locked":
        filtered = filtered.where((e) => e.isLocked).toList();
        break;

      case "Unlocked":
        filtered = filtered.where((e) => !e.isLocked).toList();
        break;

      case "OTP":
        filtered = filtered.where((e) => e.unlockMethod == "otp").toList();
        break;

      case "Biometric":
        filtered = filtered
            .where((e) => e.unlockMethod == "biometric")
            .toList();
        break;

      case "Location":
        filtered = filtered.where((e) => e.unlockMethod == "location").toList();
        break;
    }

    return filtered;
  }

  Widget _header() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: const [
        Text(
          "Vaults",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),

        SizedBox(height: 6),

        Text(
          "Manage your encrypted memories & files",
          style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
        ),
      ],
    );
  }

  Widget _searchBar() {
    return Container(
      height: 56,

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),

      child: TextField(
        controller: searchController,

        onChanged: (_) {
          setState(() {});
        },

        decoration: const InputDecoration(
          border: InputBorder.none,

          prefixIcon: Icon(
            Icons.search_rounded,
            color: AppColors.textSecondary,
          ),

          hintText: "Search vaults...",
          hintStyle: TextStyle(color: AppColors.textSecondary),
        ),
      ),
    );
  }

  Widget _filters() {
    final filters = [
      "All",
      "Locked",
      "Unlocked",
      "OTP",
      "Biometric",
      "Location",
    ];

    return SizedBox(
      height: 42,

      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,

        itemBuilder: (_, index) {
          final filter = filters[index];

          final selected = selectedFilter == filter;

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
                color: selected ? AppColors.primary : Colors.white,

                borderRadius: BorderRadius.circular(100),

                border: Border.all(
                  color: selected ? AppColors.primary : AppColors.border,
                ),
              ),

              alignment: Alignment.center,

              child: Text(
                filter,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: selected ? Colors.white : AppColors.textSecondary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _sectionTitle(String title, int count) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
        ),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),

          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(.08),
            borderRadius: BorderRadius.circular(100),
          ),

          child: Text(
            count.toString(),
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  Widget _emptyState() {
    return Padding(
      padding: const EdgeInsets.only(top: 80),

      child: Column(
        children: [
          Icon(
            Icons.lock_outline_rounded,
            size: 80,
            color: AppColors.textSecondary.withOpacity(.3),
          ),

          const SizedBox(height: 20),

          const Text(
            "No Vaults Found",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),

          const SizedBox(height: 8),

          const Text(
            "Create your first secure vault",
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _vaultGrid(List<VaultModel> vaults, {bool nominee = false}) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20),

      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate((context, index) {
          final vault = vaults[index];

          return _vaultCard(vault, nominee: nominee);
        }, childCount: vaults.length),

        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: .74,
        ),
      ),
    );
  }

  Widget _vaultCard(VaultModel vault, {bool nominee = false}) {
    final image = vault.files.isNotEmpty ? vault.files.first.fileUrl : null;

    return GestureDetector(
      onTap: () {
        context.push('/vault-detail/${vault.id}');
      },

      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.04),
              blurRadius: 18,
              offset: const Offset(0, 10),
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
                  top: Radius.circular(22),
                ),

                child: Stack(
                  fit: StackFit.expand,

                  children: [
                    image != null
                        ? Image.network(image, fit: BoxFit.cover)
                        : Container(
                            color: Colors.grey.shade200,
                            child: const Icon(
                              Icons.image_outlined,
                              size: 50,
                              color: Colors.grey,
                            ),
                          ),

                    /// BLUR LOCKED
                    if (vault.isLocked)
                      BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
                        child: Container(color: Colors.black.withOpacity(.15)),
                      ),

                    /// TOP BADGES
                    Positioned(
                      top: 10,
                      left: 10,

                      child: _badge(
                        vault.isLocked ? "Locked" : "Unlocked",

                        vault.isLocked ? AppColors.danger : AppColors.success,
                      ),
                    ),

                    Positioned(
                      top: 10,
                      right: 10,

                      child: _unlockBadge(vault.unlockMethod),
                    ),

                    if (nominee)
                      Positioned(
                        bottom: 10,
                        left: 10,

                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),

                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(.95),
                            borderRadius: BorderRadius.circular(100),
                          ),

                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.people_alt_outlined, size: 14),

                              SizedBox(width: 5),

                              Text(
                                "Nominee Access",
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            /// DETAILS
            Padding(
              padding: const EdgeInsets.all(12),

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
                    vault.description?.isNotEmpty == true
                        ? vault.description!
                        : "No description",

                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,

                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                      height: 1.4,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: _infoChip(
                          Icons.folder_outlined,
                          "${vault.files.length} Files",
                        ),
                      ),

                      const SizedBox(width: 6),

                      Expanded(
                        child: _infoChip(
                          Icons.schedule_outlined,
                          _remaining(vault.unlockDate),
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

  Widget _badge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),

      decoration: BoxDecoration(
        color: color.withOpacity(.9),
        borderRadius: BorderRadius.circular(100),
      ),

      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _unlockBadge(String? method) {
    IconData icon = Icons.security;
    Color color = Colors.grey;

    switch (method) {
      case "otp":
        icon = Icons.password_rounded;
        color = Colors.orange;
        break;

      case "biometric":
        icon = Icons.fingerprint_rounded;
        color = Colors.purple;
        break;

      case "location":
        icon = Icons.location_on_rounded;
        color = Colors.blue;
        break;
    }

    return Container(
      padding: const EdgeInsets.all(8),

      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.95),
        shape: BoxShape.circle,
      ),

      child: Icon(icon, size: 18, color: color),
    );
  }

  Widget _infoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),

      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
      ),

      child: Row(
        children: [
          Icon(icon, size: 14, color: AppColors.textSecondary),

          const SizedBox(width: 6),

          Expanded(
            child: Text(
              text,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  String _remaining(DateTime unlockDate) {
    final diff = unlockDate.difference(DateTime.now());

    if (diff.isNegative) {
      return "Ready";
    }

    if (diff.inDays > 0) {
      return "${diff.inDays}d left";
    }

    if (diff.inHours > 0) {
      return "${diff.inHours}h left";
    }

    return "${diff.inMinutes}m";
  }
}


*/

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      // bottomNavigationBar: const AppBottomNavBar(currentIndex: 0),
      // floatingActionButton: FloatingActionButton(
      //   backgroundColor: AppColors.primary,
      //   onPressed: () {
      //     context.push('/create-vault');
      //   },
      //   child: const Icon(Icons.add, color: Colors.white),
      // ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            context.read<VaultCubit>().getMyVaults();
          },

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

                final totalVaults = vaults.length;

                final lockedVaults = vaults.where((e) => e.isLocked).length;

                final unlockedVaults = vaults.where((e) => !e.isLocked).length;

                final biometricVaults = vaults
                    .where((e) => e.unlockMethod == "biometric")
                    .length;

                final otpVaults = vaults
                    .where((e) => e.unlockMethod == "otp")
                    .length;

                final locationVaults = vaults
                    .where((e) => e.unlockMethod == "location")
                    .length;

                final recentVaults = vaults.take(4).toList();

                return CustomScrollView(
                  physics: const BouncingScrollPhysics(),

                  slivers: [
                    /// HEADER
                    // SliverToBoxAdapter(
                    //   child: Padding(
                    //     padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                    //     child: const Header(),
                    //   ),
                    // ),

                    /// GREETING
                    const SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(20, 22, 20, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Vault Dashboard",
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textPrimary,
                              ),
                            ),

                            SizedBox(height: 6),

                            Text(
                              "Securely manage your memories & files",
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    /// ANALYTICS CARD
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: _analyticsCard(
                          total: totalVaults,
                          locked: lockedVaults,
                          unlocked: unlockedVaults,
                        ),
                      ),
                    ),

                    /// QUICK STATS
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            Expanded(
                              child: _smallStatCard(
                                title: "Biometric",
                                value: biometricVaults.toString(),
                                icon: Icons.fingerprint,
                                color: Colors.purple,
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: _smallStatCard(
                                title: "OTP",
                                value: otpVaults.toString(),
                                icon: Icons.password,
                                color: Colors.orange,
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: _smallStatCard(
                                title: "Location",
                                value: locationVaults.toString(),
                                icon: Icons.location_on,
                                color: Colors.blue,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    /// FILTERS
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 24),
                        child: SizedBox(
                          height: 42,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            children: [
                              _filterChip("All"),
                              _filterChip("Locked"),
                              _filterChip("Unlocked"),
                              _filterChip("Biometric"),
                              _filterChip("OTP"),
                              _filterChip("Location"),
                            ],
                          ),
                        ),
                      ),
                    ),

                    /// RECENT HEADER
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 28, 20, 14),
                        child: Row(
                          children: [
                            const Expanded(
                              child: Text(
                                "Recent Vaults",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),

                            GestureDetector(
                              onTap: () {
                                context.go('/vaults');
                              },

                              child: const Text(
                                "View All",
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    /// VAULTS
                    recentVaults.isEmpty
                        ? const SliverToBoxAdapter(
                            child: Padding(
                              padding: EdgeInsets.only(top: 80),

                              child: Column(
                                children: [
                                  Icon(
                                    Icons.lock_outline_rounded,
                                    size: 70,
                                    color: AppColors.textSecondary,
                                  ),

                                  SizedBox(height: 14),

                                  Text(
                                    "No Vaults Yet",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),

                                  SizedBox(height: 8),

                                  Text(
                                    "Create your first secure vault",
                                    style: TextStyle(
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : SliverPadding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),

                            sliver: SliverGrid(
                              delegate: SliverChildBuilderDelegate((
                                context,
                                index,
                              ) {
                                return _vaultCard(recentVaults[index], context);
                              }, childCount: recentVaults.length),

                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 14,
                                    mainAxisSpacing: 14,
                                    childAspectRatio: 0.72,
                                  ),
                            ),
                          ),

                    const SliverToBoxAdapter(child: SizedBox(height: 120)),
                  ],
                );
              }

              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }

  Widget _filterChip(String label) {
    final isSelected = selectedFilter == label;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilter = label;
        });
      },

      child: Container(
        margin: const EdgeInsets.only(right: 10),

        padding: const EdgeInsets.symmetric(horizontal: 16),

        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.white,

          borderRadius: BorderRadius.circular(14),

          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
          ),
        ),

        alignment: Alignment.center,

        child: Text(
          label,

          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.textSecondary,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

Widget _analyticsCard({
  required int total,
  required int locked,
  required int unlocked,
}) {
  final lockedPercent = total == 0 ? 0 : ((locked / total) * 100).toInt();

  final unlockedPercent = total == 0 ? 0 : ((unlocked / total) * 100).toInt();

  return Container(
    padding: const EdgeInsets.all(20),

    decoration: BoxDecoration(
      color: AppColors.white,

      borderRadius: BorderRadius.circular(24),

      border: Border.all(color: AppColors.border),

      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(.03),
          blurRadius: 20,
          offset: const Offset(0, 10),
        ),
      ],
    ),

    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        /// HEADER
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),

              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(.08),
                borderRadius: BorderRadius.circular(14),
              ),

              child: const Icon(
                Icons.analytics_outlined,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(width: 12),

            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    "Vault Analytics",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),

                  SizedBox(height: 4),

                  Text(
                    "Security overview of your vaults",
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 24),

        /// TOTAL
        Row(
          children: [
            Expanded(
              child: _analyticsMiniCard(
                title: "Total",
                value: total.toString(),
                icon: Icons.folder_copy_outlined,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: _analyticsMiniCard(
                title: "Locked",
                value: locked.toString(),
                icon: Icons.lock_outline,
                color: AppColors.danger,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: _analyticsMiniCard(
                title: "Unlocked",
                value: unlocked.toString(),
                icon: Icons.lock_open_outlined,
                color: AppColors.success,
              ),
            ),
          ],
        ),

        const SizedBox(height: 24),

        /// LOCKED BAR
        _progressTile(
          title: "Locked Vaults",
          value: locked,
          percentage: lockedPercent,
          color: AppColors.danger,
        ),

        const SizedBox(height: 18),

        /// UNLOCKED BAR
        _progressTile(
          title: "Unlocked Vaults",
          value: unlocked,
          percentage: unlockedPercent,
          color: AppColors.success,
        ),
      ],
    ),
  );
}

Widget _progressTile({
  required String title,
  required int value,
  required int percentage,
  required Color color,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,

    children: [
      Row(
        children: [
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,

              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),

          const SizedBox(width: 10),

          Text(
            "$value ($percentage%)",

            style: TextStyle(
              color: color,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),

      const SizedBox(height: 10),

      ClipRRect(
        borderRadius: BorderRadius.circular(30),

        child: LinearProgressIndicator(
          value: percentage / 100,
          minHeight: 10,

          backgroundColor: color.withOpacity(.12),

          valueColor: AlwaysStoppedAnimation<Color>(color),
        ),
      ),
    ],
  );
}

Widget _analyticsMiniCard({
  required String title,
  required String value,
  required IconData icon,
  required Color color,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 14),

    decoration: BoxDecoration(
      color: color.withOpacity(.06),
      borderRadius: BorderRadius.circular(18),
    ),

    child: Column(
      children: [
        Icon(icon, color: color, size: 22),

        const SizedBox(height: 10),

        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),

        const SizedBox(height: 4),

        Text(
          title,
          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
      ],
    ),
  );
}

Widget _legend(String title, String value, Color color) {
  return Row(
    children: [
      Container(
        width: 10,
        height: 10,

        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),

      const SizedBox(width: 8),

      Expanded(
        child: Text(
          title,

          overflow: TextOverflow.ellipsis,

          style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
        ),
      ),

      Text(
        value,

        style: TextStyle(color: color, fontWeight: FontWeight.w700),
      ),
    ],
  );
}

Widget _smallStatCard({
  required String title,
  required String value,
  required IconData icon,
  required Color color,
}) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 16),

    decoration: BoxDecoration(
      color: AppColors.white,

      borderRadius: BorderRadius.circular(20),

      border: Border.all(color: AppColors.border),
    ),

    child: Column(
      children: [
        Container(
          width: 42,
          height: 42,

          decoration: BoxDecoration(
            color: color.withOpacity(.10),
            borderRadius: BorderRadius.circular(14),
          ),

          child: Icon(icon, color: color),
        ),

        const SizedBox(height: 12),

        Text(
          value,

          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),

        const SizedBox(height: 4),

        Text(
          title,

          overflow: TextOverflow.ellipsis,

          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
      ],
    ),
  );
}

Widget _vaultCard(VaultModel vault, BuildContext context) {
  final image = vault.files.isNotEmpty ? vault.files.first.fileUrl : null;

  return GestureDetector(
    onTap: () {
      context.push('/vault-detail/${vault.id}');
    },

    child: Container(
      decoration: BoxDecoration(
        color: AppColors.white,

        borderRadius: BorderRadius.circular(22),

        border: Border.all(color: AppColors.border),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(22),
              ),

              child: Stack(
                fit: StackFit.expand,

                children: [
                  image != null
                      ? Image.network(image, fit: BoxFit.cover)
                      : Container(
                          color: Colors.grey.shade200,
                          child: const Icon(
                            Icons.image_outlined,
                            size: 50,
                            color: Colors.grey,
                          ),
                        ),

                  Positioned(
                    top: 10,
                    right: 10,

                    child: Container(
                      padding: const EdgeInsets.all(8),

                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(.4),
                        shape: BoxShape.circle,
                      ),

                      child: Icon(
                        vault.isLocked ? Icons.lock : Icons.lock_open,

                        size: 16,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  vault.title,

                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,

                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: AppColors.textPrimary,
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),

                        decoration: BoxDecoration(
                          color: _unlockColor(
                            vault.unlockMethod,
                          ).withOpacity(.10),

                          borderRadius: BorderRadius.circular(20),
                        ),

                        child: Row(
                          mainAxisSize: MainAxisSize.min,

                          children: [
                            Icon(
                              _unlockIcon(vault.unlockMethod),
                              size: 14,
                              color: _unlockColor(vault.unlockMethod),
                            ),

                            const SizedBox(width: 5),

                            Expanded(
                              child: Text(
                                vault.unlockMethod?.toUpperCase() ?? "NONE",

                                overflow: TextOverflow.ellipsis,

                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: _unlockColor(vault.unlockMethod),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    const Icon(
                      Icons.folder_outlined,
                      size: 14,
                      color: AppColors.textSecondary,
                    ),

                    const SizedBox(width: 5),

                    Expanded(
                      child: Text(
                        "${vault.files.length} Files",

                        overflow: TextOverflow.ellipsis,

                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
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
    ),
  );
}

IconData _unlockIcon(String? method) {
  switch (method) {
    case "biometric":
      return Icons.fingerprint;

    case "otp":
      return Icons.password;

    case "location":
      return Icons.location_on;

    default:
      return Icons.security;
  }
}

Color _unlockColor(String? method) {
  switch (method) {
    case "biometric":
      return Colors.purple;

    case "otp":
      return Colors.orange;

    case "location":
      return Colors.blue;

    default:
      return Colors.grey;
  }
}


*/

import 'dart:ui';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';
import 'package:vault_guard/core/widgets/app_snakbar.dart';

import '../../../app.dart';
import '../../../core/constants/app_colors.dart';
import '../../dashboard/cubit/notication/profile_cubit.dart/profile_cubit.dart';
import '../../dashboard/cubit/notication/profile_cubit.dart/profile_state.dart';
import '../../dashboard/cubit/valut_cubit/vault_cubit.dart';
import '../../dashboard/cubit/valut_cubit/vault_model.dart';

class VaultsPage extends StatefulWidget {
  const VaultsPage({super.key});

  @override
  State<VaultsPage> createState() => _VaultsPageState();
}

class _VaultsPageState extends State<VaultsPage> {
  String selectedFilter = "All";

  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<VaultCubit>().getMyVaults();
    });
  }

  // @override
  // void didChangeDependencies() {
  //   super.didChangeDependencies();
  //   routeObserver.subscribe(this, ModalRoute.of(context)! as PageRoute);
  // }

  // @override
  // void didPopNext() {
  //   // 👇 triggers when coming back to Home
  //   context.read<VaultCubit>().getMyVaults();
  // }

  // @override
  // void dispose() {
  //   routeObserver.unsubscribe(this);
  //   super.dispose();
  // }

  List<VaultModel> _applyFilters(List<VaultModel> vaults) {
    List<VaultModel> filtered = vaults;

    /// SEARCH
    if (searchController.text.trim().isNotEmpty) {
      filtered = filtered.where((vault) {
        return vault.title.toLowerCase().contains(
          searchController.text.toLowerCase(),
        );
      }).toList();
    }

    switch (selectedFilter) {
      case "Locked":
        filtered = filtered.where((e) => e.isLocked).toList();
        break;

      case "Unlocked":
        filtered = filtered.where((e) => !e.isLocked).toList();
        break;

      case "Biometric":
        filtered = filtered
            .where((e) => e.unlockMethod == "biometric")
            .toList();
        break;

      case "OTP":
        filtered = filtered.where((e) => e.unlockMethod == "otp").toList();
        break;

      case "Location":
        filtered = filtered.where((e) => e.unlockMethod == "location").toList();
        break;
    }

    return filtered;
  }

  Widget _vaultsShimmer() {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),

      padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),

      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade200,
        highlightColor: Colors.grey.shade100,

        child: Column(
          children: [
            /// HEADER
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Container(
                        height: 30,
                        width: 170,

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Container(
                        height: 14,
                        width: 220,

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

            const SizedBox(height: 24),

            /// SEARCH
            Container(
              height: 58,

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
              ),
            ),

            const SizedBox(height: 24),

            /// STATS
            Row(
              children: List.generate(3, (index) {
                return Expanded(
                  child: Container(
                    margin: EdgeInsets.only(right: index != 2 ? 12 : 0),

                    height: 130,

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 28),

            /// GRID
            GridView.builder(
              itemCount: 4,

              shrinkWrap: true,

              physics: const NeverScrollableScrollPhysics(),

              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: .72,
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
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8F4),

      body: SafeArea(
        child: RefreshIndicator(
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

          child: BlocBuilder<VaultCubit, VaultState>(
            builder: (context, state) {
              if (state is VaultLoading) {
                // return const Center(child: CircularProgressIndicator());
                return _vaultsShimmer();
              }

              if (state is VaultDeleted) {
                context.showSnackbar(
                  message: state.message,
                  backgroundColor: AppColors.success,
                );
              }

              if (state is VaultFailure) {
                return Center(child: Text(state.error));
              }

              if (state is VaultsLoaded) {
                final allVaults = state.vaults;

                final myVaults = allVaults.where((vault) {
                  return vault.nominee?.nomineeUserId == null ||
                      vault.nominee?.nomineeUserId.isEmpty == true;
                }).toList();
                final nomineeVaults = allVaults.where((vault) {
                  return vault.nominee != null;
                }).toList();

                final filteredVaults = _applyFilters(myVaults);

                final lockedVaults = myVaults.where((e) => e.isLocked).length;

                final unlockedVaults = myVaults
                    .where((e) => !e.isLocked)
                    .length;

                return CustomScrollView(
                  physics: const BouncingScrollPhysics(),

                  slivers: [
                    /// HEADER
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),

                        child: Column(
                          children: [
                            /// ================= HEADER =================
                            Row(
                              children: [
                                /// TEXT
                                const Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,

                                    children: [
                                      Text(
                                        "My Vaults",
                                        style: TextStyle(
                                          fontSize: 30,
                                          fontWeight: FontWeight.w800,
                                          color: AppColors.textPrimary,
                                          letterSpacing: -.8,
                                        ),
                                      ),

                                      SizedBox(height: 6),

                                      Text(
                                        "Secure your private memories",
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: AppColors.textSecondary,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                /// PROFILE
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
                                          borderRadius: BorderRadius.circular(
                                            18,
                                          ),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            18,
                                          ),
                                          child:
                                              (imageUrl != null &&
                                                  imageUrl.isNotEmpty)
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
                                                  errorWidget:
                                                      (context, url, error) =>
                                                          const Icon(
                                                            Icons.person,
                                                            size: 30,
                                                          ),
                                                )
                                              : const Icon(
                                                  Icons.person,
                                                  size: 30,
                                                ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),

                            const SizedBox(height: 24),

                            /// ================= SEARCH =================
                            Container(
                              height: 58,

                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                              ),

                              decoration: BoxDecoration(
                                color: AppColors.white,

                                borderRadius: BorderRadius.circular(22),

                                border: Border.all(color: AppColors.border),

                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(.03),
                                    blurRadius: 20,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),

                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.search_rounded,
                                    color: AppColors.textSecondary,
                                    size: 24,
                                  ),

                                  const SizedBox(width: 12),

                                  Expanded(
                                    child: TextField(
                                      controller: searchController,

                                      onChanged: (_) {
                                        setState(() {});
                                      },

                                      decoration: const InputDecoration(
                                        border: InputBorder.none,
                                        hintText: "Search vaults...",
                                        hintStyle: TextStyle(
                                          color: AppColors.textSecondary,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ),
                                  ),

                                  Container(
                                    width: 38,
                                    height: 38,

                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withOpacity(.08),
                                      borderRadius: BorderRadius.circular(12),
                                    ),

                                    child: const Icon(
                                      Icons.tune_rounded,
                                      size: 20,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 24),

                            /// ================= STATS =================
                            Row(
                              children: [
                                Expanded(
                                  child: _modernStatCard(
                                    title: "Total",
                                    value: myVaults.length.toString(),
                                    icon: Icons.folder_copy_outlined,
                                    color: AppColors.primary,
                                  ),
                                ),

                                const SizedBox(width: 12),

                                Expanded(
                                  child: _modernStatCard(
                                    title: "Locked",
                                    value: lockedVaults.toString(),
                                    icon: Icons.lock_outline_rounded,
                                    color: AppColors.danger,
                                  ),
                                ),

                                const SizedBox(width: 12),

                                Expanded(
                                  child: _modernStatCard(
                                    title: "Opened",
                                    value: unlockedVaults.toString(),
                                    icon: Icons.lock_open_rounded,
                                    color: AppColors.success,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    // /// OVERVIEW
                    // SliverToBoxAdapter(
                    //   child: Padding(
                    //     padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),

                    //     child: Row(
                    //       children: [
                    //         Expanded(
                    //           child: _overviewCard(
                    //             title: "Total",
                    //             value: myVaults.length.toString(),
                    //             icon: Icons.folder_copy_outlined,
                    //           ),
                    //         ),

                    //         const SizedBox(width: 12),

                    //         Expanded(
                    //           child: _overviewCard(
                    //             title: "Locked",
                    //             value: lockedVaults.toString(),
                    //             icon: Icons.lock_outline_rounded,
                    //           ),
                    //         ),

                    //         const SizedBox(width: 12),

                    //         Expanded(
                    //           child: _overviewCard(
                    //             title: "Open",
                    //             value: unlockedVaults.toString(),
                    //             icon: Icons.lock_open_rounded,
                    //           ),
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // ),

                    /// FILTERS
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 24),

                        child: SizedBox(
                          height: 42,

                          child: ListView(
                            scrollDirection: Axis.horizontal,

                            padding: const EdgeInsets.symmetric(horizontal: 20),

                            children: [
                              _filterChip("All"),
                              _filterChip("Locked"),
                              _filterChip("Unlocked"),
                              _filterChip("Biometric"),
                              _filterChip("OTP"),
                              _filterChip("Location"),
                              _filterChip("Nominee"),
                            ],
                          ),
                        ),
                      ),
                    ),

                    /// MY VAULTS
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 28, 20, 16),

                        child: Row(
                          children: [
                            const Expanded(
                              child: Text(
                                "My Vaults",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),

                            Text(
                              "${filteredVaults.length}",
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    myVaults.isEmpty
                        ? const SliverToBoxAdapter(
                            child: Padding(
                              padding: EdgeInsets.only(top: 80),

                              child: Column(
                                children: [
                                  Icon(
                                    Icons.lock_outline_rounded,
                                    size: 70,
                                    color: Colors.grey,
                                  ),

                                  SizedBox(height: 14),

                                  Text(
                                    "No Vaults Found",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),

                                  SizedBox(height: 8),

                                  Text(
                                    "Create your first secure vault",
                                    style: TextStyle(
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : SliverPadding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),

                            sliver: SliverList(
                              delegate: SliverChildBuilderDelegate((
                                context,
                                index,
                              ) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 18),

                                  child: GestureDetector(
                                    onLongPress: () => showDeleteVaultDialog(
                                      filteredVaults[index].id,
                                    ),
                                    child: _vaultCard(filteredVaults[index]),
                                  ),
                                );
                              }, childCount: filteredVaults.length),
                            ),
                          ),

                    /// NOMINEE
                    if (nomineeVaults.isNotEmpty) ...[
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(20, 30, 20, 16),

                          child: const Text(
                            "Shared With You",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),

                      SliverPadding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),

                        sliver: SliverList(
                          delegate: SliverChildBuilderDelegate((
                            context,
                            index,
                          ) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 18),

                              child: _vaultCard(
                                nomineeVaults[index],
                                nominee: true,
                              ),
                            );
                          }, childCount: nomineeVaults.length),
                        ),
                      ),
                    ],

                    const SliverToBoxAdapter(child: SizedBox(height: 120)),
                  ],
                );
              }

              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }

  void showDeleteVaultDialog(String vaultId) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.08),
                  blurRadius: 30,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// ICON
                Container(
                  width: 74,
                  height: 74,
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(.08),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.warning_amber_rounded,
                    color: Colors.red,
                    size: 34,
                  ),
                ),

                const SizedBox(height: 22),

                /// TITLE
                const Text(
                  "Delete Vault?",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 12),

                /// DESCRIPTION
                const Text(
                  "This vault will be permanently deleted.\n"
                  "You will lose access to all images, files, and data inside it.\n\n"
                  "This action cannot be undone.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.6,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 28),

                /// BUTTONS
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          side: const BorderSide(color: Colors.grey),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          "Cancel",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        onPressed: () async {
                          // 🔥 CALL DELETE API HERE
                          // await c.deleteVault(vaultId);
                          await context.read<VaultCubit>().deleteVault(vaultId);

                          context.pop();
                          if (mounted) {
                            await context.read<VaultCubit>().getMyVaults();
                          }
                        },
                        child: const Text(
                          "Delete",
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _filterChip(String label) {
    final isSelected = selectedFilter == label;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilter = label;
        });
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),

        margin: const EdgeInsets.only(right: 10),

        padding: const EdgeInsets.symmetric(horizontal: 18),

        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,

          borderRadius: BorderRadius.circular(14),
        ),

        alignment: Alignment.center,

        child: Text(
          label,

          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _overviewCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.03),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),

      child: Column(
        children: [
          Icon(icon, color: AppColors.primary),

          const SizedBox(height: 10),

          Text(
            value,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
          ),

          const SizedBox(height: 4),

          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _vaultCard(VaultModel vault, {bool nominee = false}) {
    final image = vault.files.isNotEmpty ? vault.files.first.fileUrl : null;

    return GestureDetector(
      onTap: () async {
        await context.push('/vault-detail/${vault.id}');
        if (mounted) {
          context.read<VaultCubit>().getMyVaults();
        }
      },

      child: Container(
        height: 250,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.05),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),

        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),

          child: Stack(
            fit: StackFit.expand,

            children: [
              /// IMAGE
              image != null
                  ? Image.network(image, fit: BoxFit.cover)
                  : Container(
                      color: Colors.grey.shade200,

                      child: const Icon(
                        Icons.image_outlined,
                        size: 60,
                        color: Colors.grey,
                      ),
                    ),

              /// BLUR
              if (vault.isLocked)
                BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),

                  child: Container(color: Colors.black.withOpacity(.12)),
                ),

              /// DARK OVERLAY
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,

                    colors: [Colors.black.withOpacity(.78), Colors.transparent],
                  ),
                ),
              ),

              /// TOP STATUS
              Positioned(
                top: 16,
                left: 16,

                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),

                  decoration: BoxDecoration(
                    color: vault.isLocked
                        ? Colors.red.withOpacity(.92)
                        : Colors.green.withOpacity(.92),

                    borderRadius: BorderRadius.circular(100),
                  ),

                  child: Text(
                    vault.isLocked ? "Locked" : "Unlocked",

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),

              /// UNLOCK TYPE
              Positioned(
                top: 16,
                right: 16,

                child: Container(
                  padding: const EdgeInsets.all(10),

                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.20),
                    shape: BoxShape.circle,
                  ),

                  child: Icon(
                    _unlockIcon(vault.unlockMethod),
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ),

              /// BOTTOM CONTENT
              Positioned(
                left: 18,
                right: 18,
                bottom: 18,

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      vault.title,

                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      vault.description?.isNotEmpty == true
                          ? vault.description!
                          : "Protected secure vault",

                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,

                      style: TextStyle(
                        color: Colors.white.withOpacity(.85),
                        height: 1.4,
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(height: 16),

                    Row(
                      children: [
                        _glassInfo(
                          Icons.folder_outlined,
                          "${vault.files.length} Files",
                        ),

                        const SizedBox(width: 10),

                        _glassInfo(
                          Icons.schedule_outlined,
                          _remaining(vault.unlockDate),
                        ),
                      ],
                    ),

                    if (nominee) ...[
                      const SizedBox(height: 14),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),

                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(.18),

                          borderRadius: BorderRadius.circular(100),
                        ),

                        child: const Row(
                          mainAxisSize: MainAxisSize.min,

                          children: [
                            Icon(
                              Icons.people_alt_outlined,
                              size: 15,
                              color: Colors.white,
                            ),

                            SizedBox(width: 6),

                            Text(
                              "Nominee Access",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _glassInfo(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),

      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.15),
        borderRadius: BorderRadius.circular(100),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,

        children: [
          Icon(icon, size: 14, color: Colors.white),

          const SizedBox(width: 6),

          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  IconData _unlockIcon(String? method) {
    switch (method) {
      case "biometric":
        return Icons.fingerprint_rounded;

      case "otp":
        return Icons.password_rounded;

      case "location":
        return Icons.location_on_rounded;

      default:
        return Icons.security_rounded;
    }
  }

  String _remaining(DateTime unlockDate) {
    final diff = unlockDate.difference(DateTime.now());

    if (diff.isNegative) {
      return "Ready";
    }

    if (diff.inDays > 0) {
      return "${diff.inDays}d left";
    }

    if (diff.inHours > 0) {
      return "${diff.inHours}h left";
    }

    return "${diff.inMinutes}m left";
  }

  Widget _modernStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18),

      decoration: BoxDecoration(
        color: AppColors.white,

        borderRadius: BorderRadius.circular(24),

        border: Border.all(color: AppColors.border),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.03),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),

      child: Column(
        children: [
          Container(
            width: 46,
            height: 46,

            decoration: BoxDecoration(
              color: color.withOpacity(.10),
              borderRadius: BorderRadius.circular(16),
            ),

            child: Icon(icon, color: color),
          ),

          const SizedBox(height: 14),

          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
