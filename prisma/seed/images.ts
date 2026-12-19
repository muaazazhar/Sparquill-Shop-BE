/**
 * Image URLs for seed data. Each product has its own matching photo.
 */

function unsplash(id: string, w = 800, q = 80): string {
  return `https://images.unsplash.com/photo-${id}?auto=format&fit=crop&w=${w}&q=${q}`;
}

export const PRODUCT_PHOTOS: Record<string, string> = {
  'Wireless Noise-Cancelling Headphones': unsplash('1546435770-a3e426bf472b'),
  'Ultra Slim Laptop 14"': unsplash('1496181133206-80ce9b88a853'),
  'Smartwatch Pro Series': unsplash('1546868871-7041f2a55e12'),
  '4K Action Camera':
    'https://images.rawpixel.com/editor_1024/czNmcy1wcml2YXRlL3Jhd3BpeGVsX2ltYWdlcy93ZWJzaXRlX2NvbnRlbnQvbHIvaXMxNzUzNi1pbWFnZS1rd3lzOW9zZS5qcGc.jpg',
  'Portable Bluetooth Speaker': unsplash('1608043152269-423dbba4e7e1'),
  'USB-C Hub Multiport':
    'https://live.staticflickr.com/4016/4367289690_37472a3107_b.jpg',
  'Mechanical Keyboard RGB': unsplash('1618384887929-16ec33fab9ef'),
  'Wireless Charging Pad': unsplash('1615526675159-e248c3021d3f'),
  'True Wireless Earbuds': unsplash('1572569511254-d8f925fe2cbb'),
  'Gaming Mouse Precision': unsplash('1615663245857-ac93bb7c39e7'),
  'Merino Wool Crewneck': unsplash('1620799140408-edc6dcb6d633'),
  'Slim Fit Chino Pants': unsplash('1473966968600-fa801b869a1a'),
  'Leather Crossbody Bag': unsplash('1566150905458-1bf1fc113f0d'),
  'Canvas Sneakers Classic': unsplash('1525966222134-fcfa99b8ae77'),
  'Cashmere Scarf': unsplash('1457545195570-67f207084966'),
  'Denim Jacket Vintage Wash': unsplash('1551537482-f2075a1d41f2'),
  'Silk Blouse Everyday': unsplash('1564257631407-4deb1f99d992'),
  'Performance Joggers': unsplash('1515886657613-9f3515b0c78f'),
  'Wool Overcoat': unsplash('1539533113208-f6df8cc8b543'),
  'Minimalist Leather Belt': unsplash('1624222247344-550fb60583dc'),
  'Ceramic Table Lamp': unsplash('1580130281320-0ef0754f2bf7'),
  'Organic Cotton Bedding Set': unsplash('1505693416388-ac5ce068fe85'),
  'Modular Bookshelf': unsplash('1594620302200-9a762244a156'),
  'Scented Soy Candle Trio': unsplash('1572726729207-a78d6feb18d7'),
  'Memory Foam Pillow': unsplash('1584100936595-c0654b55a2e2'),
  'Acacia Cutting Board': unsplash('1466637574441-749b8f19452f'),
  'Linen Throw Blanket': unsplash('1616627561839-074385245ff6'),
  'Steel Cookware Set': unsplash('1556911220-bff31c812dba'),
  'Wall Mirror Round': unsplash('1617104424032-b9bd6972d0e4'),
  'Desk Organizer Bamboo': unsplash('1456735190827-d1262f71b8a3'),
  'Vitamin C Brightening Serum': unsplash('1617897903246-719242758050'),
  'Hydrating Face Moisturizer': unsplash('1556228720-195a672e8a03'),
  'Matte Lip Color Set': unsplash('1586495777744-4413f21062fa'),
  'Gentle Foaming Cleanser': unsplash('1556227834-09f1de7a7d14'),
  'SPF 50 Daily Sunscreen': unsplash('1521223344201-d169129f7b7d'),
  'Nourishing Hair Oil': unsplash('1608571423902-eed4a5ad8108'),
  'Clay Detox Mask': unsplash('1570172619644-dfd03ed5d881'),
  'Rose Water Toner': unsplash('1601049676869-702ea24cfd58'),
  'Eyeshadow Palette Nude': unsplash('1583241800698-e8ab01830a07'),
  'Hand Cream Shea Butter': unsplash('1611080541599-8c6dbde6ed28'),
  'Yoga Mat Extra Thick': unsplash('1601925260368-ae2f83cf8b7f'),
  'Adjustable Dumbbell Pair': unsplash('1638536532686-d610adfc8e5c'),
  'Insulated Hiking Bottle': unsplash('1602143407151-7111542de6e8'),
  'Trail Running Shoes': unsplash('1539185441755-769473a23570'),
  'Resistance Band Set': unsplash('1517130038641-a774d04afb3c'),
  'Camping Lantern LED': unsplash('1455763916899-e8b50eca9967'),
  'Fitness Tracker Band': unsplash('1575311373937-040b8e1fd5b6'),
  'Foam Roller Firm':
    'https://live.staticflickr.com/5690/23613110549_79863a2645_b.jpg',
  'Bike Repair Kit': unsplash('1581244277943-fe4a9c777189'),
  'Waterproof Daypack 25L': unsplash('1553062407-98eeb64c6a62'),
  'The Architecture of Habits': unsplash('1543002588-bfa74002ed7e'),
  'Coastal Fiction Anthology': unsplash('1495446815901-a7297e633e8d'),
  'Modern Photography Guide': unsplash('1452587925148-ce544e77e70d'),
  'Startup Playbook Revised': unsplash('1512820790803-83ca734da794'),
  'Mindful Living Journal': unsplash('1506784983877-45594efa4cbe'),
  'World Cuisine Cookbook': unsplash('1543353071-873f17a7a088'),
  'Sci-Fi Odyssey Vol. 1': unsplash('1462331940025-496dfbfc7564'),
  'Design Systems Handbook': unsplash('1561070791-2526d30994b5'),
  'Children Story Collection': unsplash('1503676260728-1c00da094a0b'),
  'Vinyl Classics Remastered': unsplash('1603048588665-791ca8aea617'),
  'Strategy Board Game Set': unsplash('1610890716171-6b1bb98ffd09'),
  'Building Blocks Deluxe Kit': unsplash('1587654780291-39c9404d746b'),
  'Remote Control Race Car': unsplash('1532330393533-443990a51d10'),
  'Puzzle 1000 Pieces Landscape': unsplash('1494059980473-813e73ee784b'),
  'Plush Companion Bear': unsplash('1559454403-b8fb88521f11'),
  'STEM Robot Kit Junior': unsplash('1589254065878-42c9da997008'),
  'Card Game Family Edition': unsplash('1541278107931-e006523892df'),
  'Wooden Train Set': unsplash('1596461404969-9ae70f2830c1'),
  'Art Supplies Starter Box': unsplash('1513364776144-60967b0f800f'),
  'Outdoor Badminton Set': unsplash('1521537634581-0dced2fee2ef'),
  'Car Phone Mount Magnetic': unsplash('1512941937669-90a1b58e7e9c'),
  'Premium Floor Mat Set': unsplash('1617469767053-d3b523a0b982'),
  'LED Headlight Bulbs': unsplash('1492144534655-ae79c964c9d7'),
  'Portable Jump Starter': unsplash('1486262715619-67b85e0b08d3'),
  'Tire Pressure Gauge Digital': unsplash('1578844251758-2f71da64c96f'),
  'Trunk Organizer Collapsible': unsplash('1533473359331-0135ef1b58bf'),
  'Car Vacuum Cordless': unsplash('1527515637462-cff94eecc1ac'),
  'Steering Wheel Cover Leather': unsplash('1449965408869-eaa3f722e40d'),
  'Dash Cam Full HD': unsplash('1469854523086-cc02fe5d8800'),
  'Microfiber Care Kit': unsplash('1607860108855-64acf2078ed9'),
  'Single Origin Coffee Beans': unsplash('1559056199-641a0ac8b55e'),
  'Artisan Dark Chocolate Bar': unsplash('1511381939415-e44015466834'),
  'Extra Virgin Olive Oil': unsplash('1474979266404-7eaacbcd87c5'),
  'Organic Honey Wildflower': unsplash('1558642452-9d2a7deb7f62'),
  'Spice Collection Gift Box': unsplash('1506368249639-73a05d6f6488'),
  'Sourdough Starter Kit': unsplash('1509440159596-0249088772ff'),
  'Matcha Green Tea Powder': unsplash('1582793988951-9aed5509eb97'),
  'Gourmet Pasta Trio': unsplash('1551462147-ff29053bfc14'),
  'Smoked Sea Salt Flakes': unsplash('1518110925495-5fe2fda0442c'),
  'Trail Mix Premium Blend': unsplash('1508061253366-f7da158b6d46'),
  'Omega-3 Fish Oil Softgels': unsplash('1512069772995-ec65ed45afd6'),
  'Vitamin D3 Daily Support': unsplash('1587854692152-cbe660dbde88'),
  'Protein Powder Vanilla': unsplash('1593095948071-474c5cc2989d'),
  'Sleep Support Herbal Blend': unsplash('1576092768241-dec231879fc3'),
  'Electrolyte Hydration Mix': unsplash('1556881286-fc6915169721'),
  'Magnesium Complex Capsules': unsplash('1584362917165-526a968579e8'),
  'Collagen Peptides Unflavored': unsplash('1610725664285-7c57e6eeac3f'),
  'Probiotic Daily Capsules': unsplash('1628771065518-0d82f1938462'),
  'Turmeric Curcumin Formula': unsplash('1606914469633-bd39206ea739'),
  'Multivitamin Complete': unsplash('1607619056574-7b8d3ee536b2'),
};

export function getBrandLogo(name: string): string {
  return `https://ui-avatars.com/api/?name=${encodeURIComponent(name)}&background=0D8ABC&color=fff&size=128&bold=true`;
}

export function getBannerImage(index: number): string {
  const ids = [
    '1441986300917-64674bd600d8',
    '1483985988355-763728e1935b',
    '1445205170230-053b83016050',
    '1472851294608-062f824d29cc',
    '1469334031218-e382a71b716b',
  ];
  return unsplash(ids[index % ids.length], 1600);
}

export function getCategoryImage(index: number): string {
  const ids = [
    '1441986300917-64674bd600d8',
    '1483985988355-763728e1935b',
    '1586023492125-27b2c045efd7',
    '1512496015851-a90fb38ba796',
    '1571019613454-1cb2f99b2d8b',
    '1512820790803-83ca734da794',
    '1566576912321-d58ddd7a6088',
    '1492144534655-ae79c964c9d7',
    '1495474472287-4d71bcdd2085',
    '1506126613408-eca07ce68773',
  ];
  return unsplash(ids[index % ids.length], 600);
}
