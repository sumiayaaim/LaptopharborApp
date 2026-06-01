import '../models/product.dart';

final List<Product> mockProducts = [
  Product(
    id: '1',
    name: 'MacBook Air M3',
    brand: 'Apple',
    category: 'Ultrabook',
    imageUrl: 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8',
    price: 1199,
    rating: 4.8,
    description:
        'A premium lightweight laptop with Apple M3 chip, excellent battery life, and brilliant display.',
    specs: {
      'Processor': 'Apple M3',
      'RAM': '8GB',
      'Storage': '256GB SSD',
      'Display': '13.6-inch Liquid Retina',
      'Battery': 'Up to 18 hours',
    },
    reviews: [
      'Amazing battery and display.',
      'Perfect for office and development work.',
    ],
  ),
  Product(
    id: '2',
    name: 'Dell XPS 13 Plus',
    brand: 'Dell',
    category: 'Business',
    imageUrl: 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853',
    price: 1399,
    rating: 4.6,
    description:
        'Elegant business laptop with high-end performance, premium build, and compact design.',
    specs: {
      'Processor': 'Intel Core i7',
      'RAM': '16GB',
      'Storage': '512GB SSD',
      'Display': '13.4-inch OLED',
      'Battery': 'Up to 12 hours',
    },
    reviews: ['Very premium feel.', 'Good for multitasking and meetings.'],
  ),
  Product(
    id: '3',
    name: 'ASUS ROG Strix G16',
    brand: 'ASUS',
    category: 'Gaming',
    imageUrl: 'https://images.unsplash.com/photo-1603302576837-37561b2e2302',
    price: 1699,
    rating: 4.7,
    description:
        'Powerful gaming laptop with RTX graphics, high refresh rate display, and advanced cooling.',
    specs: {
      'Processor': 'Intel Core i9',
      'RAM': '16GB',
      'Storage': '1TB SSD',
      'GPU': 'NVIDIA RTX 4070',
      'Display': '16-inch 165Hz',
    },
    reviews: ['Excellent gaming performance.', 'Cooling is impressive.'],
  ),
  Product(
    id: '4',
    name: 'HP Pavilion 15',
    brand: 'HP',
    category: 'Budget',
    imageUrl: 'https://images.unsplash.com/photo-1588872657578-7efd1f1555ed',
    price: 699,
    rating: 4.3,
    description:
        'Affordable everyday laptop suitable for students, office work, and browsing.',
    specs: {
      'Processor': 'Intel Core i5',
      'RAM': '8GB',
      'Storage': '512GB SSD',
      'Display': '15.6-inch FHD',
      'Battery': 'Up to 8 hours',
    },
    reviews: ['Good value for money.', 'Best for students.'],
  ),
];
