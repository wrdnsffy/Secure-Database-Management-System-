SET PAGESIZE 50000
SET LINESIZE 200

SELECT 
    py.PY_TotalAmount AS "Total Amount",
    e.E_ID AS "Employee ID",
    sp.SP_ID AS "Supplier ID",
    c.C_ID AS "Customer ID",
    s.S_ID AS "Store ID",
    lp.LP_ID AS "Loyalty Program ID",
    wd.WD_ID AS "Waste Disposal ID",
    mtn.MTN_ID AS "Maintenance ID"
FROM 
    Payment py
JOIN 
    Employee e ON py.E_ID = e.E_ID
JOIN 
    Supplier sp ON py.SP_ID = sp.SP_ID
JOIN 
    Customer c ON py.C_ID = c.C_ID
JOIN 
    Store s ON py.S_ID = s.S_ID
JOIN 
    LoyaltyProgram lp ON py.LP_ID = lp.LP_ID
JOIN 
    PaymentWD pwd ON py.PY_ID = pwd.PY_ID
JOIN 
    WasteDisposal wd ON pwd.WD_ID = wd.WD_ID
JOIN 
    PaymentMTN pmtn ON py.PY_ID = pmtn.PY_ID
JOIN 
    Maintenance mtn ON pmtn.MTN_ID = mtn.MTN_ID
WHERE 
    py.PY_TotalAmount > 100
    AND e.E_Status = 'Active'
    AND c.C_LoyaltyPoints > 50
    AND lp.LP_isActive = 'Active'
ORDER BY 
    py.PY_TotalAmount DESC;