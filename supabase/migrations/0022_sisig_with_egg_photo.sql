-- "Sisig with Egg" (Ala Carte) is the same dish as "Sizzling Sisig w/
-- Egg" (Giant Fried Chicken section), just a bigger sharing portion
-- without the sizzling-plate presentation — safe to reuse the photo.
update public.menu_items set image_url = '/menu/sizzling-sisig-egg.png'
  where slug = 'sisig-with-egg';
