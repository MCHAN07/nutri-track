import '../models/food_item.dart';
import 'package:flutter/material.dart';

enum FoodCategory {
  all,
  food,
  drink,
  snack,
  fruit,
  dessert,
  bakery,
  fastFood,
  healthy,
  other,
}

extension FoodCategoryX on FoodCategory {
  String get label {
    switch (this) {
      case FoodCategory.all:
        return 'Semua';
      case FoodCategory.food:
        return 'Makanan';
      case FoodCategory.drink:
        return 'Minuman';
      case FoodCategory.snack:
        return 'Snack';
      case FoodCategory.fruit:
        return 'Buah';
      case FoodCategory.dessert:
        return 'Dessert';
      case FoodCategory.bakery:
        return 'Roti & Bakery';
      case FoodCategory.fastFood:
        return 'Fast Food';
      case FoodCategory.healthy:
        return 'Sehat';
      case FoodCategory.other:
        return 'Lainnya';
    }
  }

  IconData get icon {
    switch (this) {
      case FoodCategory.all:
        return Icons.grid_view_rounded;
      case FoodCategory.food:
        return Icons.restaurant_rounded;
      case FoodCategory.drink:
        return Icons.local_drink_rounded;
      case FoodCategory.snack:
        return Icons.cookie_rounded;
      case FoodCategory.fruit:
        return Icons.apple_rounded;
      case FoodCategory.dessert:
        return Icons.icecream_rounded;
      case FoodCategory.bakery:
        return Icons.bakery_dining_rounded;
      case FoodCategory.fastFood:
        return Icons.fastfood_rounded;
      case FoodCategory.healthy:
        return Icons.eco_rounded;
      case FoodCategory.other:
        return Icons.category_rounded;
    }
  }
}

class IndonesianFoods {
  static const List<FoodItem> catalog = [
    // ─── NASI & MAKAN BERAT INDONESIA ───────────────────────────────────────
    FoodItem(name: 'Nasi putih', unit: '1 centong', caloriesPerUnit: 130),
    FoodItem(name: 'Nasi putih', unit: '1 cup', caloriesPerUnit: 205),
    FoodItem(name: 'Nasi putih', unit: '1 piring kecil', caloriesPerUnit: 270),
    FoodItem(name: 'Nasi goreng', unit: '1 piring', caloriesPerUnit: 410),
    FoodItem(name: 'Nasi uduk', unit: '1 porsi', caloriesPerUnit: 360),
    FoodItem(name: 'Nasi kuning', unit: '1 porsi', caloriesPerUnit: 350),
    FoodItem(name: 'Nasi padang', unit: '1 porsi lengkap', caloriesPerUnit: 700),
    FoodItem(name: 'Nasi pecel', unit: '1 porsi', caloriesPerUnit: 380),
    FoodItem(name: 'Nasi bakar', unit: '1 porsi', caloriesPerUnit: 390),
    FoodItem(name: 'Nasi liwet', unit: '1 porsi', caloriesPerUnit: 400),
    FoodItem(name: 'Nasi campur Bali', unit: '1 porsi', caloriesPerUnit: 520),

    // ─── MIE & PASTA INDONESIA ───────────────────────────────────────────────
    FoodItem(name: 'Mie instan', unit: '1 bungkus', caloriesPerUnit: 380),
    FoodItem(name: 'Mie goreng', unit: '1 porsi', caloriesPerUnit: 390),
    FoodItem(name: 'Bihun goreng', unit: '1 porsi', caloriesPerUnit: 300),
    FoodItem(name: 'Kwetiau goreng', unit: '1 porsi', caloriesPerUnit: 420),
    FoodItem(name: 'Bakmi ayam', unit: '1 mangkuk', caloriesPerUnit: 350),
    FoodItem(name: 'Mie ayam bakso', unit: '1 mangkuk', caloriesPerUnit: 400),
    FoodItem(name: 'Laksa', unit: '1 mangkuk', caloriesPerUnit: 430),

    // ─── SOTO, SUP & BERKUAH ─────────────────────────────────────────────────
    FoodItem(name: 'Soto ayam', unit: '1 mangkuk', caloriesPerUnit: 220),
    FoodItem(name: 'Soto betawi', unit: '1 mangkuk', caloriesPerUnit: 350),
    FoodItem(name: 'Soto lamongan', unit: '1 mangkuk', caloriesPerUnit: 280),
    FoodItem(name: 'Bakso', unit: '1 mangkuk', caloriesPerUnit: 250),
    FoodItem(name: 'Bakso urat', unit: '1 mangkuk', caloriesPerUnit: 290),
    FoodItem(name: 'Lontong sayur', unit: '1 porsi', caloriesPerUnit: 330),
    FoodItem(name: 'Rawon', unit: '1 mangkuk', caloriesPerUnit: 310),
    FoodItem(name: 'Gulai kambing', unit: '1 mangkuk', caloriesPerUnit: 380),
    FoodItem(name: 'Opor ayam', unit: '1 porsi', caloriesPerUnit: 320),
    FoodItem(name: 'Sayur asem', unit: '1 mangkuk', caloriesPerUnit: 80),

    // ─── LAUK PAUK INDONESIA ─────────────────────────────────────────────────
    FoodItem(name: 'Rendang sapi', unit: '1 potong sedang', caloriesPerUnit: 290),
    FoodItem(name: 'Ayam goreng dada', unit: '1 potong', caloriesPerUnit: 280),
    FoodItem(name: 'Ayam goreng paha', unit: '1 potong', caloriesPerUnit: 240),
    FoodItem(name: 'Ayam bakar dada', unit: '1 potong', caloriesPerUnit: 230),
    FoodItem(name: 'Ayam bakar paha', unit: '1 potong', caloriesPerUnit: 200),
    FoodItem(name: 'Ayam geprek', unit: '1 porsi', caloriesPerUnit: 430),
    FoodItem(name: 'Telur ayam rebus', unit: '1 butir', caloriesPerUnit: 78),
    FoodItem(name: 'Telur ayam goreng', unit: '1 butir', caloriesPerUnit: 90),
    FoodItem(name: 'Telur dadar', unit: '1 lembar', caloriesPerUnit: 110),
    FoodItem(name: 'Tempe goreng', unit: '1 potong', caloriesPerUnit: 95),
    FoodItem(name: 'Tempe bacem', unit: '1 potong', caloriesPerUnit: 120),
    FoodItem(name: 'Tempe mendoan', unit: '1 potong besar', caloriesPerUnit: 150),
    FoodItem(name: 'Tahu goreng', unit: '1 potong', caloriesPerUnit: 70),
    FoodItem(name: 'Tahu isi', unit: '1 buah', caloriesPerUnit: 150),
    FoodItem(name: 'Tahu bacem', unit: '1 potong', caloriesPerUnit: 100),
    FoodItem(name: 'Ikan goreng', unit: '1 ekor sedang', caloriesPerUnit: 200),
    FoodItem(name: 'Ikan bakar', unit: '1 ekor sedang', caloriesPerUnit: 180),
    FoodItem(name: 'Udang goreng tepung', unit: '3 ekor', caloriesPerUnit: 200),
    FoodItem(name: 'Capcay', unit: '1 porsi', caloriesPerUnit: 180),
    FoodItem(name: 'Tumis kangkung', unit: '1 porsi', caloriesPerUnit: 120),
    FoodItem(name: 'Sambal goreng kentang', unit: '1 sdm', caloriesPerUnit: 45),

    // ─── JAJANAN & STREET FOOD ───────────────────────────────────────────────
    FoodItem(name: 'Gado-gado', unit: '1 porsi', caloriesPerUnit: 320),
    FoodItem(name: 'Ketoprak', unit: '1 porsi', caloriesPerUnit: 350),
    FoodItem(name: 'Sate ayam', unit: '1 tusuk', caloriesPerUnit: 45),
    FoodItem(name: 'Sate kambing', unit: '1 tusuk', caloriesPerUnit: 55),
    FoodItem(name: 'Sate padang', unit: '1 porsi', caloriesPerUnit: 450),
    FoodItem(name: 'Martabak telur', unit: '1 potong', caloriesPerUnit: 180),
    FoodItem(name: 'Martabak manis', unit: '1 potong', caloriesPerUnit: 220),
    FoodItem(name: 'Pempek kapal selam', unit: '1 buah', caloriesPerUnit: 260),
    FoodItem(name: 'Siomay', unit: '1 porsi', caloriesPerUnit: 250),
    FoodItem(name: 'Cilok', unit: '1 porsi kecil', caloriesPerUnit: 150),
    FoodItem(name: 'Kerupuk', unit: '1 genggam', caloriesPerUnit: 120),
    FoodItem(name: 'Bubur ayam', unit: '1 porsi', caloriesPerUnit: 250),
    FoodItem(name: 'Batagor', unit: '1 porsi', caloriesPerUnit: 280),
    FoodItem(name: 'Tahu bulat goreng', unit: '5 buah', caloriesPerUnit: 140),
    FoodItem(name: 'Gorengan tempe', unit: '1 biji', caloriesPerUnit: 80),
    FoodItem(name: 'Gorengan pisang', unit: '1 biji', caloriesPerUnit: 120),
    FoodItem(name: 'Lumpia goreng', unit: '1 buah', caloriesPerUnit: 130),
    FoodItem(name: 'Risoles', unit: '1 buah', caloriesPerUnit: 140),
    FoodItem(name: 'Pastel', unit: '1 buah', caloriesPerUnit: 160),
    FoodItem(name: 'Onde-onde', unit: '1 buah', caloriesPerUnit: 100),
    FoodItem(name: 'Klepon', unit: '1 buah', caloriesPerUnit: 55),

    // ─── KENTANG & KARBOHIDRAT LAIN ──────────────────────────────────────────
    FoodItem(name: 'Kentang goreng', unit: '1 porsi sedang', caloriesPerUnit: 300),
    FoodItem(name: 'Ubi rebus', unit: '1 buah sedang', caloriesPerUnit: 120),
    FoodItem(name: 'Singkong rebus', unit: '1 potong besar', caloriesPerUnit: 160),
    FoodItem(name: 'Jagung rebus', unit: '1 tongkol', caloriesPerUnit: 140),

    // ─── KFC ────────────────────────────────────────────────────────────────
    FoodItem(name: 'KFC Ayam Original', unit: '1 potong paha', caloriesPerUnit: 290),
    FoodItem(name: 'KFC Ayam Original', unit: '1 potong dada', caloriesPerUnit: 320),
    FoodItem(name: 'KFC Ayam Crispy', unit: '1 potong', caloriesPerUnit: 340),
    FoodItem(name: 'KFC Burger Zinger', unit: '1 buah', caloriesPerUnit: 490),
    FoodItem(name: 'KFC Burger Original', unit: '1 buah', caloriesPerUnit: 400),
    FoodItem(name: 'KFC Twister', unit: '1 buah', caloriesPerUnit: 530),
    FoodItem(name: 'KFC French Fries', unit: '1 regular', caloriesPerUnit: 310),
    FoodItem(name: 'KFC French Fries', unit: '1 large', caloriesPerUnit: 440),
    FoodItem(name: 'KFC Coleslaw', unit: '1 cup', caloriesPerUnit: 150),
    FoodItem(name: 'KFC Nasi', unit: '1 porsi', caloriesPerUnit: 180),
    FoodItem(name: 'KFC Corn', unit: '1 tongkol', caloriesPerUnit: 140),
    FoodItem(name: 'KFC Cheezy Wedges', unit: '1 porsi', caloriesPerUnit: 380),
    FoodItem(name: 'KFC Mashed Potato', unit: '1 cup', caloriesPerUnit: 130),
    FoodItem(name: 'KFC Nuggets', unit: '5 buah', caloriesPerUnit: 250),
    FoodItem(name: 'KFC Hot Wings', unit: '2 buah', caloriesPerUnit: 220),

    // ─── McDONALD'S ──────────────────────────────────────────────────────────
    FoodItem(name: 'McD Big Mac', unit: '1 buah', caloriesPerUnit: 550),
    FoodItem(name: 'McD McChicken', unit: '1 buah', caloriesPerUnit: 400),
    FoodItem(name: 'McD Cheeseburger', unit: '1 buah', caloriesPerUnit: 300),
    FoodItem(name: 'McD Double Cheeseburger', unit: '1 buah', caloriesPerUnit: 450),
    FoodItem(name: 'McD Quarter Pounder', unit: '1 buah', caloriesPerUnit: 520),
    FoodItem(name: 'McD McSpicy', unit: '1 buah', caloriesPerUnit: 480),
    FoodItem(name: 'McD Crispy Chicken Burger', unit: '1 buah', caloriesPerUnit: 460),
    FoodItem(name: 'McD French Fries', unit: '1 small', caloriesPerUnit: 230),
    FoodItem(name: 'McD French Fries', unit: '1 medium', caloriesPerUnit: 320),
    FoodItem(name: 'McD French Fries', unit: '1 large', caloriesPerUnit: 490),
    FoodItem(name: 'McD Chicken McNuggets', unit: '6 buah', caloriesPerUnit: 270),
    FoodItem(name: 'McD Chicken McNuggets', unit: '9 buah', caloriesPerUnit: 400),
    FoodItem(name: 'McD Hash Brown', unit: '1 buah', caloriesPerUnit: 150),
    FoodItem(name: 'McD Egg McMuffin', unit: '1 buah', caloriesPerUnit: 310),
    FoodItem(name: 'McD Sausage McMuffin', unit: '1 buah', caloriesPerUnit: 400),
    FoodItem(name: 'McD Pancake', unit: '3 lembar', caloriesPerUnit: 350),
    FoodItem(name: 'McD Apple Pie', unit: '1 buah', caloriesPerUnit: 250),
    FoodItem(name: 'McD McFlurry Oreo', unit: '1 cup', caloriesPerUnit: 340),
    FoodItem(name: 'McD Sundae', unit: '1 cup', caloriesPerUnit: 280),
    FoodItem(name: 'McD Cone Ice Cream', unit: '1 buah', caloriesPerUnit: 170),
    FoodItem(name: 'McD Nasi McD', unit: '1 porsi', caloriesPerUnit: 200),

    // ─── PIZZA ───────────────────────────────────────────────────────────────
    FoodItem(name: 'Pizza Hut Margherita', unit: '1 slice', caloriesPerUnit: 250),
    FoodItem(name: 'Pizza Hut Pepperoni', unit: '1 slice', caloriesPerUnit: 300),
    FoodItem(name: 'Pizza Hut BBQ Chicken', unit: '1 slice', caloriesPerUnit: 290),
    FoodItem(name: 'Domino\'s Cheese Pizza', unit: '1 slice', caloriesPerUnit: 240),
    FoodItem(name: 'Domino\'s Meat Lover', unit: '1 slice', caloriesPerUnit: 360),
    FoodItem(name: 'Pizza Garlic Bread', unit: '1 potong', caloriesPerUnit: 180),

    // ─── WESTERN FOOD ────────────────────────────────────────────────────────
    FoodItem(name: 'Burger daging sapi', unit: '1 buah', caloriesPerUnit: 500),
    FoodItem(name: 'Hot dog', unit: '1 buah', caloriesPerUnit: 290),
    FoodItem(name: 'Sandwich tuna', unit: '1 buah', caloriesPerUnit: 350),
    FoodItem(name: 'Sandwich ayam', unit: '1 buah', caloriesPerUnit: 380),
    FoodItem(name: 'Club sandwich', unit: '1 buah', caloriesPerUnit: 490),
    FoodItem(name: 'Steak daging sapi', unit: '150g', caloriesPerUnit: 340),
    FoodItem(name: 'Steak ayam', unit: '150g', caloriesPerUnit: 260),
    FoodItem(name: 'Pasta spaghetti bolognese', unit: '1 porsi', caloriesPerUnit: 500),
    FoodItem(name: 'Pasta carbonara', unit: '1 porsi', caloriesPerUnit: 580),
    FoodItem(name: 'Pasta aglio olio', unit: '1 porsi', caloriesPerUnit: 430),
    FoodItem(name: 'Lasagna', unit: '1 potong', caloriesPerUnit: 370),
    FoodItem(name: 'Macaroni & cheese', unit: '1 cup', caloriesPerUnit: 310),
    FoodItem(name: 'Fried chicken western', unit: '1 potong dada', caloriesPerUnit: 330),
    FoodItem(name: 'Fish & chips', unit: '1 porsi', caloriesPerUnit: 600),
    FoodItem(name: 'Caesar salad', unit: '1 porsi', caloriesPerUnit: 280),
    FoodItem(name: 'Chicken Caesar salad', unit: '1 porsi', caloriesPerUnit: 380),
    FoodItem(name: 'Greek salad', unit: '1 porsi', caloriesPerUnit: 200),
    FoodItem(name: 'Pancake', unit: '1 lembar', caloriesPerUnit: 90),
    FoodItem(name: 'Waffle', unit: '1 buah', caloriesPerUnit: 220),
    FoodItem(name: 'French toast', unit: '1 lembar', caloriesPerUnit: 150),
    FoodItem(name: 'Omelette', unit: '2 telur', caloriesPerUnit: 200),
    FoodItem(name: 'Scrambled eggs', unit: '2 telur', caloriesPerUnit: 180),
    FoodItem(name: 'Bacon', unit: '2 lembar', caloriesPerUnit: 90),
    FoodItem(name: 'Sausage beef', unit: '1 buah', caloriesPerUnit: 180),
    FoodItem(name: 'Chicken wings buffalo', unit: '6 buah', caloriesPerUnit: 430),
    FoodItem(name: 'Onion rings', unit: '1 porsi', caloriesPerUnit: 300),
    FoodItem(name: 'Nachos dengan keju', unit: '1 porsi', caloriesPerUnit: 480),

    // ─── ROTI & BAKERY ───────────────────────────────────────────────────────
    FoodItem(name: 'Roti tawar', unit: '1 lembar', caloriesPerUnit: 75),
    FoodItem(name: 'Roti bakar', unit: '1 porsi', caloriesPerUnit: 280),
    FoodItem(name: 'Croissant', unit: '1 buah', caloriesPerUnit: 230),
    FoodItem(name: 'Donat plain', unit: '1 buah', caloriesPerUnit: 250),
    FoodItem(name: 'Donat glazed', unit: '1 buah', caloriesPerUnit: 290),
    FoodItem(name: 'Donat coklat', unit: '1 buah', caloriesPerUnit: 310),
    FoodItem(name: 'Bagel plain', unit: '1 buah', caloriesPerUnit: 270),
    FoodItem(name: 'Muffin coklat', unit: '1 buah', caloriesPerUnit: 350),
    FoodItem(name: 'Roti isi keju', unit: '1 buah', caloriesPerUnit: 220),
    FoodItem(name: 'Roti isi coklat', unit: '1 buah', caloriesPerUnit: 240),
    FoodItem(name: 'Roti isi kacang', unit: '1 buah', caloriesPerUnit: 260),
    FoodItem(name: 'Biskuit', unit: '1 keping', caloriesPerUnit: 50),
    FoodItem(name: 'Biskuit Oreo', unit: '3 keping', caloriesPerUnit: 160),
    FoodItem(name: 'Biskuit Roma', unit: '1 keping', caloriesPerUnit: 45),
    FoodItem(name: 'Wafer coklat', unit: '1 batang', caloriesPerUnit: 130),

    // ─── SNACK & CEMILAN ─────────────────────────────────────────────────────
    FoodItem(name: 'Keripik kentang Lays', unit: '1 bungkus kecil', caloriesPerUnit: 150),
    FoodItem(name: 'Chitato', unit: '1 bungkus kecil', caloriesPerUnit: 140),
    FoodItem(name: 'Pringles', unit: '10 keping', caloriesPerUnit: 150),
    FoodItem(name: 'Chiki', unit: '1 bungkus', caloriesPerUnit: 110),
    FoodItem(name: 'Indomie goreng kering', unit: '1 bungkus kecil', caloriesPerUnit: 160),
    FoodItem(name: 'Popcorn plain', unit: '1 mangkuk', caloriesPerUnit: 110),
    FoodItem(name: 'Popcorn karamel', unit: '1 mangkuk', caloriesPerUnit: 180),
    FoodItem(name: 'Coklat batangan', unit: '1 batang (40g)', caloriesPerUnit: 210),
    FoodItem(name: 'KitKat', unit: '2 finger', caloriesPerUnit: 200),
    FoodItem(name: 'Snickers', unit: '1 batang', caloriesPerUnit: 250),
    FoodItem(name: 'Permen coklat M&M', unit: '1 bungkus kecil', caloriesPerUnit: 240),
    FoodItem(name: 'Kacang goreng', unit: '1 genggam', caloriesPerUnit: 170),
    FoodItem(name: 'Kacang bawang', unit: '1 genggam', caloriesPerUnit: 160),
    FoodItem(name: 'Edamame', unit: '1 cup', caloriesPerUnit: 120),
    FoodItem(name: 'Yogurt plain', unit: '1 cup', caloriesPerUnit: 150),
    FoodItem(name: 'Yogurt berasa', unit: '1 cup', caloriesPerUnit: 200),

    // ─── DESSERT & ES ────────────────────────────────────────────────────────
    FoodItem(name: 'Es krim', unit: '1 scoop', caloriesPerUnit: 130),
    FoodItem(name: 'Es krim vanilla', unit: '1 scoop', caloriesPerUnit: 135),
    FoodItem(name: 'Es krim coklat', unit: '1 scoop', caloriesPerUnit: 145),
    FoodItem(name: 'Gelato', unit: '1 scoop', caloriesPerUnit: 160),
    FoodItem(name: 'Es campur', unit: '1 porsi', caloriesPerUnit: 280),
    FoodItem(name: 'Es cendol', unit: '1 gelas', caloriesPerUnit: 230),
    FoodItem(name: 'Cheesecake', unit: '1 potong', caloriesPerUnit: 400),
    FoodItem(name: 'Brownies coklat', unit: '1 potong', caloriesPerUnit: 310),
    FoodItem(name: 'Kue bolu', unit: '1 potong', caloriesPerUnit: 250),
    FoodItem(name: 'Tiramisu', unit: '1 porsi', caloriesPerUnit: 370),
    FoodItem(name: 'Pudding coklat', unit: '1 cup', caloriesPerUnit: 200),
    FoodItem(name: 'Kolak pisang', unit: '1 mangkuk', caloriesPerUnit: 260),

    // ─── BUAH-BUAHAN ─────────────────────────────────────────────────────────
    FoodItem(name: 'Pisang', unit: '1 buah sedang', caloriesPerUnit: 105),
    FoodItem(name: 'Apel', unit: '1 buah sedang', caloriesPerUnit: 95),
    FoodItem(name: 'Jeruk', unit: '1 buah sedang', caloriesPerUnit: 62),
    FoodItem(name: 'Pepaya', unit: '1 potong sedang', caloriesPerUnit: 55),
    FoodItem(name: 'Semangka', unit: '1 potong', caloriesPerUnit: 46),
    FoodItem(name: 'Alpukat', unit: '1 buah kecil', caloriesPerUnit: 240),
    FoodItem(name: 'Mangga', unit: '1 buah sedang', caloriesPerUnit: 200),
    FoodItem(name: 'Anggur', unit: '1 genggam (15 butir)', caloriesPerUnit: 90),
    FoodItem(name: 'Strawberry', unit: '10 buah', caloriesPerUnit: 50),
    FoodItem(name: 'Melon', unit: '1 potong', caloriesPerUnit: 60),
    FoodItem(name: 'Nanas', unit: '1 potong sedang', caloriesPerUnit: 50),
    FoodItem(name: 'Durian', unit: '1 biji besar', caloriesPerUnit: 170),
    FoodItem(name: 'Rambutan', unit: '5 buah', caloriesPerUnit: 75),
    FoodItem(name: 'Salak', unit: '1 buah', caloriesPerUnit: 80),

    // ─── MINUMAN KEMASAN & BOTOL ──────────────────────────────────────────────
    FoodItem(name: 'Aqua', unit: '1 botol 600ml', caloriesPerUnit: 0),
    FoodItem(name: 'Aqua', unit: '1 gelas 240ml', caloriesPerUnit: 0),
    FoodItem(name: 'Le Minerale', unit: '1 botol 600ml', caloriesPerUnit: 0),
    FoodItem(name: 'Pocari Sweat', unit: '1 botol 500ml', caloriesPerUnit: 130),
    FoodItem(name: 'Pocari Sweat', unit: '1 kaleng 330ml', caloriesPerUnit: 85),
    FoodItem(name: 'Gatorade', unit: '1 botol 500ml', caloriesPerUnit: 140),
    FoodItem(name: 'Mizone', unit: '1 botol 500ml', caloriesPerUnit: 60),
    FoodItem(name: 'Hydro Coco', unit: '1 botol 500ml', caloriesPerUnit: 100),
    FoodItem(name: 'Coca-Cola', unit: '1 kaleng 330ml', caloriesPerUnit: 140),
    FoodItem(name: 'Coca-Cola', unit: '1 botol 600ml', caloriesPerUnit: 260),
    FoodItem(name: 'Coca-Cola Zero', unit: '1 kaleng 330ml', caloriesPerUnit: 1),
    FoodItem(name: 'Pepsi', unit: '1 kaleng 330ml', caloriesPerUnit: 150),
    FoodItem(name: 'Sprite', unit: '1 kaleng 330ml', caloriesPerUnit: 140),
    FoodItem(name: 'Fanta Strawberry', unit: '1 kaleng 330ml', caloriesPerUnit: 150),
    FoodItem(name: '7Up', unit: '1 kaleng 330ml', caloriesPerUnit: 140),
    FoodItem(name: 'Teh Botol Sosro', unit: '1 botol 450ml', caloriesPerUnit: 190),
    FoodItem(name: 'Teh Botol Sosro', unit: '1 kotak 200ml', caloriesPerUnit: 80),
    FoodItem(name: 'Teh Pucuk Harum', unit: '1 botol 350ml', caloriesPerUnit: 120),
    FoodItem(name: 'Fruit Tea', unit: '1 botol 350ml', caloriesPerUnit: 150),
    FoodItem(name: 'Frestea', unit: '1 botol 350ml', caloriesPerUnit: 130),
    FoodItem(name: 'Nu Green Tea', unit: '1 botol 450ml', caloriesPerUnit: 120),
    FoodItem(name: 'Oronamin C', unit: '1 botol 120ml', caloriesPerUnit: 60),
    FoodItem(name: 'Kratingdaeng', unit: '1 kaleng 250ml', caloriesPerUnit: 112),
    FoodItem(name: 'Red Bull', unit: '1 kaleng 250ml', caloriesPerUnit: 110),
    FoodItem(name: 'M-150', unit: '1 botol 150ml', caloriesPerUnit: 70),
    FoodItem(name: 'Extra Joss', unit: '1 sachet', caloriesPerUnit: 30),
    FoodItem(name: 'Pulpy Orange', unit: '1 botol 350ml', caloriesPerUnit: 155),
    FoodItem(name: 'Minute Maid Pulpy', unit: '1 botol 350ml', caloriesPerUnit: 155),
    FoodItem(name: 'Jus Buavita Mangga', unit: '1 kotak 250ml', caloriesPerUnit: 140),
    FoodItem(name: 'Jus Buavita Jeruk', unit: '1 kotak 250ml', caloriesPerUnit: 120),
    FoodItem(name: 'Cimory Yogurt Drink', unit: '1 botol 250ml', caloriesPerUnit: 180),

    // ─── MILO, SUSU & COKLAT ─────────────────────────────────────────────────
    FoodItem(name: 'Milo panas', unit: '1 gelas', caloriesPerUnit: 170),
    FoodItem(name: 'Milo dingin', unit: '1 gelas', caloriesPerUnit: 200),
    FoodItem(name: 'Milo sachet', unit: '1 sachet (36g)', caloriesPerUnit: 140),
    FoodItem(name: 'Milo UHT', unit: '1 kotak 200ml', caloriesPerUnit: 160),
    FoodItem(name: 'Milo UHT', unit: '1 kotak 180ml', caloriesPerUnit: 140),
    FoodItem(name: 'Ovaltine', unit: '1 gelas', caloriesPerUnit: 160),
    FoodItem(name: 'Susu Indomilk', unit: '1 kotak 200ml', caloriesPerUnit: 120),
    FoodItem(name: 'Susu Ultramilk full cream', unit: '1 kotak 200ml', caloriesPerUnit: 130),
    FoodItem(name: 'Susu Ultramilk low fat', unit: '1 kotak 200ml', caloriesPerUnit: 100),
    FoodItem(name: 'Susu Frisian Flag', unit: '1 kotak 200ml', caloriesPerUnit: 125),
    FoodItem(name: 'Susu Bear Brand', unit: '1 kaleng 189ml', caloriesPerUnit: 130),
    FoodItem(name: 'Susu coklat', unit: '1 gelas', caloriesPerUnit: 190),
    FoodItem(name: 'Susu UHT', unit: '1 gelas', caloriesPerUnit: 120),
    FoodItem(name: 'Susu kental manis', unit: '1 sdm', caloriesPerUnit: 60),
    FoodItem(name: 'Susu kedelai', unit: '1 gelas', caloriesPerUnit: 110),
    FoodItem(name: 'Yakult', unit: '1 botol 65ml', caloriesPerUnit: 50),
    FoodItem(name: 'Cimory fresh milk', unit: '1 botol 250ml', caloriesPerUnit: 165),

    // ─── KOPI ─────────────────────────────────────────────────────────────────
    FoodItem(name: 'Kopi susu', unit: '1 gelas', caloriesPerUnit: 140),
    FoodItem(name: 'Kopi hitam tanpa gula', unit: '1 gelas', caloriesPerUnit: 5),
    FoodItem(name: 'Kopi hitam dengan gula', unit: '1 gelas', caloriesPerUnit: 45),
    FoodItem(name: 'Cappuccino', unit: '1 gelas', caloriesPerUnit: 130),
    FoodItem(name: 'Latte', unit: '1 gelas', caloriesPerUnit: 190),
    FoodItem(name: 'Es kopi susu kekinian', unit: '1 gelas besar', caloriesPerUnit: 280),
    FoodItem(name: 'Kopi Nescafe 3in1', unit: '1 sachet', caloriesPerUnit: 70),
    FoodItem(name: 'Kopi Good Day', unit: '1 sachet', caloriesPerUnit: 75),
    FoodItem(name: 'Kapal Api kopi instan', unit: '1 sachet', caloriesPerUnit: 65),
    FoodItem(name: 'Kopi Starbucks Latte', unit: '1 tall', caloriesPerUnit: 190),
    FoodItem(name: 'Kopi Starbucks Frappuccino', unit: '1 tall', caloriesPerUnit: 300),
    FoodItem(name: 'Americano', unit: '1 gelas', caloriesPerUnit: 15),
    FoodItem(name: 'Espresso', unit: '1 shot', caloriesPerUnit: 10),
    FoodItem(name: 'Flat white', unit: '1 gelas', caloriesPerUnit: 150),

    // ─── TEH & HERBAL ────────────────────────────────────────────────────────
    FoodItem(name: 'Teh manis', unit: '1 gelas', caloriesPerUnit: 90),
    FoodItem(name: 'Es teh manis', unit: '1 gelas', caloriesPerUnit: 100),
    FoodItem(name: 'Teh tawar', unit: '1 gelas', caloriesPerUnit: 2),
    FoodItem(name: 'Teh hijau', unit: '1 gelas', caloriesPerUnit: 5),
    FoodItem(name: 'Teh chamomile', unit: '1 gelas', caloriesPerUnit: 2),
    FoodItem(name: 'Teh susu', unit: '1 gelas', caloriesPerUnit: 150),
    FoodItem(name: 'Thai tea', unit: '1 gelas', caloriesPerUnit: 260),
    FoodItem(name: 'Boba milk tea', unit: '1 gelas', caloriesPerUnit: 350),
    FoodItem(name: 'Boba brown sugar', unit: '1 gelas', caloriesPerUnit: 380),
    FoodItem(name: 'Teh jahe', unit: '1 gelas', caloriesPerUnit: 30),
    FoodItem(name: 'Wedang jahe', unit: '1 gelas', caloriesPerUnit: 80),
    FoodItem(name: 'Jamu kunyit asam', unit: '1 gelas', caloriesPerUnit: 70),

    // ─── JUS & MINUMAN BUAH ──────────────────────────────────────────────────
    FoodItem(name: 'Jus jeruk segar', unit: '1 gelas', caloriesPerUnit: 110),
    FoodItem(name: 'Jus mangga', unit: '1 gelas', caloriesPerUnit: 180),
    FoodItem(name: 'Jus alpukat', unit: '1 gelas', caloriesPerUnit: 300),
    FoodItem(name: 'Jus semangka', unit: '1 gelas', caloriesPerUnit: 80),
    FoodItem(name: 'Jus tomat', unit: '1 gelas', caloriesPerUnit: 70),
    FoodItem(name: 'Jus apel', unit: '1 gelas', caloriesPerUnit: 120),
    FoodItem(name: 'Jus strawberry', unit: '1 gelas', caloriesPerUnit: 130),
    FoodItem(name: 'Smoothie pisang coklat', unit: '1 gelas', caloriesPerUnit: 320),
    FoodItem(name: 'Minuman lemon', unit: '1 gelas', caloriesPerUnit: 60),

    // ─── AIR PUTIH ───────────────────────────────────────────────────────────
    FoodItem(name: 'Air putih', unit: '1 gelas', caloriesPerUnit: 0),
    FoodItem(name: 'Air putih', unit: '1 botol 600ml', caloriesPerUnit: 0),
    FoodItem(name: 'Air sparkling', unit: '1 kaleng 330ml', caloriesPerUnit: 0),
  ];

  static FoodCategory categoryOf(FoodItem item) {
    final text = item.displayName.toLowerCase();

    bool hasAny(List<String> keywords) => keywords.any(text.contains);

    if (hasAny([
      'aqua',
      'air putih',
      'air sparkling',
      'le minerale',
      'pocari',
      'gatorade',
      'mizone',
      'hydro coco',
      'coca-cola',
      'coca cola',
      'pepsi',
      'sprite',
      'fanta',
      '7up',
      'teh botol',
      'teh pucuk',
      'fruit tea',
      'frestea',
      'nu green tea',
      'oronamin',
      'kratingdaeng',
      'red bull',
      'm-150',
      'extra joss',
      'pulpy',
      'minute maid',
      'buavita',
      'cimory yogurt drink',
      'milo',
      'ovaltine',
      'susu',
      'yakult',
      'kopi',
      'latte',
      'cappuccino',
      'americano',
      'espresso',
      'flat white',
      'thai tea',
      'boba',
      'teh manis',
      'teh tawar',
      'teh hijau',
      'wedang',
      'jamu',
      'jus',
      'smoothie',
      'minuman',
    ])) {
      return FoodCategory.drink;
    }

    if (hasAny([
      'pisang',
      'apel',
      'jeruk',
      'pepaya',
      'semangka',
      'alpukat',
      'mangga',
      'anggur',
      'strawberry',
      'melon',
      'nanas',
      'durian',
      'rambutan',
      'salak',
    ])) {
      return FoodCategory.fruit;
    }

    if (hasAny([
      'es krim',
      'gelato',
      'es campur',
      'es cendol',
      'cheesecake',
      'brownies',
      'kue bolu',
      'tiramisu',
      'pudding',
      'kolak',
      'martabak manis',
      'mcflurry',
      'sundae',
      'apple pie',
      'dessert',
    ])) {
      return FoodCategory.dessert;
    }

    if (hasAny([
      'roti',
      'donat',
      'croissant',
      'bagel',
      'muffin',
      'biskuit',
      'wafer',
      'pancake',
      'waffle',
      'toast',
      'french toast',
    ])) {
      return FoodCategory.bakery;
    }

    if (hasAny([
      'kfc',
      'mcd',
      'pizza hut',
      'domino',
      'burger',
      'hot dog',
      'twister',
      'mcchicken',
      'big mac',
      'quarter pounder',
      'mcspicy',
      'fried chicken western',
      'nuggets',
      'hot wings',
      'fish & chips',
      'onion rings',
      'nachos',
    ])) {
      return FoodCategory.fastFood;
    }

    if (hasAny([
      'keripik',
      'chitato',
      'lays',
      'pringles',
      'chiki',
      'kerupuk',
      'popcorn',
      'coklat',
      'kitkat',
      'snickers',
      'm&m',
      'kacang',
      'edamame',
      'gorengan',
      'cilok',
      'risoles',
      'pastel',
      'klepon',
      'onde-onde',
    ])) {
      return FoodCategory.snack;
    }

    if (hasAny([
      'salad',
      'sayur',
      'capcay',
      'kangkung',
      'gado-gado',
      'ketoprak',
      'ubi',
      'singkong',
      'jagung rebus',
    ])) {
      return FoodCategory.healthy;
    }

    if (hasAny([
      'nasi',
      'mie',
      'bihun',
      'kwetiau',
      'bakmi',
      'laksa',
      'soto',
      'bakso',
      'lontong',
      'rawon',
      'gulai',
      'opor',
      'rendang',
      'ayam',
      'telur',
      'tempe',
      'tahu',
      'ikan',
      'udang',
      'sate',
      'martabak telur',
      'pempek',
      'siomay',
      'bubur',
      'batagor',
      'kentang',
      'steak',
      'spaghetti',
      'carbonara',
      'aglio olio',
      'lasagna',
      'macaroni',
      'omelette',
      'scrambled eggs',
      'bacon',
      'sausage',
    ])) {
      return FoodCategory.food;
    }

    return FoodCategory.other;
  }

  static List<FoodItem> search({
    String query = '',
    FoodCategory category = FoodCategory.all,
  }) {
    final q = query.toLowerCase().trim();

    return catalog.where((item) {
      final matchesQuery =
          q.isEmpty ||
          item.name.toLowerCase().contains(q) ||
          item.unit.toLowerCase().contains(q) ||
          item.displayName.toLowerCase().contains(q);

      final matchesCategory =
          category == FoodCategory.all || categoryOf(item) == category;

      return matchesQuery && matchesCategory;
    }).toList();
  }
}