SET PAGESIZE 100
SET LINESIZE 100

SELECT 
    promo.PROMO_Title AS "Promotion Title",
    COUNT(cpi.CPI_Comments) AS "Compliments",
    COUNT(cpo.CPO_Comments) AS "Complaints"
FROM 
    Promotion promo
LEFT JOIN
    Promotion_Feedback promofeed ON promo.PROMO_ID = promofeed.PROMO_ID
LEFT JOIN 
    Feedback feed ON promofeed.FEED_ID = feed.FEED_ID
LEFT JOIN 
    Compliment cpi ON feed.FEED_ID = cpi.FEED_ID
LEFT JOIN
    Complaint cpo ON feed.FEED_ID = cpo.FEED_ID
WHERE
    cpi.CPI_Rating = '5'
    OR cpo.CPO_Severity = 'High'
GROUP BY 
    promo.PROMO_Title;


