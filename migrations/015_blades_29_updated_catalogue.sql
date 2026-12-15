-- Migration 015: Sync BladeOS to the updated 29-product catalogue & scale PLUs 1..29
-- Keeps existing stock/order history safe while updating prices, cost prices, and PLUs.

UPDATE products SET plu = NULL WHERE plu IS NOT NULL;

UPDATE products
SET active = FALSE
WHERE sku NOT IN (
  'BEEF-TOPSIDE', 'BEEF-FILLET', 'BEEF-STEAK-FILLET', 'BEEF-TBONE', 'BEEF-TODZZO',
  'BEEF-COWLEGS', 'BEEF-MINCE', 'BEEF-OXTAIL', 'BEEF-BURGER', 'BEEF-SHAWARMA',
  'FISH-MEAT', 'GOAT-BONE', 'GOAT-MINCE', 'GOAT-NOBONE', 'LAMB-MINCE',
  'LAMB-CHOPS', 'LAMB-BONE', 'LAMB-NOBONE', 'TURKEY-WINGS', 'TURKEY-GIZZARD',
  'CHICK-LAP', 'CHICK-WINGS', 'CHICK-BREAST', 'CHICK-GIZZARD', 'CHICK-DRUM',
  'CHICK-BURGER', 'CHEESE-MOZZ', 'CHEESE-PARM', 'CHEESE-CHD'
);

INSERT INTO products (sku, name, category, unit, price, cost_price, min_stock, sort, plu, shelf_life_days, track_stock, active)
VALUES
  ('BEEF-TOPSIDE',      'Beef Topside',             'Beef',           'KG', 12900, 4077,  10, 1,  1,  5,  TRUE, TRUE),
  ('BEEF-FILLET',       'Beef Fillet',              'Beef',           'KG', 15300, 4077,  10, 2,  2,  5,  TRUE, TRUE),
  ('BEEF-STEAK-FILLET', 'Steak Fillet',             'Beef',           'KG', 15300, 4077,  10, 3,  3,  5,  TRUE, TRUE),
  ('BEEF-TBONE',        'Tbone Steak',              'Beef',           'KG', 17500, 4077,  10, 4,  4,  5,  TRUE, TRUE),
  ('BEEF-TODZZO',       'Todzzo',                   'Beef',           'KG', 12000, 4077,  10, 5,  5,  5,  TRUE, TRUE),
  ('BEEF-COWLEGS',      'CowLegs',                  'Beef',           'KG', 10900, 4077,  10, 6,  6,  5,  TRUE, TRUE),
  ('BEEF-MINCE',        'Mince Meat',               'Beef',           'KG', 13500, 4077,  10, 7,  7,  5,  TRUE, TRUE),
  ('BEEF-OXTAIL',       'Ox Tail',                  'Beef',           'KG', 10000, 4077,  10, 8,  8,  5,  TRUE, TRUE),
  ('BEEF-BURGER',       'Beef Burger',              'Beef',           'KG', 12500, 5000,  10, 9,  9,  5,  TRUE, TRUE),
  ('BEEF-SHAWARMA',     'Beef Shawarma',            'Beef',           'KG', 12000, 5000,  10, 10, 10, 5,  TRUE, TRUE),
  ('FISH-MEAT',         'Fish Meat',                'Seafood',        'KG', 11500, 5000,  10, 11, 11, 5,  TRUE, TRUE),
  ('GOAT-BONE',         'Goat Meat with Bone',      'Goat',           'KG', 15000, 9131,  10, 12, 12, 5,  TRUE, TRUE),
  ('GOAT-MINCE',        'Goat Minced Meat',         'Goat',           'KG', 15700, 9131,  10, 13, 13, 5,  TRUE, TRUE),
  ('GOAT-NOBONE',       'Goat Meat without Bone',   'Goat',           'KG', 15900, 9131,  10, 14, 14, 5,  TRUE, TRUE),
  ('LAMB-MINCE',        'Lamb Minced Meat',         'Lamb',           'KG', 15700, 10000, 10, 15, 15, 5,  TRUE, TRUE),
  ('LAMB-CHOPS',        'Lamb Chops',               'Lamb',           'KG', 15700, 9583,  10, 16, 16, 5,  TRUE, TRUE),
  ('LAMB-BONE',         'Lamb meat with Bone',      'Lamb',           'KG', 14000, 9583,  10, 17, 17, 5,  TRUE, TRUE),
  ('LAMB-NOBONE',       'Boneless Lamb',            'Lamb',           'KG', 10700, 10000, 10, 18, 18, 5,  TRUE, TRUE),
  ('TURKEY-WINGS',      'Frozen Turkey Wings',      'Poultry',        'KG', 14000, 9500,  10, 19, 19, 30, TRUE, TRUE),
  ('TURKEY-GIZZARD',    'Frozen Turkey Gizzard',    'Poultry',        'KG', 14700, 8800,  10, 20, 20, 30, TRUE, TRUE),
  ('CHICK-LAP',         'Frozen Chicken Lap',       'Poultry',        'KG', 8300,  6850,  10, 21, 21, 30, TRUE, TRUE),
  ('CHICK-WINGS',       'Frozen Chicken Wings',     'Poultry',        'KG', 9500,  6100,  10, 22, 22, 30, TRUE, TRUE),
  ('CHICK-BREAST',      'Frozen Chicken Breast',    'Poultry',        'KG', 9500,  6200,  10, 23, 23, 30, TRUE, TRUE),
  ('CHICK-GIZZARD',     'Frozen Chicken Gizzard',   'Poultry',        'KG', 7500,  6000,  10, 24, 24, 30, TRUE, TRUE),
  ('CHICK-DRUM',        'Frozen Chicken Drumstick', 'Poultry',        'KG', 10000, 6850,  10, 25, 25, 30, TRUE, TRUE),
  ('CHICK-BURGER',      'Chicken Burger',           'Poultry',        'KG', 10500, 6500,  10, 26, 26, 5,  TRUE, TRUE),
  ('CHEESE-MOZZ',       'Mozarella Cheese',         'Dairy & Cheese', 'KG', 35500, 15232, 10, 27, 27, 30, TRUE, TRUE),
  ('CHEESE-PARM',       'Parmesan Cheese',          'Dairy & Cheese', 'KG', 55800, 33333, 10, 28, 28, 60, TRUE, TRUE),
  ('CHEESE-CHD',        'Cheddar Cheese',           'Dairy & Cheese', 'KG', 55000, 25000, 10, 29, 29, 45, TRUE, TRUE)
ON CONFLICT (sku) DO UPDATE SET
  name = EXCLUDED.name,
  category = EXCLUDED.category,
  unit = EXCLUDED.unit,
  price = EXCLUDED.price,
  cost_price = EXCLUDED.cost_price,
  min_stock = EXCLUDED.min_stock,
  sort = EXCLUDED.sort,
  plu = EXCLUDED.plu,
  shelf_life_days = EXCLUDED.shelf_life_days,
  track_stock = TRUE,
  active = TRUE;
