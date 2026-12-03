-- Reuses the old "Beer Batter Fish Fillet" illustration (same dish,
-- fried/breaded fish fillet) since nothing in the new menu's photo
-- set covers plain Fish Fillet.
update public.menu_items set image_url = '/menu/fish-fillet.png'
  where slug = 'fish-fillet';
