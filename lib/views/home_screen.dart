import 'package:bazooka_app_redesign/core/constants/app_assets.dart';
import 'package:bazooka_app_redesign/core/theme/app_text_style.dart';
import 'package:bazooka_app_redesign/widgets/roundedImageButton.dart';
import 'package:bazooka_app_redesign/widgets/search_filter.dart';
import 'package:bazooka_app_redesign/widgets/watch_more.dart';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Theme(data: Theme.of(context).copyWith(textTheme:Theme.of(context).textTheme.apply(fontFamily: 'Teachers')),
      child: Scaffold(
       body: SafeArea(
        child: SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 10),
          _customHeader(),
          searchAndFilterRow(context),
          const SizedBox(height: 10),
          _BestOffersSection(),
          _TopSellingSection(),
          _MenuTabsSection(),
        ],
      ),
        ),
      ),
      
        bottomNavigationBar: _BottomNavBar(currentIndex: 3,onTap: (int int) {  },),
      ),
    );
  }
}



 
  Widget _customHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Stack(
            alignment: Alignment.topRight,
            children: [
              const Icon(Icons.shopping_cart, size: 28),
              CircleAvatar(
                backgroundColor: AppColors.primaryColor,
                radius: 8,
                child: Text(
                  '2',
                  style: TextStyle(color: AppColors.basicColor, fontSize: 12),
                ),
              ),
            ],
          ),
          const Spacer(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("بازوكا (فرع المعادي)", style: AppStyles.styleBold),
              const Icon(Icons.location_on_rounded, size: 20),
            ],
          ),
          const Spacer(),
          Image.asset(AppAssets.logo2, width: 40),
        ],
      ),
    );
  }


 
class _BestOffersSection extends StatelessWidget {
  const _BestOffersSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              watchMore(),
              Text("أفضل العروض", style: AppStyles.styleBold),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 120,
            child: ListView(
              scrollDirection: Axis.horizontal, reverse: true,
              children: [
                roundedImageButton(AppAssets.list1, onTap: () {}),
                const SizedBox(width: 20),
                roundedImageButton(AppAssets.list2, onTap: () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TopSellingSection extends StatelessWidget {
  const _TopSellingSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              watchMore(),
              Text("الأكثر مبيعاً", style: AppStyles.styleBold),
            ],
          ),
          const SizedBox(height: 12),
          _SellingItem(
            price: '120',
            title: 'بازوكا برجر كينج كومبو',
            image: AppAssets.item1,
            description: 'صدور الدجاج المتبلة بالخلطة السرية وشرائح التركي...',
          ),
          _SellingItem(
            price: '450',
            title: 'فاميلي ميل 12 قطعة',
            image: AppAssets.item2,
            description: 'صدور الدجاج المتبلة بالخلطة السرية مع البطاطس...',
          ),
          _SellingItem(
            price: '340',
            title: 'عرض برجر & رول كومبو',
            image: AppAssets.item3,
            description: 'ساندوتش برجر من اختيارك مع ساندوتش رول مع...',
          ),
        ],
      ),
    );
  }
}
class _SellingItem extends StatelessWidget {
  final String price;
  final String title;
  final String image;
  final String description;

  const _SellingItem({
    required this.price,
    required this.title,
    required this.image,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Directionality(textDirection: TextDirection.rtl,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.primaryColor),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Image.asset(image, width: 70),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppStyles.styleBold),
                    const SizedBox(height: 4),
                    Text(description,
                        style: AppStyles.styleGreyRegular.copyWith(fontSize: 10),
                        textAlign: TextAlign.right,
                        overflow: TextOverflow.ellipsis,),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Row(
  children: [
    Container(
      width: 2,
      height: 60,
      color: const Color.fromARGB(255, 193, 191, 191),
      margin: const EdgeInsetsDirectional.only(end: 8),
    ),
    RichText(
      text: TextSpan(
        style: AppStyles.styleBold.copyWith(fontSize: 16,fontWeight: FontWeight.bold), 
        children: [
          TextSpan(
            text: '$price ', 
            style: TextStyle(color: AppColors.basicColor),
          ),
          TextSpan(
            text: '\nج.م',
            style: TextStyle(color: AppColors.primaryColor),
          ),
        ],
      ),
    ),
  ],
),

            ],
          ),
        ),
      ),
    );
  }
}

class _MenuTabsSection extends StatelessWidget {
  const _MenuTabsSection();

  @override
  Widget build(BuildContext context) {
    final List<String> categories = [
      'السندوتشات',
      'الوجبات الفردية',
      'الوجبات العائلية',
      'وجبات الأطفال',
    ];
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text("المنيو", style: AppStyles.styleBold),
          const SizedBox(height: 10),
          Directionality(
            textDirection: TextDirection.rtl,
            child: Wrap(
              spacing: 8,
              children: categories
                  .map(
                    (e) => Chip(
                      label: Text(e, style: const TextStyle(color: Colors.black)),
                      backgroundColor: AppColors.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const _BottomNavBar({
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    List<String> icons = [
      AppAssets.userIcon,
      AppAssets.cartIcon,
      AppAssets.locationIcon,
      AppAssets.homeIcon,
    ];

    return BottomNavigationBar(
  currentIndex: currentIndex,
  onTap: onTap,
  type: BottomNavigationBarType.fixed,
  showSelectedLabels: false,
  showUnselectedLabels: false,
  backgroundColor: Colors.white,
  items: List.generate(icons.length, (index) {
    final isSelected = currentIndex == index;
    return BottomNavigationBarItem(
      icon: Container(
        decoration: isSelected
            ? BoxDecoration(
               
                borderRadius: BorderRadius.circular(8), 
              )
            : null,
        child: Image.asset(
          icons[index],
          height: 26,
        ),
      ),
      label: '',
    );
  }),
);
  }}


