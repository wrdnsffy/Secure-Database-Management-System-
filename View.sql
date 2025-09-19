SET PAGESIZE 50000
SET LINESIZE 200

CREATE VIEW SalesReport AS
SELECT 
     dsr.Report_ID, 
     i.I_ID, 
     py.PY_ID
FROM 
    DailySalesReport dsr
JOIN
    DSR_Inventory dsri ON dsr.Report_ID = dsri.Report_ID
JOIN
    Inventory i ON dsri.I_ID = i.I_ID
JOIN
    DSR_Pay dsrpy ON dsr.Report_ID = dsrpy.Report_ID
JOIN
    Payment py ON dsrpy.PY_ID = py.PY_ID
WHERE
    dsr.Report_TotalCustomers > 35; 