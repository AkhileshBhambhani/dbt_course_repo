with mart_fullmoon_reviews as (
    SELECT * FROM {{ref('mart_fullmoon_reviews')}}
)

SELECT is_full_moon
, review_sentiment, count(*)
FROM mart_fullmoon_reviews
GROUP BY is_full_moon, review_sentiment
ORDER BY is_full_moon, review_sentiment