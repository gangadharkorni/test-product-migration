import 'package:flutter/material.dart';
import 'package:papa_johns/app/design_system/components/assets/pj_asset_icon.dart';
import 'package:papa_johns/app/design_system/components/general/pj_amount_information.dart';
import 'package:papa_johns/app/design_system/components/general/pj_deal_carousel.dart';
import 'package:papa_johns/app/design_system/components/general/pj_hero_carousel.dart';
import 'package:papa_johns/app/design_system/components/general/pj_option_chip.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:widgetbook/widgetbook.dart';

final generalDirectory = [
  WidgetbookComponent(
    name: 'General',
    isInitiallyExpanded: false,
    useCases: [
      WidgetbookUseCase(
        name: 'PJTag',
        builder: (context) => Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 16,
              children: [
                ...PJTagColor.values.map(
                  (color) => PJTag(
                    context.knobs.string(label: 'Text', initialValue: 'Text'),
                    color: color,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJDealCarousel',
        builder: (context) {
          final dealCard = PJDealCard(
            image: '',
            title: 'Pizza of the Day',
            label: 'Limited Time',
            price: r'$5.99',
            onTap: () {},
            isLocked: false,
          );
          return Scaffold(
            body: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                PJDealCarousel(
                  viewAllOnPressed: context.knobs.boolean(label: 'Show View All', initialValue: true) ? () {} : null,
                  deals: [dealCard, dealCard, dealCard],
                  viewAllText: 'View All',
                ),
              ],
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'PJHeroCarousel',
        builder: (context) {
          final heroCard = PJHeroCard(
            imageUrl: 'https://www.papajohns.com/static-assets/a/images/web/product/pizzas/sausage.webp',
            label: 'Limited Time',
            title: 'CHOOSE 2 OR MORE',
            subTitle: 'Papa pairings',
            price: '6.99',
            tagColor: PJTagColor.red,
            onTap: () {},
          );
          return Scaffold(
            body: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                PJHeroCarousel(children: [heroCard, heroCard, heroCard], onTap: (index) {}),
              ],
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'PJBottomNavigationBar',
        builder: (context) => Scaffold(
          bottomNavigationBar: PJBottomNavigationBarComponent(
            currentIndex: context.knobs.int.slider(label: 'Index', max: 5, divisions: 5),
            onTap: (value) {},
            cartQuantity: context.knobs.int.slider(label: 'Cart Quantity', max: 5, divisions: 5),
            includeCartTab: context.knobs.boolean(label: 'Include Cart Tab', initialValue: true),
          ),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJBottomToolbar',
        builder: (context) => Scaffold(
          bottomNavigationBar: PJBottomToolbar(child: Center(child: PJSarabunText.bodyCopyDefault('Bottom Toolbar'))),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJCard',
        builder: (context) => PJCard(
          child: Padding(
            padding: EdgeInsets.all(PJPaddingValue.xs.value),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                PJPappaSansText.bodyCopyLarge('Card content'),
                PJPappaSansText.bodyCopyDefault('Card content'),
                PJPappaSansText.bodyCopySmall('Card content'),
              ],
            ),
          ),
        ),
      ),
      WidgetbookUseCase(name: 'PJDivider', builder: (context) => const PJDivider()),
      WidgetbookUseCase(
        name: 'PJChip',
        builder: (context) => PJChip(
          label: context.knobs.string(label: 'Label', initialValue: 'Label'),
          onDeleted: context.knobs.boolean(label: 'Delete?') ? () {} : null,
        ),
      ),
      WidgetbookUseCase(
        name: 'PJOptionChip',
        builder: (context) => PJOptionChip(
          label: context.knobs.string(label: 'Label', initialValue: 'Label'),
          icon: PJAssetIcon.checkMark,
          isSelected: context.knobs.boolean(label: 'Selected?'),
          onTap: () {},
        ),
      ),
      WidgetbookUseCase(
        name: 'PJCarousel',
        builder: (context) => SizedBox(
          height: 500,
          child: PJCarousel(
            children: [
              Container(height: 100, color: Colors.red),
              Container(height: 100, color: Colors.blue),
              Container(height: 100, color: Colors.green),
            ],
          ),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJBounceable',
        builder: (context) => PJBounceable(
          onTap: () {},
          child: Container(
            padding: const EdgeInsets.all(16),
            color: Colors.blueAccent,
            child: const Text('Tap me to bounce', style: TextStyle(color: Colors.white)),
          ),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJSliverStickyHeader',
        builder: (context) {
          final sections = ['Section 1', 'Section 2', 'Section 3', 'Section 4'];
          return SafeArea(
            child: CustomScrollView(
              slivers: sections
                  .map(
                    (section) => PJSliverStickyHeader(
                      sticky: context.knobs.boolean(label: 'Sticky', initialValue: true),
                      overlapsContent: context.knobs.boolean(label: 'Overlaps Content'),
                      header: Container(
                        padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.s.value, vertical: PJPaddingValue.s.value),
                        color: context.pjColors.papaGreenBase,
                        alignment: Alignment.centerLeft,
                        child: PJPappaSansText.bodyCopyDefault(section, fontWeight: FontWeight.bold),
                      ),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, i) => ListTile(title: PJPappaSansText.bodyCopyDefault('Item $i'), onTap: () {}),
                          childCount: 20,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'PJDataTable',
        builder: (context) => Padding(
          padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.s.value),
          child: PJDataTable(
            rows: [
              PJDataTableRow(label: 'Serving Size', value: '/slice'),
              PJDataTableRow(label: 'Calories from Fat', value: '120'),
              PJDataTableRow(label: 'Total Fat', value: '15g'),
              PJDataTableRow(label: 'Saturated Fat', value: '5g'),
              PJDataTableRow(label: 'Cholesterol', value: '30mg'),
              PJDataTableRow(label: 'Sodium', value: '810mg'),
              PJDataTableRow(label: 'Total Carbohydrate', value: '40g'),
              PJDataTableRow(label: 'Protein', value: '10g'),
              PJDataTableRow(label: 'Total Calories', value: '320'),
            ],
          ),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJTooltip',
        builder: (context) => PJInfoTooltip(
          message: context.knobs.string(label: 'Message', initialValue: 'Tooltip message'),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJAmountInformation',
        builder: (context) {
          final totalBeforeDiscountsLabel = context.knobs.stringOrNull(
            label: 'Total Before Discounts Label',
            initialValue: 'Total Before Discounts',
          );
          final totalBeforeDiscounts = context.knobs.stringOrNull(label: 'Total Before Discounts Value', initialValue: '0.00');
          final dealSavingsLabel = context.knobs.stringOrNull(label: 'Deal Savings Label', initialValue: 'Deal Savings');
          final dealSavings = context.knobs.stringOrNull(label: 'Deal Savings Value', initialValue: '0.00');
          final deliveryFeeLabel = context.knobs.stringOrNull(label: 'Delivery Fee Label', initialValue: 'Delivery Fee');
          final deliveryFee = context.knobs.stringOrNull(label: 'Delivery Fee Value', initialValue: '0.00');
          final taxLabel = context.knobs.stringOrNull(label: 'Tax Label', initialValue: 'Tax');
          final tax = context.knobs.stringOrNull(label: 'Tax Value', initialValue: '0.00');
          final tipLabel = context.knobs.stringOrNull(label: 'Tip Label', initialValue: 'Tip');
          final tip = context.knobs.stringOrNull(label: 'Tip Value', initialValue: '0.00');
          final subtotalLabel = context.knobs.stringOrNull(label: 'Subtotal Label', initialValue: 'Subtotal');
          final subtotal = context.knobs.stringOrNull(label: 'Subtotal Value', initialValue: '0.00');
          final orderTotalLabel = context.knobs.stringOrNull(label: 'Order Total Label', initialValue: 'Order Total');
          final orderTotal = context.knobs.stringOrNull(label: 'Order Total Value', initialValue: '0.00');
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: PJPaddingValue.s.value),
            child: PJAmountInformation(
              totalBeforeDiscountsLabel: totalBeforeDiscountsLabel,
              totalBeforeDiscounts: totalBeforeDiscounts != null ? '\$$totalBeforeDiscounts' : null,
              dealSavingsLabel: dealSavingsLabel,
              dealSavings: dealSavings != null ? '\$$dealSavings' : null,
              deliveryFeeLabel: deliveryFeeLabel,
              deliveryFee: deliveryFee != null ? '\$$deliveryFee' : null,
              taxLabel: taxLabel,
              tax: tax != null ? '\$$tax' : null,
              tipLabel: tipLabel,
              tip: tip != null ? '\$$tip' : null,
              subtotalLabel: subtotalLabel,
              subtotal: subtotal != null ? '\$$subtotal' : null,
              orderTotalLabel: orderTotalLabel,
              orderTotal: orderTotal != null ? '\$$orderTotal' : null,
            ),
          );
        },
      ),
    ],
  ),
];
