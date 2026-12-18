-- NovaCart is now Sparquill Shop. Only the seeded demo admin and seeded copy change; "is_demo" stays as it is.
UPDATE "users" SET "email" = 'admin@shop.sparquill.com', "first_name" = 'Shop'
WHERE "is_demo" AND lower("email") = 'admin@novacart.com';

UPDATE "products" SET
  "short_description" = regexp_replace("short_description", '^Shop (.*) — curated for NovaCart\.$', '\1 at Sparquill Shop.'),
  "meta_title" = replace("meta_title", 'NovaCart', 'Sparquill Shop'),
  "meta_description" = replace("meta_description", 'NovaCart', 'Sparquill Shop'),
  "tags" = array_replace("tags", 'novacart', 'sparquill');
UPDATE "collections" SET "description" = replace("description", 'NovaCart', 'Sparquill Shop') WHERE "description" LIKE '%NovaCart%';
UPDATE "notifications" SET
  "title" = replace("title", 'NovaCart', 'Sparquill Shop'),
  "message" = replace("message", 'NovaCart', 'Sparquill Shop')
WHERE concat("title", "message") LIKE '%NovaCart%';
