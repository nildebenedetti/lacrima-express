/*========= PRODUCTS =========*/

export const selectAllProducts = `select p.name, p.slug, p.size, c.name as category_name, c.slug as category_slug, p.short_description, p.mktg_description, p.price, p.ingredients, p.created_at, p.updated_at, p.image_main, p.image_pt01
from products p
join category_product cp 
on cp.product_id = p.id
join categories c
on c.id = cp.category_id;`;

export const showProductBySlug = `select p.name, p.slug, p.size, c.name as category_name, c.slug as category_slug, p.short_description, p.mktg_description, p.price, p.ingredients, p.created_at, p.updated_at, p.image_main, p.image_pt01
from products p
join category_product cp 
on cp.product_id = p.id
join categories c
on c.id = cp.category_id
where p.slug = ?;`;

// slug validation 

export const checkIfProductBySlug = `SELECT name, slug FROM products WHERE slug = ? LIMIT 1`;

/*========= CATEGORIES ========*/

