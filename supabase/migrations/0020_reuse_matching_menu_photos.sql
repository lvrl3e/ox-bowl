-- The new menu (0019) has no photos at all — item slugs changed, so
-- nothing carried over. These dishes are literally the same food as
-- before though, just recategorized/repriced, so it's safe to reuse
-- their existing illustrations rather than leave them blank. Every
-- other new item (Giant Fried Chicken, Chicken Inasal, Silog meals,
-- Appetizers, Student Meals, etc.) genuinely needs a real photo
-- uploaded via Admin → Menu, since there's nothing to reuse.
update public.menu_items set image_url = '/menu/crispy-pata.png'
  where slug = 'crispy-pata';
update public.menu_items set image_url = '/menu/lechon-kawali.png'
  where slug in ('lechon-kawali', 'lechon-kawali-ala-carte');
update public.menu_items set image_url = '/menu/chicharon-bulaklak.png'
  where slug in ('chicharon-bulaklak', 'chicharon-bulaklak-ala-carte');
update public.menu_items set image_url = '/menu/crispy-kare-kare.png'
  where slug in ('crispy-kare-kare', 'crispy-kare-kare-ala-carte');
update public.menu_items set image_url = '/menu/cheesy-beef-caldereta.png'
  where slug = 'cheesy-beef-caldereta';
update public.menu_items set image_url = '/menu/pork-rib-end.png'
  where slug = 'pork-ribs-end-rice';
