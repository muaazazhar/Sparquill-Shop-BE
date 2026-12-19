-- The seed filled collections by list order, so laptops landed in "Summer Essentials". This gives the
-- five seeded collections products, text and covers that fit. Other collections are left alone.
CREATE TEMP TABLE "new_collections" ("slug" text PRIMARY KEY, "description" text NOT NULL, "image" text NOT NULL, "skus" text[] NOT NULL);
INSERT INTO "new_collections" VALUES
  ('summer-essentials', 'Sun care, shoes and gear for hot days outside.',
   'https://images.unsplash.com/photo-1469334031218-e382a71b716b?auto=format&fit=crop&w=1600&q=80',
   ARRAY['NC-00035', 'NC-00014', 'NC-00043', 'NC-00005', 'NC-00050', 'NC-00070', 'NC-00004', 'NC-00017', 'NC-00038', 'NC-00052', 'NC-00095', 'NC-00044']),
  ('best-sellers', 'The products shoppers buy most.',
   'https://images.unsplash.com/photo-1483985988355-763728e1935b?auto=format&fit=crop&w=1600&q=80',
   ARRAY['NC-00078', 'NC-00015', 'NC-00057', 'NC-00050', 'NC-00008', 'NC-00043', 'NC-00085', 'NC-00092', 'NC-00029', 'NC-00022', 'NC-00064', 'NC-00071']),
  ('wellness-month', 'Home workout gear, vitamins and things that help you sleep.',
   'https://images.unsplash.com/photo-1601925260368-ae2f83cf8b7f?auto=format&fit=crop&w=1600&q=80',
   ARRAY['NC-00041', 'NC-00048', 'NC-00042', 'NC-00045', 'NC-00047', 'NC-00087', 'NC-00100', 'NC-00098', 'NC-00091', 'NC-00096', 'NC-00094', 'NC-00055']),
  ('home-refresh', 'Bedding, lighting, storage and kitchen basics.',
   'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?auto=format&fit=crop&w=1600&q=80',
   ARRAY['NC-00021', 'NC-00022', 'NC-00027', 'NC-00029', 'NC-00024', 'NC-00025', 'NC-00023', 'NC-00028', 'NC-00026', 'NC-00030']),
  ('gift-ideas', 'Presents for kids, cooks, music fans and anyone hard to buy for.',
   'https://images.unsplash.com/photo-1572726729207-a78d6feb18d7?auto=format&fit=crop&w=1600&q=80',
   ARRAY['NC-00082', 'NC-00085', 'NC-00084', 'NC-00024', 'NC-00013', 'NC-00039', 'NC-00001', 'NC-00003', 'NC-00060', 'NC-00061', 'NC-00068', 'NC-00065']);

UPDATE "collections" c SET "description" = n."description", "image" = n."image", "updated_at" = now()
FROM "new_collections" n WHERE c."slug" = n."slug";

DELETE FROM "collection_products" cp USING "collections" c, "new_collections" n
WHERE cp."collection_id" = c."id" AND c."slug" = n."slug";

INSERT INTO "collection_products" ("id", "collection_id", "product_id", "sort_order")
SELECT gen_random_uuid()::text, c."id", p."id", s.position - 1
FROM "new_collections" n
JOIN "collections" c ON c."slug" = n."slug"
CROSS JOIN LATERAL unnest(n."skus") WITH ORDINALITY AS s(sku, position)
JOIN "products" p ON p."sku" = s.sku;

DROP TABLE "new_collections";
