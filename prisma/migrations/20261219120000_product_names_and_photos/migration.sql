-- Early seeds put the seed index at the end of every product name ("Trail Running Shoes 44") and
-- shared a few unrelated photos between all products. Only the SKU's own number is removed, so
-- "Sci-Fi Odyssey Vol. 1" and "SPF 50" stay as they are. Slugs stay too: there are no redirects.
CREATE TEMP TABLE "seed_photos" ("sku" text PRIMARY KEY, "url" text NOT NULL);
INSERT INTO "seed_photos" ("sku", "url") VALUES
  ('NC-00001', 'https://images.unsplash.com/photo-1546435770-a3e426bf472b?auto=format&fit=crop&w=800&q=80'),
  ('NC-00002', 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?auto=format&fit=crop&w=800&q=80'),
  ('NC-00003', 'https://images.unsplash.com/photo-1546868871-7041f2a55e12?auto=format&fit=crop&w=800&q=80'),
  ('NC-00004', 'https://images.rawpixel.com/editor_1024/czNmcy1wcml2YXRlL3Jhd3BpeGVsX2ltYWdlcy93ZWJzaXRlX2NvbnRlbnQvbHIvaXMxNzUzNi1pbWFnZS1rd3lzOW9zZS5qcGc.jpg'),
  ('NC-00005', 'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?auto=format&fit=crop&w=800&q=80'),
  ('NC-00006', 'https://live.staticflickr.com/4016/4367289690_37472a3107_b.jpg'),
  ('NC-00007', 'https://images.unsplash.com/photo-1618384887929-16ec33fab9ef?auto=format&fit=crop&w=800&q=80'),
  ('NC-00008', 'https://images.unsplash.com/photo-1615526675159-e248c3021d3f?auto=format&fit=crop&w=800&q=80'),
  ('NC-00009', 'https://images.unsplash.com/photo-1572569511254-d8f925fe2cbb?auto=format&fit=crop&w=800&q=80'),
  ('NC-00010', 'https://images.unsplash.com/photo-1615663245857-ac93bb7c39e7?auto=format&fit=crop&w=800&q=80'),
  ('NC-00011', 'https://images.unsplash.com/photo-1620799140408-edc6dcb6d633?auto=format&fit=crop&w=800&q=80'),
  ('NC-00012', 'https://images.unsplash.com/photo-1473966968600-fa801b869a1a?auto=format&fit=crop&w=800&q=80'),
  ('NC-00013', 'https://images.unsplash.com/photo-1566150905458-1bf1fc113f0d?auto=format&fit=crop&w=800&q=80'),
  ('NC-00014', 'https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77?auto=format&fit=crop&w=800&q=80'),
  ('NC-00015', 'https://images.unsplash.com/photo-1457545195570-67f207084966?auto=format&fit=crop&w=800&q=80'),
  ('NC-00016', 'https://images.unsplash.com/photo-1551537482-f2075a1d41f2?auto=format&fit=crop&w=800&q=80'),
  ('NC-00017', 'https://images.unsplash.com/photo-1564257631407-4deb1f99d992?auto=format&fit=crop&w=800&q=80'),
  ('NC-00018', 'https://images.unsplash.com/photo-1515886657613-9f3515b0c78f?auto=format&fit=crop&w=800&q=80'),
  ('NC-00019', 'https://images.unsplash.com/photo-1539533113208-f6df8cc8b543?auto=format&fit=crop&w=800&q=80'),
  ('NC-00020', 'https://images.unsplash.com/photo-1624222247344-550fb60583dc?auto=format&fit=crop&w=800&q=80'),
  ('NC-00021', 'https://images.unsplash.com/photo-1580130281320-0ef0754f2bf7?auto=format&fit=crop&w=800&q=80'),
  ('NC-00022', 'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?auto=format&fit=crop&w=800&q=80'),
  ('NC-00023', 'https://images.unsplash.com/photo-1594620302200-9a762244a156?auto=format&fit=crop&w=800&q=80'),
  ('NC-00024', 'https://images.unsplash.com/photo-1572726729207-a78d6feb18d7?auto=format&fit=crop&w=800&q=80'),
  ('NC-00025', 'https://images.unsplash.com/photo-1584100936595-c0654b55a2e2?auto=format&fit=crop&w=800&q=80'),
  ('NC-00026', 'https://images.unsplash.com/photo-1466637574441-749b8f19452f?auto=format&fit=crop&w=800&q=80'),
  ('NC-00027', 'https://images.unsplash.com/photo-1616627561839-074385245ff6?auto=format&fit=crop&w=800&q=80'),
  ('NC-00028', 'https://images.unsplash.com/photo-1556911220-bff31c812dba?auto=format&fit=crop&w=800&q=80'),
  ('NC-00029', 'https://images.unsplash.com/photo-1617104424032-b9bd6972d0e4?auto=format&fit=crop&w=800&q=80'),
  ('NC-00030', 'https://images.unsplash.com/photo-1456735190827-d1262f71b8a3?auto=format&fit=crop&w=800&q=80'),
  ('NC-00031', 'https://images.unsplash.com/photo-1617897903246-719242758050?auto=format&fit=crop&w=800&q=80'),
  ('NC-00032', 'https://images.unsplash.com/photo-1556228720-195a672e8a03?auto=format&fit=crop&w=800&q=80'),
  ('NC-00033', 'https://images.unsplash.com/photo-1586495777744-4413f21062fa?auto=format&fit=crop&w=800&q=80'),
  ('NC-00034', 'https://images.unsplash.com/photo-1556227834-09f1de7a7d14?auto=format&fit=crop&w=800&q=80'),
  ('NC-00035', 'https://images.unsplash.com/photo-1521223344201-d169129f7b7d?auto=format&fit=crop&w=800&q=80'),
  ('NC-00036', 'https://images.unsplash.com/photo-1608571423902-eed4a5ad8108?auto=format&fit=crop&w=800&q=80'),
  ('NC-00037', 'https://images.unsplash.com/photo-1570172619644-dfd03ed5d881?auto=format&fit=crop&w=800&q=80'),
  ('NC-00038', 'https://images.unsplash.com/photo-1601049676869-702ea24cfd58?auto=format&fit=crop&w=800&q=80'),
  ('NC-00039', 'https://images.unsplash.com/photo-1583241800698-e8ab01830a07?auto=format&fit=crop&w=800&q=80'),
  ('NC-00040', 'https://images.unsplash.com/photo-1611080541599-8c6dbde6ed28?auto=format&fit=crop&w=800&q=80'),
  ('NC-00041', 'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?auto=format&fit=crop&w=800&q=80'),
  ('NC-00042', 'https://images.unsplash.com/photo-1638536532686-d610adfc8e5c?auto=format&fit=crop&w=800&q=80'),
  ('NC-00043', 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?auto=format&fit=crop&w=800&q=80'),
  ('NC-00044', 'https://images.unsplash.com/photo-1539185441755-769473a23570?auto=format&fit=crop&w=800&q=80'),
  ('NC-00045', 'https://images.unsplash.com/photo-1517130038641-a774d04afb3c?auto=format&fit=crop&w=800&q=80'),
  ('NC-00046', 'https://images.unsplash.com/photo-1455763916899-e8b50eca9967?auto=format&fit=crop&w=800&q=80'),
  ('NC-00047', 'https://images.unsplash.com/photo-1575311373937-040b8e1fd5b6?auto=format&fit=crop&w=800&q=80'),
  ('NC-00048', 'https://live.staticflickr.com/5690/23613110549_79863a2645_b.jpg'),
  ('NC-00049', 'https://images.unsplash.com/photo-1581244277943-fe4a9c777189?auto=format&fit=crop&w=800&q=80'),
  ('NC-00050', 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=800&q=80'),
  ('NC-00051', 'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?auto=format&fit=crop&w=800&q=80'),
  ('NC-00052', 'https://images.unsplash.com/photo-1495446815901-a7297e633e8d?auto=format&fit=crop&w=800&q=80'),
  ('NC-00053', 'https://images.unsplash.com/photo-1452587925148-ce544e77e70d?auto=format&fit=crop&w=800&q=80'),
  ('NC-00054', 'https://images.unsplash.com/photo-1512820790803-83ca734da794?auto=format&fit=crop&w=800&q=80'),
  ('NC-00055', 'https://images.unsplash.com/photo-1506784983877-45594efa4cbe?auto=format&fit=crop&w=800&q=80'),
  ('NC-00056', 'https://images.unsplash.com/photo-1543353071-873f17a7a088?auto=format&fit=crop&w=800&q=80'),
  ('NC-00057', 'https://images.unsplash.com/photo-1462331940025-496dfbfc7564?auto=format&fit=crop&w=800&q=80'),
  ('NC-00058', 'https://images.unsplash.com/photo-1561070791-2526d30994b5?auto=format&fit=crop&w=800&q=80'),
  ('NC-00059', 'https://images.unsplash.com/photo-1503676260728-1c00da094a0b?auto=format&fit=crop&w=800&q=80'),
  ('NC-00060', 'https://images.unsplash.com/photo-1603048588665-791ca8aea617?auto=format&fit=crop&w=800&q=80'),
  ('NC-00061', 'https://images.unsplash.com/photo-1610890716171-6b1bb98ffd09?auto=format&fit=crop&w=800&q=80'),
  ('NC-00062', 'https://images.unsplash.com/photo-1587654780291-39c9404d746b?auto=format&fit=crop&w=800&q=80'),
  ('NC-00063', 'https://images.unsplash.com/photo-1532330393533-443990a51d10?auto=format&fit=crop&w=800&q=80'),
  ('NC-00064', 'https://images.unsplash.com/photo-1494059980473-813e73ee784b?auto=format&fit=crop&w=800&q=80'),
  ('NC-00065', 'https://images.unsplash.com/photo-1559454403-b8fb88521f11?auto=format&fit=crop&w=800&q=80'),
  ('NC-00066', 'https://images.unsplash.com/photo-1589254065878-42c9da997008?auto=format&fit=crop&w=800&q=80'),
  ('NC-00067', 'https://images.unsplash.com/photo-1541278107931-e006523892df?auto=format&fit=crop&w=800&q=80'),
  ('NC-00068', 'https://images.unsplash.com/photo-1596461404969-9ae70f2830c1?auto=format&fit=crop&w=800&q=80'),
  ('NC-00069', 'https://images.unsplash.com/photo-1513364776144-60967b0f800f?auto=format&fit=crop&w=800&q=80'),
  ('NC-00070', 'https://images.unsplash.com/photo-1521537634581-0dced2fee2ef?auto=format&fit=crop&w=800&q=80'),
  ('NC-00071', 'https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?auto=format&fit=crop&w=800&q=80'),
  ('NC-00072', 'https://images.unsplash.com/photo-1617469767053-d3b523a0b982?auto=format&fit=crop&w=800&q=80'),
  ('NC-00073', 'https://images.unsplash.com/photo-1492144534655-ae79c964c9d7?auto=format&fit=crop&w=800&q=80'),
  ('NC-00074', 'https://images.unsplash.com/photo-1486262715619-67b85e0b08d3?auto=format&fit=crop&w=800&q=80'),
  ('NC-00075', 'https://images.unsplash.com/photo-1578844251758-2f71da64c96f?auto=format&fit=crop&w=800&q=80'),
  ('NC-00076', 'https://images.unsplash.com/photo-1533473359331-0135ef1b58bf?auto=format&fit=crop&w=800&q=80'),
  ('NC-00077', 'https://images.unsplash.com/photo-1527515637462-cff94eecc1ac?auto=format&fit=crop&w=800&q=80'),
  ('NC-00078', 'https://images.unsplash.com/photo-1449965408869-eaa3f722e40d?auto=format&fit=crop&w=800&q=80'),
  ('NC-00079', 'https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?auto=format&fit=crop&w=800&q=80'),
  ('NC-00080', 'https://images.unsplash.com/photo-1607860108855-64acf2078ed9?auto=format&fit=crop&w=800&q=80'),
  ('NC-00081', 'https://images.unsplash.com/photo-1559056199-641a0ac8b55e?auto=format&fit=crop&w=800&q=80'),
  ('NC-00082', 'https://images.unsplash.com/photo-1511381939415-e44015466834?auto=format&fit=crop&w=800&q=80'),
  ('NC-00083', 'https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5?auto=format&fit=crop&w=800&q=80'),
  ('NC-00084', 'https://images.unsplash.com/photo-1558642452-9d2a7deb7f62?auto=format&fit=crop&w=800&q=80'),
  ('NC-00085', 'https://images.unsplash.com/photo-1506368249639-73a05d6f6488?auto=format&fit=crop&w=800&q=80'),
  ('NC-00086', 'https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&fit=crop&w=800&q=80'),
  ('NC-00087', 'https://images.unsplash.com/photo-1582793988951-9aed5509eb97?auto=format&fit=crop&w=800&q=80'),
  ('NC-00088', 'https://images.unsplash.com/photo-1551462147-ff29053bfc14?auto=format&fit=crop&w=800&q=80'),
  ('NC-00089', 'https://images.unsplash.com/photo-1518110925495-5fe2fda0442c?auto=format&fit=crop&w=800&q=80'),
  ('NC-00090', 'https://images.unsplash.com/photo-1508061253366-f7da158b6d46?auto=format&fit=crop&w=800&q=80'),
  ('NC-00091', 'https://images.unsplash.com/photo-1512069772995-ec65ed45afd6?auto=format&fit=crop&w=800&q=80'),
  ('NC-00092', 'https://images.unsplash.com/photo-1587854692152-cbe660dbde88?auto=format&fit=crop&w=800&q=80'),
  ('NC-00093', 'https://images.unsplash.com/photo-1593095948071-474c5cc2989d?auto=format&fit=crop&w=800&q=80'),
  ('NC-00094', 'https://images.unsplash.com/photo-1576092768241-dec231879fc3?auto=format&fit=crop&w=800&q=80'),
  ('NC-00095', 'https://images.unsplash.com/photo-1556881286-fc6915169721?auto=format&fit=crop&w=800&q=80'),
  ('NC-00096', 'https://images.unsplash.com/photo-1584362917165-526a968579e8?auto=format&fit=crop&w=800&q=80'),
  ('NC-00097', 'https://images.unsplash.com/photo-1610725664285-7c57e6eeac3f?auto=format&fit=crop&w=800&q=80'),
  ('NC-00098', 'https://images.unsplash.com/photo-1628771065518-0d82f1938462?auto=format&fit=crop&w=800&q=80'),
  ('NC-00099', 'https://images.unsplash.com/photo-1606914469633-bd39206ea739?auto=format&fit=crop&w=800&q=80'),
  ('NC-00100', 'https://images.unsplash.com/photo-1607619056574-7b8d3ee536b2?auto=format&fit=crop&w=800&q=80');

CREATE TEMP TABLE "numbered" AS
SELECT p."id", p."name" AS "old_name", left(p."name", -length(n."suffix")) AS "new_name"
FROM "products" p
JOIN "seed_photos" s ON s."sku" = p."sku"
CROSS JOIN LATERAL (SELECT ' ' || right(p."sku", 5)::int AS "suffix") n
WHERE right(p."name", length(n."suffix")) = n."suffix";

UPDATE "products" p SET
  "name" = n."new_name",
  "meta_title" = replace(p."meta_title", n."old_name", n."new_name"),
  "meta_description" = replace(p."meta_description", n."old_name", n."new_name")
FROM "numbered" n WHERE p."id" = n."id";

UPDATE "order_items" o SET "product_name" = n."new_name"
FROM "numbered" n WHERE o."product_id" = n."id" AND o."product_name" = n."old_name";

-- Photos an admin uploaded are kept; only the seeded Unsplash ones are replaced.
DELETE FROM "product_images" i USING "products" p, "seed_photos" s
WHERE i."product_id" = p."id" AND s."sku" = p."sku" AND i."url" LIKE 'https://images.unsplash.com/%';

INSERT INTO "product_images" ("id", "product_id", "url", "alt", "sort_order", "is_primary")
SELECT 'photo-' || p."id", p."id", s."url", p."name", 0,
  NOT EXISTS (SELECT 1 FROM "product_images" i WHERE i."product_id" = p."id" AND i."is_primary")
FROM "products" p JOIN "seed_photos" s ON s."sku" = p."sku";

UPDATE "order_items" o SET "image" = s."url"
FROM "products" p JOIN "seed_photos" s ON s."sku" = p."sku"
WHERE o."product_id" = p."id" AND o."image" LIKE 'https://images.unsplash.com/%';

DROP TABLE "numbered";
DROP TABLE "seed_photos";
