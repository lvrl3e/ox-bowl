-- Full menu replacement, matching the owner's updated physical menu
-- board. Deletes the old categories/items entirely (menu_items and
-- item_variants cascade-delete via their FKs) and rebuilds from
-- scratch. order_items.item_id is ON DELETE SET NULL, so past orders
-- (none live right now) would keep their line-item history intact.

delete from public.categories;

-- ---------------------------------------------------------
-- Categories
-- ---------------------------------------------------------
insert into public.categories (slug, name, sort_order) values
  ('giant-fried-chicken', 'Giant Fried Chicken', 1),
  ('silog-meal', 'Silog Meal', 2),
  ('appetizers', 'Appetizers', 3),
  ('rice-meal', 'Rice Meal', 4),
  ('student-meal', 'Student Meal — 1 Rice Only, No Unli Rice', 5),
  ('ala-carte', 'Ala Carte — For Sharing', 6),
  ('pork-specialties', 'Pork Specialties', 7);

-- ---------------------------------------------------------
-- Giant Fried Chicken
-- ---------------------------------------------------------
insert into public.menu_items (category_id, slug, name, base_price, sort_order)
select id, v.slug, v.name, v.price, v.sort_order
from public.categories, (values
  ('sizzling-sisig-egg', 'Sizzling Sisig w/ Egg', 129.00, 1),
  ('fried-giant-liempo', 'Fried Giant Liempo', 134.00, 2),
  ('chicken-inasal', 'Chicken Inasal', 154.00, 3),
  ('giant-fried-chicken', 'Giant Fried Chicken', 154.00, 4),
  ('beef-tapa', 'Beef Tapa', 134.00, 5),
  ('crispy-kare-kare', 'Crispy Kare-Kare', 144.00, 6)
) as v(slug, name, price, sort_order)
where categories.slug = 'giant-fried-chicken';

-- ---------------------------------------------------------
-- Silog Meal
-- ---------------------------------------------------------
insert into public.menu_items (category_id, slug, name, base_price, sort_order)
select id, v.slug, v.name, v.price, v.sort_order
from public.categories, (values
  ('tapsilog', 'Tapsilog', 144.00, 1),
  ('liempo-silog', 'Liempo Silog', 144.00, 2),
  ('sisigsilog', 'Sisigsilog', 134.00, 3),
  ('bangsilog', 'Bangsilog', 149.00, 4),
  ('porksilog', 'Porksilog', 134.00, 5)
) as v(slug, name, price, sort_order)
where categories.slug = 'silog-meal';

-- ---------------------------------------------------------
-- Appetizers
-- ---------------------------------------------------------
insert into public.menu_items (category_id, slug, name, description, base_price, sort_order)
select id, v.slug, v.name, v.description, v.price, v.sort_order
from public.categories, (values
  ('cheesy-cheese-stick', 'Cheesy Cheese Stick', null, 75.00, 1),
  ('pork-bbq', 'Pork BBQ', null, 35.00, 2),
  ('tokwat-baboy', 'Tokwa''t Baboy', null, 65.00, 3),
  ('cheesy-dynamite', 'Cheesy Dynamite', '3 pcs', 80.00, 4)
) as v(slug, name, description, price, sort_order)
where categories.slug = 'appetizers';

-- ---------------------------------------------------------
-- Rice Meal
-- ---------------------------------------------------------
insert into public.menu_items (category_id, slug, name, base_price, sort_order)
select id, v.slug, v.name, v.price, v.sort_order
from public.categories, (values
  ('hungarian-with-egg', 'Hungarian with Egg', 114.00, 1),
  ('tofu-sisig-egg', 'Tofu Sisig w/ Egg', 114.00, 2),
  ('crispy-pork-chop', 'Crispy Pork Chop', 129.00, 3),
  ('boneless-bangus', 'Boneless Bangus', 149.00, 4),
  ('lechon-kawali', 'Lechon Kawali', 134.00, 5),
  ('fish-fillet', 'Fish Fillet', 134.00, 6),
  ('chicharon-bulaklak', 'Chicharon Bulaklak', 129.00, 7)
) as v(slug, name, price, sort_order)
where categories.slug = 'rice-meal';

-- ---------------------------------------------------------
-- Student Meal
-- ---------------------------------------------------------
insert into public.menu_items (category_id, slug, name, description, base_price, sort_order)
select id, v.slug, v.name, v.description, v.price, v.sort_order
from public.categories, (values
  ('student-meal-a', 'Student Meal A', '2 pcs Chicken + 1 Rice', 99.00, 1),
  ('student-meal-b', 'Student Meal B', '1 pc Pork Chop + 1 Rice', 109.00, 2),
  ('student-meal-c', 'Student Meal C', 'Sisig with Egg + 1 Rice', 119.00, 3)
) as v(slug, name, description, price, sort_order)
where categories.slug = 'student-meal';

-- ---------------------------------------------------------
-- Ala Carte (for sharing — duplicate dish names from other
-- categories get an -ala-carte suffix on the slug to stay unique)
-- ---------------------------------------------------------
insert into public.menu_items (category_id, slug, name, base_price, sort_order)
select id, v.slug, v.name, v.price, v.sort_order
from public.categories, (values
  ('sisig-with-egg', 'Sisig with Egg', 149.00, 1),
  ('crispy-kare-kare-ala-carte', 'Crispy Kare-Kare', 149.00, 2),
  ('cheesy-beef-caldereta', 'Cheesy Beef Caldereta', 170.00, 3),
  ('lechon-kawali-ala-carte', 'Lechon Kawali', 145.00, 4),
  ('chicharon-bulaklak-ala-carte', 'Chicharon Bulaklak', 145.00, 5),
  ('sisig-tofu', 'Sisig Tofu', 119.00, 6)
) as v(slug, name, price, sort_order)
where categories.slug = 'ala-carte';

-- ---------------------------------------------------------
-- Pork Specialties
-- ---------------------------------------------------------
insert into public.menu_items (category_id, slug, name, base_price, has_variants, sort_order)
select id, 'crispy-pata', 'Crispy Pata', null, true, 1
from public.categories where categories.slug = 'pork-specialties';

insert into public.item_variants (item_id, label, price, sort_order)
select id, v.label, v.price, v.sort_order
from public.menu_items, (values
  ('Medium', 350.00, 1),
  ('Large', 390.00, 2),
  ('XL', 420.00, 3)
) as v(label, price, sort_order)
where menu_items.slug = 'crispy-pata';

insert into public.menu_items (category_id, slug, name, description, base_price, sort_order)
select id, 'pork-ribs-end-rice', 'Pork Ribs End w/ Rice', null, 150.00, 2
from public.categories where categories.slug = 'pork-specialties';
