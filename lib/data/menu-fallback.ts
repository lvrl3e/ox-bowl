import type { CategoryWithItems } from "@/lib/types/database";

/**
 * Local copy of the live menu, used only when Supabase env vars aren't
 * configured yet (first run, local dev before the project is linked).
 * Once Supabase is connected, lib/data/menu.ts fetches the real thing
 * and this file is never read. IDs here are just slugs — they are
 * never sent to a real database.
 */
export const FALLBACK_MENU: CategoryWithItems[] = [
  {
    id: "cat-giant-fried-chicken",
    slug: "giant-fried-chicken",
    name: "Giant Fried Chicken",
    sort_order: 1,
    created_at: "",
    menu_items: [
      item("giant-fried-chicken", "sizzling-sisig-egg", "Sizzling Sisig w/ Egg", 129, [], {
        image: "/menu/sizzling-sisig-egg.png",
      }),
      item("giant-fried-chicken", "fried-giant-liempo", "Fried Giant Liempo", 134, [], {
        image: "/menu/fried-giant-liempo.png",
      }),
      item("giant-fried-chicken", "chicken-inasal", "Chicken Inasal", 154, [], {
        image: "/menu/chicken-inasal.png",
      }),
      item("giant-fried-chicken", "giant-fried-chicken", "Giant Fried Chicken", 154, [], {
        image: "/menu/giant-fried-chicken.png",
      }),
      item("giant-fried-chicken", "beef-tapa", "Beef Tapa", 134, [], {
        image: "/menu/beef-tapa.png",
      }),
      item("giant-fried-chicken", "crispy-kare-kare", "Crispy Kare-Kare", 144, [], {
        image: "/menu/crispy-kare-kare.png",
      }),
    ],
  },
  {
    id: "cat-silog-meal",
    slug: "silog-meal",
    name: "Silog Meal",
    sort_order: 2,
    created_at: "",
    menu_items: [
      item("silog-meal", "tapsilog", "Tapsilog", 144, [], {
        image: "/menu/tapsilog.png",
      }),
      item("silog-meal", "liempo-silog", "Liempo Silog", 144, [], {
        image: "/menu/liempo-silog.png",
      }),
      item("silog-meal", "sisigsilog", "Sisigsilog", 134, [], {
        image: "/menu/sisigsilog.png",
      }),
      item("silog-meal", "bangsilog", "Bangsilog", 149, [], {
        image: "/menu/bangsilog.png",
      }),
      item("silog-meal", "porksilog", "Porksilog", 134, [], {
        image: "/menu/porksilog.png",
      }),
    ],
  },
  {
    id: "cat-appetizers",
    slug: "appetizers",
    name: "Appetizers",
    sort_order: 3,
    created_at: "",
    menu_items: [
      item("appetizers", "cheesy-cheese-stick", "Cheesy Cheese Stick", 75, [], {
        image: "/menu/cheesy-cheese-stick.png",
      }),
      item("appetizers", "pork-bbq", "Pork BBQ", 35, [], {
        image: "/menu/pork-bbq.png",
      }),
      item("appetizers", "tokwat-baboy", "Tokwa't Baboy", 65, [], {
        image: "/menu/tokwat-baboy.png",
      }),
      item("appetizers", "cheesy-dynamite", "Cheesy Dynamite", 80, [], {
        description: "3 pcs",
        image: "/menu/cheesy-dynamite.png",
      }),
    ],
  },
  {
    id: "cat-rice-meal",
    slug: "rice-meal",
    name: "Rice Meal",
    sort_order: 4,
    created_at: "",
    menu_items: [
      item("rice-meal", "hungarian-with-egg", "Hungarian with Egg", 114, [], {
        image: "/menu/hungarian-with-egg.png",
      }),
      item("rice-meal", "tofu-sisig-egg", "Tofu Sisig w/ Egg", 114, [], {
        image: "/menu/tofu-sisig-egg.png",
      }),
      item("rice-meal", "crispy-pork-chop", "Crispy Pork Chop", 129, [], {
        image: "/menu/crispy-pork-chop.png",
      }),
      item("rice-meal", "boneless-bangus", "Boneless Bangus", 149, [], {
        image: "/menu/boneless-bangus.png",
      }),
      item("rice-meal", "lechon-kawali", "Lechon Kawali", 134, [], {
        image: "/menu/lechon-kawali.png",
      }),
      item("rice-meal", "fish-fillet", "Fish Fillet", 134, [], {
        image: "/menu/fish-fillet.png",
      }),
      item("rice-meal", "chicharon-bulaklak", "Chicharon Bulaklak", 129, [], {
        image: "/menu/chicharon-bulaklak.png",
      }),
    ],
  },
  {
    id: "cat-student-meal",
    slug: "student-meal",
    name: "Student Meal — 1 Rice Only, No Unli Rice",
    sort_order: 5,
    created_at: "",
    menu_items: [
      item("student-meal", "student-meal-a", "Student Meal A", 99, [], {
        description: "2 pcs Chicken + 1 Rice",
        image: "/menu/student-meal-a.png",
      }),
      item("student-meal", "student-meal-b", "Student Meal B", 109, [], {
        description: "1 pc Pork Chop + 1 Rice",
        image: "/menu/student-meal-b.png",
      }),
      item("student-meal", "student-meal-c", "Student Meal C", 119, [], {
        description: "Sisig with Egg + 1 Rice",
        image: "/menu/student-meal-c.png",
      }),
    ],
  },
  {
    id: "cat-ala-carte",
    slug: "ala-carte",
    name: "Ala Carte — For Sharing",
    sort_order: 6,
    created_at: "",
    menu_items: [
      item("ala-carte", "sisig-with-egg", "Sisig with Egg", 149, [], {
        image: "/menu/sizzling-sisig-egg.png",
      }),
      item("ala-carte", "crispy-kare-kare-ala-carte", "Crispy Kare-Kare", 149, [], {
        image: "/menu/crispy-kare-kare.png",
      }),
      item("ala-carte", "cheesy-beef-caldereta", "Cheesy Beef Caldereta", 170, [], {
        image: "/menu/cheesy-beef-caldereta.png",
      }),
      item("ala-carte", "lechon-kawali-ala-carte", "Lechon Kawali", 145, [], {
        image: "/menu/lechon-kawali.png",
      }),
      item("ala-carte", "chicharon-bulaklak-ala-carte", "Chicharon Bulaklak", 145, [], {
        image: "/menu/chicharon-bulaklak.png",
      }),
      item("ala-carte", "sisig-tofu", "Sisig Tofu", 119, [], {
        image: "/menu/sisig-tofu.png",
      }),
    ],
  },
  {
    id: "cat-pork-specialties",
    slug: "pork-specialties",
    name: "Pork Specialties",
    sort_order: 7,
    created_at: "",
    menu_items: [
      item("pork-specialties", "crispy-pata", "Crispy Pata", null, [
        variant("Medium", 350),
        variant("Large", 390),
        variant("XL", 420),
      ], { image: "/menu/crispy-pata.png" }),
      item("pork-specialties", "pork-ribs-end-rice", "Pork Ribs End w/ Rice", 150, [], {
        image: "/menu/pork-rib-end.png",
      }),
    ],
  },
];

function variant(label: string, price: number, sortOrder = 0) {
  return { id: `${label}-${price}`, item_id: "", label, price, sort_order: sortOrder };
}

function item(
  categorySlug: string,
  slug: string,
  name: string,
  basePrice: number | null,
  variants: ReturnType<typeof variant>[] = [],
  opts: {
    isNew?: boolean;
    advanceOrder?: boolean;
    soldOut?: boolean;
    description?: string;
    image?: string;
  } = {}
) {
  return {
    id: slug,
    category_id: `cat-${categorySlug}`,
    slug,
    name,
    description: opts.description ?? null,
    base_price: basePrice,
    has_variants: variants.length > 0,
    image_url: opts.image ?? null,
    is_new: opts.isNew ?? false,
    is_sold_out: opts.soldOut ?? false,
    requires_advance_order: opts.advanceOrder ?? false,
    advance_order_days: 1,
    sort_order: 0,
    created_at: "",
    updated_at: "",
    item_variants: variants.map((v) => ({ ...v, item_id: slug })),
  };
}
