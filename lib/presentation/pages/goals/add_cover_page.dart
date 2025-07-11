import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:save_more/app/theme/app_colors.dart';
import 'package:save_more/app/theme/app_text_styles.dart';
import 'package:save_more/app/theme/app_dimensions.dart';

class AddCoverPage extends StatefulWidget {
  const AddCoverPage({super.key});

  @override
  State<AddCoverPage> createState() => _AddCoverPageState();
}

class _AddCoverPageState extends State<AddCoverPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedIcon = '';

  // Define icon categories and their respective icons
  final Map<String, List<IconData>> _iconCategories = {
    'All': [
      Icons.flight_takeoff, Icons.favorite, Icons.location_on, Icons.home,
      Icons.school, Icons.car_rental, Icons.anchor, Icons.flight,
      Icons.umbrella_outlined, Icons.hourglass_empty, Icons.account_balance,
      Icons.people, Icons.forest, Icons.directions_car, Icons.luggage,
      Icons.cabin, Icons.water_drop, Icons.location_city, Icons.hotel,
      Icons.pool, Icons.water, Icons.directions_boat, Icons.rocket_launch,
      Icons.landscape, Icons.terrain, Icons.beach_access, Icons.house,
      Icons.credit_card, Icons.local_atm, Icons.monetization_on, Icons.savings,
      Icons.business_center, Icons.work, Icons.sports_esports, Icons.music_note,
    ],
    'Travel & Places': [
      Icons.flight_takeoff, Icons.location_on, Icons.hotel, Icons.luggage,
      Icons.directions_car, Icons.anchor, Icons.flight, Icons.cabin,
      Icons.directions_boat, Icons.beach_access, Icons.landscape,
      Icons.terrain, Icons.pool, Icons.water, Icons.location_city,
    ],
    'Activity': [
      Icons.sports_esports, Icons.music_note, Icons.sports_soccer,
      Icons.sports_basketball, Icons.fitness_center, Icons.hiking,
      Icons.bike_scooter, Icons.kayaking, Icons.sports_tennis,
    ],
    'Food': [
      Icons.restaurant, Icons.local_pizza, Icons.local_cafe,
      Icons.icecream, Icons.cake, Icons.fastfood,
    ],
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _selectIcon(IconData icon) {
    setState(() {
      _selectedIcon = icon.codePoint.toString();
    });
    // Return the selected icon to the previous page
    Get.back(result: icon);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Add Cover',
          style: AppTextStyles.h2.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.black),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          // Tab bar for Icons and Photos
          Container(
            margin: const EdgeInsets.all(AppDimensions.paddingLg),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
              ),
              labelColor: Colors.white,
              unselectedLabelColor: Colors.grey[600],
              tabs: const [
                Tab(text: 'Icons'),
                Tab(text: 'Photos'),
              ],
            ),
          ),

          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingLg),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search icon',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
              ),
            ),
          ),

          const SizedBox(height: AppDimensions.spacingMd),

          // Category tabs
          Container(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingLg),
              children: _iconCategories.keys.map((category) {
                final isSelected = category == 'All'; // Default selection
                return Container(
                  margin: const EdgeInsets.only(right: AppDimensions.spacingMd),
                  child: ElevatedButton(
                    onPressed: () {
                      // Handle category selection
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isSelected ? AppColors.primary : Colors.grey[200],
                      foregroundColor: isSelected ? Colors.white : Colors.grey[700],
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
                      ),
                    ),
                    child: Text(category),
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: AppDimensions.spacingMd),

          // Icon grid
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Icons tab
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingLg),
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 6,
                      crossAxisSpacing: AppDimensions.spacingMd,
                      mainAxisSpacing: AppDimensions.spacingMd,
                    ),
                    itemCount: _iconCategories['All']!.length,
                    itemBuilder: (context, index) {
                      final icon = _iconCategories['All']![index];
                      return GestureDetector(
                        onTap: () => _selectIcon(icon),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                            border: _selectedIcon == icon.codePoint.toString()
                                ? Border.all(color: AppColors.primary, width: 2)
                                : null,
                          ),
                          child: Icon(
                            icon,
                            size: 30,
                            color: Colors.grey[700],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                // Photos tab
                const Center(
                  child: Text('Photos feature coming soon!'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
