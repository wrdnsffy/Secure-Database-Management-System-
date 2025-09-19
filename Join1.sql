SET PAGESIZE 100
SET LINESIZE 200

SELECT 
    dc.DC_Code AS "DiscountCoupon Code", 
    p.P_Name AS "Product Name"
FROM 
    DiscountCoupon dc
JOIN 
    Product_DiscountCoupon pdc ON dc.DC_ID = pdc.DC_ID
JOIN 
    Product p ON pdc.P_ID = p.P_ID;