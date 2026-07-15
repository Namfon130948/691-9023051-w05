import '../models/gunpla.dart';

List<Gunpla> dummyGunplaList = [
  Gunpla(
    id: 'GP-001',
    name: 'RX-78-2 Gundam',
    grade: 'HG 1/144',
    status: 'Assembled',
    purchaseDate: DateTime(2026, 1, 15),
    assembledDate: DateTime(2026, 1, 16),
    imagePaths: [
      'https://picsum.photos/id/1062/500/500',
      'https://picsum.photos/id/1025/500/500',
      'https://picsum.photos/id/237/500/500',
    ],
    price: 550.0,
  ),
  Gunpla(
    id: 'GP-002',
    name: 'MSN-04 Sazabi',
    grade: 'RG 1/144',
    status: 'In Progress',
    purchaseDate: DateTime(2026, 2, 20),
    imagePaths: [
      'https://picsum.photos/id/201/500/500',
      'https://picsum.photos/id/445/500/500',
      'https://picsum.photos/id/319/500/500',
    ],
    price: 1650.0,
  ),
  Gunpla(
    id: 'GP-003',
    name: 'Zeta Gundam',
    grade: 'MG 1/100',
    status: 'Backlog',
    purchaseDate: DateTime(2026, 3, 05),
    imagePaths: [
      'https://picsum.photos/id/364/500/500',
      'https://picsum.photos/id/582/500/500',
      'https://picsum.photos/id/201/500/500',
    ],
    price: 1800.0,
  ),
  Gunpla(
    id: 'GP-004',
    name: 'Gundam Aerial',
    grade: 'HG 1/144',
    status: 'Assembled',
    purchaseDate: DateTime(2026, 4, 12),
    assembledDate: DateTime(2026, 4, 14),
    imagePaths: [
      'https://picsum.photos/id/1025/500/500',
      'https://picsum.photos/id/237/500/500',
      'https://picsum.photos/id/1062/500/500',
    ],
    price: 600.0,
  ),
  Gunpla(
    id: 'GP-005',
    name: 'Unicorn Gundam',
    grade: 'PG 1/60',
    status: 'Backlog',
    purchaseDate: DateTime(2026, 5, 01),
    imagePaths: [
      'https://picsum.photos/id/319/500/500',
      'https://picsum.photos/id/364/500/500',
      'https://picsum.photos/id/445/500/500',
    ],
    price: 8500.0,
  ),
];