class Coffee {
  final String image;
  final String name;
  final String type;
  final double rate;
  final int review;
  final String description;
  final double price;
  Coffee({
    required this.image,
    required this.name,
    required this.type,
    required this.rate,
    required this.review,
    required this.description,
    required this.price,
  });
}

final listOfCoffee = [
  Coffee(
    image: 'images/coffee4.png',
    name: 'Caffee Mocha',
    type: 'Deep Foam',
    rate: 4.8,
    review: 230,
    description:
        'A delightful mix of espresso, steamed milk, and chocolate syrup, creating a harmonious blend of rich coffee and sweet chocolate flavors. It’s often topped with whipped cream or cocoa powder, making it a favorite for those who love a dessert-like coffee experience.',
    price: 4.53,
  ),
  Coffee(
    image: 'images/coffee3.png',
    name: 'Flat White',
    type: 'Espresso',
    rate: 4.8,
    review: 20,
    description:
        'A smooth coffee crafted with a double shot of espresso and finely textured micro-foamed milk. Its velvety texture and balanced coffee-to-milk ratio make it creamier than a latte yet less foamy than a cappuccino, offering a rich and satisfying coffee experience.',
    price: 3.53,
  ),
  Coffee(
    image: 'images/coffee2.png',
    name: 'Mocha Fusi',
    type: 'Ice/Hot',
    rate: 4.8,
    review: 170,
    description:
        'A creative twist on the classic mocha, blending espresso, milk, and chocolate with unique fusion flavors or toppings. It’s a versatile beverage that often incorporates ingredients like caramel, nuts, or whipped cream, offering a customized and indulgent coffee treat.',
    price: 8.53,
  ),
  Coffee(
    image: 'images/coffee1.png',
    name: 'Irish Coffee',
    type: 'Popular',
    rate: 4.8,
    review: 200,
    description:
        'A warm, indulgent drink combining hot coffee, Irish whiskey, sugar, and a topping of lightly whipped cream. This classic cocktail is both a dessert and a drink, perfect for cozy evenings or special occasions, delivering a blend of bold coffee and smooth whiskey flavors.',
    price: 5.53,
  ),
  Coffee(
    image: 'images/coffee5.png',
    name: 'Affogato',
    type: 'Creamy',
    rate: 4.8,
    review: 100,
    description:
        'A delightful Italian dessert-coffee hybrid, the affogato consists of a scoop of creamy vanilla gelato or ice cream “drowned” with a shot of hot espresso. The contrast of hot and cold creates a rich, velvety treat that’s perfect as a dessert or a sweet pick-me-up.',
    price: 5.53,
  ),
];

final machiato = [
  Coffee(
    image: 'images/macchiato/macchiato.png',
    name: 'Affogato',
    type: 'Machiato',
    rate: 4.4,
    review: 180,
    description:
        'In Italian, the term "macchiato" translates as "marked" or "stained", meaning a stained or marked coffee. The macchiato is an espresso coffee drink, topped with a small amount of foamed or steamed milk to allow the taste of the espresso to still shine through.',
    price: 7.30,
  ),
];
final latte = [
  Coffee(
    image: 'images/coffee1.png',
    name: 'Irish Coffee',
    type: 'Popular',
    rate: 4.8,
    review: 200,
    description:
        'A warm, indulgent drink combining hot coffee, Irish whiskey, sugar, and a topping of lightly whipped cream. This classic cocktail is both a dessert and a drink, perfect for cozy evenings or special occasions, delivering a blend of bold coffee and smooth whiskey flavors.',
    price: 5.53,
  ),
];
final amerciano = [
  Coffee(
    image: 'images/amerciano/americano1.png',
    name: 'Flat White',
    type: 'Amerciano',
    rate: 4.8,
    review: 20,
    description:
        'coffee drink prepared by diluting an espresso with hot water, giving it a similar strength to,but different flavor traditionally brewed coffee. Its strength varies with the number of shots of espresso and amount of water added. ',
    price: 3.53,
  ),
];
final cappuccino = [
  Coffee(
    image: 'images/cappuccino/cappucino.png',
    name: 'Irish Coffee',
    type: 'Without Milk',
    rate: 4.8,
    review: 200,
    description:
        'An espresso-based coffee drink that originated in Italy and is prepared with steamed milk foam. Variations of the drink involve the use of cream instead of milk,  using non-dairy milk substitutes and flavoring with  cinnamon or chocolate powder.',
    price: 15.0,
  ),
  Coffee(
    image: 'images/cappuccino/cappucino2.png',
    name: 'Cappuccino',
    type: 'Popular',
    rate: 4.8,
    review: 200,
    description:
        'An espresso-based coffee drink that originated in Italy and is prepared with steamed milk foam. Variations of the drink involve the use of cream instead of milk,  using non-dairy milk substitutes and flavoring with  cinnamon or chocolate powder.',
    price: 15.0,
  ),
];
final coffeeCategories = [
  'All Coffee',
  'Machiato',
  'Latte',
  'Americano',
  'Cappuccino',
];
