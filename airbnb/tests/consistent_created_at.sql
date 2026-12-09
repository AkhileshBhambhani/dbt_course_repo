SELECT r.listing_id, r.review_date, l.listing_name, l.created_at
FROM {{ref('fct_reviews')}} r
JOIN {{ref('dim_listings_cleansed')}} l on r.listing_id = l.listing_id
WHERE r.review_date < l.created_at