SET PAGESIZE 50000
SET LINESIZE 200

SELECT
    e.E_FullName AS "Employee Name",
    e.E_IC AS "Employee IC",
    m.M_ID AS "Manager ID",
    m.M_ManageSkill AS "Manage Skill",
    sc.SC_ID AS "StoreClerk ID",
    sc.SC_CommSkill AS "Communiction Skill",
    t.T_ID AS "Technician ID",
    t.T_MaintenanceSkill AS "Maintenance Skill",
    s.S_ID AS "Store ID",
    s.S_Name AS "Store Name",
    sec.SEC_ID AS "SecurityCamera ID",
    sec.SEC_Location AS "Camera Location"
FROM 
    Employee e
JOIN
    Manager m ON e.E_ID = m.E_ID
JOIN
    Manager_StoreClerk msc ON m.M_ID = msc.M_ID
JOIN
    StoreClerk sc ON msc.SC_ID = sc.SC_ID
JOIN
    ManagerTechnician mt ON m.M_ID = mt.M_ID
JOIN
    Technician t ON mt.T_ID = t.T_ID
JOIN
    EmployeeStore es ON e.E_ID = es.E_ID
JOIN
    Store s ON es.S_ID = s.S_ID
JOIN
    SecEmployee sece ON e.E_ID = sece.E_ID
JOIN
    SecurityCamera sec ON sece.SEC_ID = sec.SEC_ID
WHERE
     e.E_EduLevel = 'Bachelor Degree'
     AND s.S_Capacity >= 100
     AND sec.SEC_Status = 'Active';

    