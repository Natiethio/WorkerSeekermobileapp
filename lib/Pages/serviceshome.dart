import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';

import '../models/HomeResponse.dart';
import '../models/service_category.dart';
import '../models/TopRatedWorker.dart';
import '../providers/home_provider.dart';

class ServicesHome extends ConsumerStatefulWidget {
  const ServicesHome({super.key});

  @override
  ConsumerState<ServicesHome> createState() =>
      _ServicesHomePageState();
}

class _ServicesHomePageState
    extends ConsumerState<ServicesHome> {
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      GlobalKey<RefreshIndicatorState>();
  double _dragStartY = 0;
  double _dragDistance = 0;
  bool _hasTriggeredRefresh = false;

  @override
  Widget build(BuildContext context) {
    final homeAsync = ref.watch(homeProvider);

    print("Home build");

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.grey.shade200,
      body: RefreshIndicator(
        key: _refreshIndicatorKey,
        backgroundColor: Colors.white,
        color: const Color(0xFF04B461),
        onRefresh: () async {
          ref.invalidate(homeProvider);

          try {
            await ref.read(homeProvider.future);
          } catch (_) {}
        },
        child: homeAsync.when(
          loading: () {
            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                _buildHomeLoading(),
              ],
            );
          },

          error: (error, stackTrace) {
            print("HOME ERROR: $error");

            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                _buildHomeError(),
              ],
            );
          },

          data: (homeData) {
            return _buildHomeContent(
              context,
              homeData,
            );
          },
        ),
      ),
    );
  }

  // ============================================================
  // HOME CONTENT
  // ============================================================

  Widget _buildHomeContent(
      BuildContext context,
      HomeResponse homeData,
      ) {
    final displayCategories =
    List<ServiceCategory>.from(
      homeData.categories,
    )
        .where(
          (category) =>
      category.order >= 1 &&
          category.order <= 8,
    )
        .toList()
      ..sort(
            (a, b) => a.order.compareTo(b.order),
      );

    final topRatedWorkers =
        homeData.topRatedWorkers;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: (event) {
            _dragStartY = event.position.dy;
            _dragDistance = 0;
            _hasTriggeredRefresh = false;
          },
          onPointerMove: (event) {
            final deltaY = event.position.dy - _dragStartY;
            if (deltaY > 0) {
              _dragDistance = deltaY;
              if (_dragDistance > 65 && !_hasTriggeredRefresh) {
                _hasTriggeredRefresh = true;
                _refreshIndicatorKey.currentState?.show();
              }
            }
          },
          onPointerUp: (event) {
            if (_dragDistance > 40 && !_hasTriggeredRefresh) {
              _hasTriggeredRefresh = true;
              _refreshIndicatorKey.currentState?.show();
            }
            _dragDistance = 0;
            _hasTriggeredRefresh = false;
          },
          onPointerCancel: (event) {
            _dragDistance = 0;
            _hasTriggeredRefresh = false;
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

        // ======================================================
        // BANNER SECTION
        // ======================================================

        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 11,
          ),
          child: Container(
            height: 190,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF04B461),
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.green.withOpacity(0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Stack(
                children: [

                  // Decorative top-right circle
                  Positioned(
                    top: -30,
                    right: -20,
                    child: Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        color:
                        Colors.white.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),

                  // Decorative bottom-left circle
                  Positioned(
                    bottom: -40,
                    left: -10,
                    child: Container(
                      width: 190,
                      height: 190,
                      decoration: BoxDecoration(
                        color:
                        Colors.white.withOpacity(0.08),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),

                  // Small decorative circle
                  Positioned(
                    top: 40,
                    left: 130,
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color:
                        const Color(0xFFFFE27A)
                            .withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),

                  // Main banner text
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [

                        Expanded(
                          flex: 3,
                          child: Column(
                            mainAxisAlignment:
                            MainAxisAlignment.center,
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [

                              RichText(
                                text: const TextSpan(
                                  children: [

                                    TextSpan(
                                      text:
                                      "Get Discount \nUp to ",
                                      style: TextStyle(
                                        color: Colors.white,
                                        height: 1.2,
                                        fontSize: 24,
                                        fontWeight:
                                        FontWeight.bold,
                                      ),
                                    ),

                                    TextSpan(
                                      text: "30%",
                                      style: TextStyle(
                                        fontSize: 24,
                                        height: 1.2,
                                        fontWeight:
                                        FontWeight.bold,
                                        color:
                                        Color(0xFFFFE27A),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 8),

                              const Text(
                                "on your first worker order",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight:
                                  FontWeight.w400,
                                ),
                              ),

                              const SizedBox(height: 18),

                              Container(
                                padding:
                                const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color:
                                  const Color(0xFF1F3E56),
                                  borderRadius:
                                  BorderRadius.circular(10),
                                ),
                                child: const Text(
                                  "Get Started",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight:
                                    FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const Spacer(flex: 2),
                      ],
                    ),
                  ),

                  // Hero image
                  Positioned(
                    bottom: 0,
                    right: 15,
                    child: Stack(
                      alignment:
                      Alignment.bottomCenter,
                      children: [

                        Container(
                          height: 120,
                          width: 130,
                          margin:
                          const EdgeInsets.only(
                            bottom: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white
                                .withOpacity(0.15),
                            shape: BoxShape.circle,
                          ),
                        ),

                        // Image.asset(
                        //   "assets/images/heroasset.png",
                        //   height: 180,
                        //   fit: BoxFit.contain,
                        // ),
                        Image.network(
                          homeData.heroimage,
                          height: 180,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) {
                            return const SizedBox(
                              height: 180,
                              width: 130,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(height: 15),

        // ======================================================
        // POPULAR SERVICES TITLE
        // ======================================================

        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
          ),
          child: Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
            children: [

              const Text(
                "Popular Services",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    '/allservices',
                  );
                },
                child: Row(
                  children: const [

                    Text(
                      "See all",
                      style: TextStyle(
                        color: Color(0xFF5C5C5C),
                        fontSize: 14.5,
                        fontWeight:
                        FontWeight.w500,
                      ),
                    ),

                    SizedBox(width: 6),

                    Icon(
                      Icons.arrow_forward_ios,
                      fontWeight: FontWeight.w600,
                      size: 15,
                      color: Color(0xFF292929),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 15),
            ],
          ),
        ),

        Expanded(
          child: SingleChildScrollView(
            physics:
            const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [

        // ======================================================
        // POPULAR SERVICES GRID
        // ======================================================

        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
          ),
          child: GridView.builder(
            shrinkWrap: true,
            physics:
            const NeverScrollableScrollPhysics(),
            itemCount: displayCategories.length,
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.9,
            ),
            itemBuilder: (context, index) {

              final category =
              displayCategories[index];

              return GestureDetector(
                onTap: () {

                  print(
                    "Selected category: "
                        "${category.name}",
                  );

                  print(
                    "Category ID: "
                        "${category.id}",
                  );

                  Navigator.pushNamed(
                    context,
                    '/service',
                    arguments: category.id,
                  );
                },

                child: Container(
                  decoration: BoxDecoration(
                    color:
                    const Color(0xFFE4E4E4),
                    borderRadius:
                    BorderRadius.circular(14),
                  ),

                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    children: [

                      Image.network(
                        category.icon,
                        width: 45,
                        height: 45,
                        fit: BoxFit.contain,
                        errorBuilder:
                            (
                            context,
                            error,
                            stackTrace,
                            ) {
                          return const Icon(
                            Icons.category,
                            size: 45,
                            color: Colors.grey,
                          );
                        },
                      ),

                      const SizedBox(height: 6),

                      Padding(
                        padding:
                        const EdgeInsets.symmetric(
                          horizontal: 4,
                        ),
                        child: Text(
                          category.name,
                          textAlign:
                          TextAlign.center,
                          maxLines: 2,
                          overflow:
                          TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight:
                            FontWeight.w500,
                            fontFamily: "Poppins",
                            color:
                            Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 25),

        // ======================================================
        // TOP RATED TITLE
        // ======================================================

        const Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 16,
          ),
          child: Text(
            "Top Rated Workers",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(height: 15),

        // ======================================================
        // TOP RATED WORKERS
        // ======================================================

        ListView.builder(
          padding:
          const EdgeInsets.fromLTRB(
            16,
            0,
            16,
            15,
          ),
          shrinkWrap: true,
          physics:
          const NeverScrollableScrollPhysics(),
            itemCount:
            topRatedWorkers.length,
            itemBuilder:
                (context, index) {

              final worker =
              topRatedWorkers[index];

              return GestureDetector(
                onTap: () {

                  print(
                    'Clicked: ${worker.name}',
                  );

                  print(
                    'Worker ID: ${worker.id}',
                  );

                  Navigator.pushNamed(
                    context,
                    '/workerdetail',

                    // IMPORTANT:
                    // Send only worker ID.
                    arguments: worker.id,
                  );
                },

                child: Padding(
                  padding:
                  const EdgeInsets.only(
                    bottom: 12,
                  ),

                  child: Container(
                    padding:
                    const EdgeInsets.all(12),

                    decoration:
                    BoxDecoration(
                      color: Colors.white60,
                      borderRadius:
                      BorderRadius.circular(14),
                    ),

                    child: Row(
                      children: [

                        // ==================================================
                        // WORKER IMAGE
                        // ==================================================

                        ClipRRect(
                          borderRadius:
                          BorderRadius.circular(10),

                          child: Image.network(
                            worker.image,

                            height: 55,
                            width: 55,

                            fit: BoxFit.cover,

                            errorBuilder:
                                (
                                context,
                                error,
                                stackTrace,
                                ) {

                              return Image.asset(
                                worker.sex
                                    .toLowerCase() ==
                                    'female'
                                    ? 'assets/images/'
                                    'Profile-Default-Female.png'
                                    : 'assets/images/'
                                    'Profile-Default-Male.png',

                                height: 55,
                                width: 55,

                                fit: BoxFit.cover,
                              );
                            },
                          ),
                        ),

                        const SizedBox(width: 12),

                        // ==================================================
                        // WORKER INFORMATION
                        // ==================================================

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,

                            children: [

                              Text(
                                worker.name,

                                style:
                                const TextStyle(
                                  fontSize: 16,
                                  fontWeight:
                                  FontWeight.w600,
                                ),
                              ),

                              const SizedBox(height: 2),

                              Text(
                                worker.profession,

                                style:
                                const TextStyle(
                                  fontSize: 14,
                                  color:
                                  Colors.grey,
                                ),
                              ),

                              const SizedBox(height: 6),

                              // ==================================================
                              // STAR RATING
                              // ==================================================

                              Row(
                                children:
                                List.generate(
                                  5,
                                      (starIndex) {

                                    return Icon(
                                      starIndex <
                                          worker
                                              .rating
                                              .round()
                                          ? Icons.star
                                          : Icons
                                          .star_border,

                                      size: 16,

                                      color:
                                      Colors.orange,
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),

                        // ==================================================
                        // ARROW
                        // ==================================================

                        const Icon(
                          Icons.chevron_right,
                          color: Colors.grey,
                          size: 28,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // HOME LOADING
  // ============================================================

  Widget _buildHomeLoading() {
    return Padding(
      padding: const EdgeInsets.only(
        top: 15,
        bottom: 20,
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [

          // Banner shimmer
          Padding(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            child: Shimmer.fromColors(
              baseColor:
              Colors.grey.shade300,
              highlightColor:
              Colors.grey.shade100,
              child: Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(15),
                ),
              ),
            ),
          ),

          const SizedBox(height: 25),

          // Category title shimmer
          Padding(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            child: Shimmer.fromColors(
              baseColor:
              Colors.grey.shade300,
              highlightColor:
              Colors.grey.shade100,
              child: Container(
                width: 150,
                height: 22,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(6),
                ),
              ),
            ),
          ),

          const SizedBox(height: 15),

          // Categories shimmer
          buildCategoryShimmer(),

          const SizedBox(height: 25),

          // Top rated title shimmer
          Padding(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            child: Shimmer.fromColors(
              baseColor:
              Colors.grey.shade300,
              highlightColor:
              Colors.grey.shade100,
              child: Container(
                width: 180,
                height: 22,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(6),
                ),
              ),
            ),
          ),

          const SizedBox(height: 15),

          // Workers shimmer
          Padding(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            child: Column(
              children: List.generate(
                3,
                    (index) {
                  return Padding(
                    padding:
                    const EdgeInsets.only(
                      bottom: 12,
                    ),
                    child: Shimmer.fromColors(
                      baseColor:
                      Colors.grey.shade300,
                      highlightColor:
                      Colors.grey.shade100,
                      child: Container(
                        height: 82,
                        width: double.infinity,
                        decoration:
                        BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                          BorderRadius.circular(
                            14,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // CATEGORY SHIMMER
  // ============================================================

  Widget buildCategoryShimmer() {
    return Padding(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 16,
      ),

      child: GridView.builder(
        shrinkWrap: true,

        physics:
        const NeverScrollableScrollPhysics(),

        itemCount: 8,

        gridDelegate:
        const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 0.9,
        ),

        itemBuilder:
            (context, index) {

          return Shimmer.fromColors(
            baseColor:
            Colors.grey.shade300,

            highlightColor:
            Colors.grey.shade100,

            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius.circular(14),
              ),
            ),
          );
        },
      ),
    );
  }

  // ============================================================
  // ERROR WIDGET
  // ============================================================

  Widget _buildHomeError() {
    return SizedBox(
      height:
      MediaQuery.of(context).size.height * 0.8,

      child: Center(
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            const Icon(
              Icons.wifi_off,
              color: Colors.red,
              size: 35,
            ),

            const SizedBox(height: 10),

            const Text(
              "Something went wrong",
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 12),

            TextButton(
              onPressed: () {
                ref.invalidate(homeProvider);
              },

              child: const Text(
                "Retry",
                style: TextStyle(
                  color:
                  Color(0xFF04B461),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}