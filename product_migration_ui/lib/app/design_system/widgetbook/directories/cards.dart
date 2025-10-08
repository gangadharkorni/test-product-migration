import 'package:flutter/cupertino.dart';
import 'package:papa_johns/app/design_system/design_system.dart';
import 'package:widgetbook/widgetbook.dart';

final cardsDirectory = [
  WidgetbookComponent(
    name: 'Cards',
    isInitiallyExpanded: false,
    useCases: [
      WidgetbookUseCase(
        name: 'PJCard',
        builder: (context) => PJCard(child: PJSarabunText.bodyCopyDefault('Card Content')),
      ),
      WidgetbookUseCase(
        name: 'PJGiftCard',
        builder: (context) => Padding(
          padding: const EdgeInsets.all(16),
          child: PJGiftCard(onTap: () {}),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJHeroCard',
        builder: (context) {
          final tagColor = context.knobs.object.dropdown(
            options: PJTagColor.values,
            label: 'Color',
            initialOption: PJTagColor.red,
            labelBuilder: (value) => value.name,
          );
          final subtitle = context.knobs.stringOrNull(label: 'Subtitle', initialValue: 'Papa pairings');
          return SizedBox(
            height: 380,
            child: PJHeroCard(
              imageUrl: 'https://www.papajohns.com/static-assets/a/images/web/product/pizzas/sausage.webp',
              label: context.knobs.stringOrNull(label: 'Tag', initialValue: 'Limited Time'),
              title: 'CHOOSE 2 OR MORE',
              subTitle: subtitle,
              price: '6.99',
              tagColor: tagColor,
              onTap: () {},
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'PJImageCard',
        builder: (context) => PJImageCard(label: 'Label', imageUrl: '', onTap: () {}),
      ),
      WidgetbookUseCase(
        name: 'PJDealCard',
        builder: (context) {
          final price = context.knobs.stringOrNull(label: 'Price', initialValue: '5.99');
          return SizedBox(
            height: 220,
            child: PJDealCard(
              image: '',
              title: 'Pizza of the Day',
              label: context.knobs.stringOrNull(label: 'Tag', initialValue: 'Limited Time'),
              price: price != null ? '\$$price' : null,
              onTap: () {},
              isLocked: context.knobs.boolean(label: 'Locked'),
              alternateColor: context.knobs.boolean(label: 'White variation'),
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'PJFeaturedCard',
        builder: (context) {
          final cardColor = context.knobs.object.dropdown(
            options: PJFeaturedCardColor.values,
            label: 'Color',
            initialOption: PJFeaturedCardColor.doughie,
            labelBuilder: (value) => value.name,
          );
          return Padding(
            padding: const EdgeInsets.all(16),
            child: PJFeaturedCard(
              name: context.knobs.string(label: 'Name', initialValue: 'Epic Stuffed Crust'),
              description: context.knobs.string(
                label: 'Description',
                initialValue: 'Choose your favorite toppings and cheese up your crust. Epicness is now even easier.',
              ),
              image: '',
              salePrice: context.knobs.string(label: 'Display Price', initialValue: '12.99'),
              regularPrice: context.knobs.string(label: 'Regular Price', initialValue: '16.99'),
              size: context.knobs.stringOrNull(label: 'Size', initialValue: 'L'),
              tag: context.knobs.stringOrNull(label: 'Tag', initialValue: 'Limited Time'),
              showStrikeThroughPrice: context.knobs.boolean(label: 'Show Strike Through Price', initialValue: true),
              colorVariation: cardColor,
            ),
          );
        },
      ),
      WidgetbookUseCase(
        name: 'PJLockedFeaturedCard',
        builder: (context) => Padding(
          padding: const EdgeInsets.all(16),
          child: PJLockedFeaturedCard(
            name: context.knobs.string(label: 'Name', initialValue: 'Epic Stuffed Crust'),
            description: context.knobs.string(
              label: 'Description',
              initialValue: 'Choose your favorite toppings and cheese up your crust. Epicness is now even easier.',
            ),
            imageUrl: '',
            tag: context.knobs.stringOrNull(label: 'Tag', initialValue: 'Members Only'),
            onPressed: () {},
            buttonText: 'Sign in or Sign up',
          ),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJDefaultDealCard',
        builder: (context) => Padding(
          padding: const EdgeInsets.all(16),
          child: PJDefaultDealCard(
            name: context.knobs.string(label: 'Name', initialValue: 'Medium 1-Topping Pepperoni'),
            description: context.knobs.string(
              label: 'Description',
              initialValue: 'Choose your favorite toppings and cheese up your crust. Epicness is now even easier.',
            ),
            image: '',
            salePrice: context.knobs.string(label: 'Display Price', initialValue: '12.99'),
            regularPrice: context.knobs.string(label: 'Regular Price', initialValue: '16.99'),
            showStrikeThroughPrice: context.knobs.boolean(label: 'Show Strike Through Price', initialValue: true),
            tag: context.knobs.stringOrNull(label: 'Tag', initialValue: 'PREMIUM'),
          ),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJMenuSectionCard',
        builder: (context) => SizedBox(
          height: 160,
          child: PJMenuSectionCard(
            image: '',
            title: context.knobs.string(label: 'Name', initialValue: 'Pizza'),
            onTap: () {},
          ),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJProductGroupCard',
        builder: (context) => Padding(
          padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
          child: PJProductGroupCard(
            name: context.knobs.string(label: 'Product name', initialValue: 'Pepperoni Pizza'),
            imageUrl: '',
            price: context.knobs.string(label: 'Price', initialValue: '13.59'),
            regularMenuPrice: context.knobs.stringOrNull(label: 'Price Without Discount', initialValue: '16.99'),
            size: context.knobs.stringOrNull(label: 'Size', initialValue: 'L'),
            serving: '8 slices',
            calories: 100,
            tag: context.knobs.stringOrNull(label: 'Tag', initialValue: 'Limited Time'),
          ),
        ),
      ),
      WidgetbookUseCase(
        name: 'PJPaymentSelectionCard',
        builder: (context) => Padding(
          padding: const EdgeInsets.all(16),
          child: PJPaymentSelectionCard(
            isPayingWithCash: context.knobs.boolean(label: 'Is paying with cash?', initialValue: true),
            onChangePayWithCash: context.knobs.boolean(label: 'Pay with Cash enabled', initialValue: true) ? (_) {} : null,
          ),
        ),
      ),
    ],
  ),
];
