import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../models/CategoryWorkersResponse.dart';
import '../providers/workersbycategory_provider.dart';

class ServiceCategoryPage extends ConsumerStatefulWidget {
  const ServiceCategoryPage({super.key});

  @override
  ConsumerState<ServiceCategoryPage> createState() =>
      _ServiceCategoryPageState();
}

class _ServiceCategoryPageState
    extends ConsumerState<ServiceCategoryPage> {
  @override
  Widget build(BuildContext context) {
    // Get category ID passed from Home page
    final String categoryId =
    ModalRoute.of(context)!.settings.arguments as String;

    // Get everything needed for this page from ONE provider
    final categoryWorkersAsync =
    ref.watch(workerbycategoryProvider(categoryId));

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.grey.shade200,

      appBar: AppBar(
        title: categoryWorkersAsync.when(
          loading: () => const Text(
            "Service",
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 18,
            ),
          ),
          error: (_, __) => const Text(
            "Service",
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 18,
            ),
          ),
          data: (data) => Text(
            data.category,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 18,
            ),
          ),
        ),

        backgroundColor: Colors.grey.shade200,

        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: RefreshIndicator(
        backgroundColor: const Color(0xFF04B461),
        color: Colors.white,

        onRefresh: () async {
          ref.invalidate(
            workerbycategoryProvider(categoryId),
          );

          await ref.read(
            workerbycategoryProvider(categoryId).future,
          );
        },

        child: categoryWorkersAsync.when(

          // ==============================
          // LOADING
          // ==============================
          loading: () {
            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(
                  height:
                  MediaQuery.of(context).size.height * 0.8,
                  child: const Center(
                    child: SpinKitThreeBounce(
                      color: Color(0xFF04B461),
                      size: 22,
                    ),
                  ),
                ),
              ],
            );
          },

          // ==============================
          // ERROR
          // ==============================
          error: (error, stackTrace) {
            return ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(
                  height:
                  MediaQuery.of(context).size.height * 0.8,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "Failed to load service",
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),

                        const SizedBox(height: 12),

                        TextButton(
                          onPressed: () {
                            ref.invalidate(
                              workerbycategoryProvider(categoryId),
                            );
                          },
                          child: const Text(
                            "Retry",
                            style: TextStyle(
                              color: Color(0xFF04B461),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },

          // ==============================
          // DATA
          // ==============================
          data: (categoryData) {
            final workers = categoryData.workers;

            return SingleChildScrollView(
              physics:
              const AlwaysScrollableScrollPhysics(),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  // ==============================
                  // HERO IMAGE
                  // ==============================
                  SizedBox(
                    height: 280,
                    width: double.infinity,

                    child: Padding(
                      padding: const EdgeInsets.all(8),

                      child: ClipRRect(
                        borderRadius:
                        BorderRadius.circular(15),

                        child: Image.network(
                          categoryData.heroimage,

                          width: double.infinity,

                          fit: BoxFit.contain,

                          frameBuilder: (
                              context,
                              child,
                              frame,
                              wasSynchronouslyLoaded,
                              ) {
                            if (wasSynchronouslyLoaded ||
                                frame != null) {
                              return Stack(
                                fit: StackFit.expand,

                                children: [
                                  child,

                                  Positioned(
                                    left: 0,
                                    right: 0,
                                    bottom: 0,
                                    height: 90,

                                    child: Container(
                                      decoration:
                                      BoxDecoration(
                                        gradient:
                                        LinearGradient(
                                          begin:
                                          Alignment.topCenter,
                                          end:
                                          Alignment.bottomCenter,

                                          colors: [
                                            Colors.white
                                                .withValues(
                                              alpha: 0.0,
                                            ),

                                            const Color(
                                              0xFF04B461,
                                            ).withValues(
                                              alpha: 0.2,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }

                            return Shimmer.fromColors(
                              baseColor:
                              Colors.grey.shade300,

                              highlightColor:
                              Colors.grey.shade100,

                              child:
                              const ColoredBox(
                                color: Colors.white,
                              ),
                            );
                          },

                          errorBuilder:
                              (context, error, stackTrace) {
                            return const Center(
                              child: Icon(
                                Icons.broken_image,
                                color: Colors.grey,
                                size: 40,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // ==============================
                  // DESCRIPTION
                  // ==============================
                  Padding(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),

                    child: Align(
                      alignment: Alignment.center,

                      child: Text(
                        categoryData.description,

                        textAlign: TextAlign.center,

                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // ==============================
                  // DETAIL
                  // ==============================
                  Padding(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),

                    child: Text(
                      categoryData.detail,

                      textAlign: TextAlign.center,

                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.normal,
                        color: Colors.black54,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ==============================
                  // WORKERS
                  // ==============================
                  if (workers.isEmpty)

                    SizedBox(
                      height: 400,

                      child: _buildEmptyState(
                        categoryData.category,
                      ),
                    )

                  else

                    GridView.builder(
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),

                      shrinkWrap: true,

                      physics:
                      const NeverScrollableScrollPhysics(),

                      itemCount: workers.length,

                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.65,
                      ),

                      itemBuilder: (context, index) {
                        final worker = workers[index];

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
                              arguments: worker.id,
                            );
                          },

                          child: Container(
                            decoration:
                            BoxDecoration(
                              color: Colors.white60,
                              borderRadius:
                              BorderRadius.circular(
                                14,
                              ),
                            ),

                            padding:
                            const EdgeInsets.all(8),

                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.center,

                              children: [

                                // ==============================
                                // PROFILE IMAGE
                                // ==============================
                                Container(
                                  decoration:
                                  BoxDecoration(
                                    borderRadius:
                                    BorderRadius.circular(
                                      100,
                                    ),

                                    border: Border.all(
                                      color:
                                      Colors.grey.shade100,
                                      width: 4,
                                    ),
                                  ),

                                  child: ClipRRect(
                                    borderRadius:
                                    BorderRadius.circular(
                                      100,
                                    ),

                                    child: Image.network(
                                      worker.image,

                                      height: 70,
                                      width: 70,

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
                                              ? 'assets/images/Profile-Default-Female.png'
                                              : 'assets/images/Profile-Default-Male.png',

                                          height: 70,
                                          width: 70,

                                          fit: BoxFit.cover,
                                        );
                                      },
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 8),

                                // ==============================
                                // NAME
                                // ==============================
                                Text(
                                  worker.name,

                                  textAlign:
                                  TextAlign.center,

                                  style:
                                  const TextStyle(
                                    fontWeight:
                                    FontWeight.w600,
                                    fontSize: 12.5,
                                  ),
                                ),

                                const SizedBox(height: 2),

                                // ==============================
                                // PROFESSION
                                // ==============================
                                Text(
                                  worker.profession,

                                  style: TextStyle(
                                    fontSize: 11,
                                    color:
                                    Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                  // Extra bottom space
                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildEmptyState(String categoryName) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(
            'https://res.cloudinary.com/dgrj6cljo/image/upload/v1786531240/nodata_htouaj.png',
            width: 140,
            fit: BoxFit.contain,
          ),

          const SizedBox(height: 20),

          const Text(
            "No workers found",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            "Currently we do not have registered "
                "$categoryName workers",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }
}