CREATE TABLE Employee ( 

    E_ID VARCHAR2(50), 

    E_FullName VARCHAR2(100), 

    E_Address VARCHAR2(200), 

    E_IC NUMBER, 

    E_Status VARCHAR2(50), 

    E_EduLevel VARCHAR2(50), 

    E_TrainingStatus VARCHAR2(50), 

    E_Employment VARCHAR2(50), 

    E_LeaveBalance VARCHAR2(50), 

    E_Salary VARCHAR2(50), 

    CONSTRAINT Employee_pk PRIMARY KEY (E_ID) 

); 
 

CREATE TABLE Supplier ( 

    SP_ID VARCHAR2(50), 

    SP_Name VARCHAR2(100), 

    SP_ContactPerson VARCHAR2(100), 

    SP_Email VARCHAR2(100), 

    SP_Phone VARCHAR2(20), 

    SP_Street VARCHAR2(100), 

    SP_City VARCHAR2(100), 

    SP_State VARCHAR2(100), 

    SP_Zipcode NUMBER, 

    SP_Contract VARCHAR2(100), 

    CONSTRAINT Supplier_pk PRIMARY KEY (SP_ID) 

); 
 

CREATE TABLE Promotion ( 

    PROMO_ID VARCHAR2(50), 

    PROMO_Title VARCHAR2(100), 

    PROMO_Description VARCHAR2(255), 

    PROMO_StartDate DATE, 

    PROMO_EndDate DATE, 

    PROMO_DiscountPercentage NUMBER, 

    PROMO_ApplicableProduct VARCHAR2(100), 

    PROMO_MinPurchaseAmount NUMBER, 

    PROMO_MaxUsagePerCost NUMBER, 

    PROMO_IsActive VARCHAR2(10), 

    CONSTRAINT Promotion_pk PRIMARY KEY (PROMO_ID) 

); 

CREATE TABLE Store ( 

    S_ID VARCHAR2(50), 

    S_Name VARCHAR2(100), 

    S_City VARCHAR2(100), 

    S_State VARCHAR2(100), 

    S_Capacity NUMBER, 

    S_OpenTime VARCHAR2(10), 

    S_CloseTime VARCHAR2(10), 

    S_PhoneNumber VARCHAR2(20), 

    S_Email VARCHAR2(100), 

    S_OperatingDays VARCHAR2(50),

    CONSTRAINT Store_pk PRIMARY KEY (S_ID)

); 

CREATE TABLE DailySalesReport ( 

    Report_ID VARCHAR2(50), 

    Report_Date DATE, 

    Report_TotalSales VARCHAR2(100), 

    Report_TotalTransaction NUMBER, 

    Report_TotalCustomers NUMBER, 

    Report_Performance VARCHAR2(100), 

    Report_PromoEffective VARCHAR2(100), 

    Report_OpeningBalance VARCHAR2(100), 

    Report_ClosingBalance VARCHAR2(100), 

    Report_CashRegisterID VARCHAR2(50),
 
    S_ID VARCHAR2(50), 

    CONSTRAINT Report_pk PRIMARY KEY (Report_ID),

    CONSTRAINT Report_fk FOREIGN KEY (S_ID) REFERENCES Store (S_ID)
); 

CREATE TABLE Shelf ( 

    Shelf_ID VARCHAR2(50), 

    Shelf_AisleNumber VARCHAR2(50), 

    Shelf_Section VARCHAR2(50), 

    Shelf_Capacity NUMBER, 

    Shelf_OccupiedSpace NUMBER, 

    Shelf_Category VARCHAR2(50), 

    Shelf_Condition VARCHAR2(50), 

    Shelf_ProductArrangement VARCHAR2(50), 

    Shelf_LastRestockTime VARCHAR2(10), 

    Shelf_RestockFrequency VARCHAR2(50),
    
    S_ID VARCHAR2(50),

    CONSTRAINT Shelf_pk PRIMARY KEY (Shelf_ID),

    CONSTRAINT Shelf_fk FOREIGN KEY (S_ID) REFERENCES Store (S_ID)

);

CREATE TABLE Manager ( 

    M_ID VARCHAR2(50), 

    M_ManageSkill VARCHAR2(100), 

    M_TimeManageSkill VARCHAR2(100), 

    M_LeadSkill VARCHAR2(100), 

    M_CommSkill VARCHAR2(100), 

    M_WritingSkill VARCHAR2(100), 

    M_Language VARCHAR2(100), 

    M_OrgSkill VARCHAR2(100), 

    M_InternetSkill VARCHAR2(100), 

    M_ListeningSkill VARCHAR2(100), 

    E_ID VARCHAR2(50), 

    CONSTRAINT PK_Manager PRIMARY KEY (M_ID), 

    CONSTRAINT FK_Manager FOREIGN KEY (E_ID) REFERENCES Employee (E_ID) 

); 

 

CREATE TABLE StoreClerk ( 

    SC_ID VARCHAR2(50), 

    SC_CommSkill VARCHAR2(50), 

    SC_SocialSkill VARCHAR2(50), 

    SC_Language VARCHAR2(50), 

    SC_Available VARCHAR2(50), 

    SC_CustomerService VARCHAR2(50), 

    SC_TimeManageSkill VARCHAR2(50), 

    SC_OrgSkill VARCHAR2(50), 

    SC_LearningSkill VARCHAR2(50), 

    SC_QualityofWork VARCHAR2(50), 

    E_ID VARCHAR2(50), 

    CONSTRAINT PK_StoreClerk PRIMARY KEY (SC_ID), 

    CONSTRAINT FK_StoreClerk FOREIGN KEY (E_ID) REFERENCES Employee (E_ID) 

); 

 

CREATE TABLE Technician ( 

    T_ID VARCHAR2(50), 

    T_MaintenanceSkill VARCHAR2(50), 

    T_Teamwork VARCHAR2(50), 

    T_Cert VARCHAR2(50), 

    T_QualityofWork VARCHAR2(50), 

    T_TechSkill VARCHAR2(50), 

    T_MachineProf VARCHAR2(50), 

    T_Available VARCHAR2(50), 

    T_SafetyAwareness VARCHAR2(50), 

    T_Fitness VARCHAR2(50),  

    E_ID VARCHAR2(50), 

    CONSTRAINT PK_Technician PRIMARY KEY (T_ID), 

    CONSTRAINT FK_Technician FOREIGN KEY (E_ID) REFERENCES Employee (E_ID) 

); 

CREATE TABLE Feedback ( 

    FEED_ID VARCHAR2(50), 

    FEED_Date DATE, 

    FEED_Time VARCHAR2(10), 

    FEED_VehicleNumber VARCHAR2(50), 

    FEED_VehicleType VARCHAR2(50), 

    FEED_ComChannel VARCHAR2(50), 

    S_ID VARCHAR2(50),

    CONSTRAINT pk_Feedback PRIMARY KEY (FEED_ID),
 
   CONSTRAINT fk_Feedback FOREIGN KEY (S_ID) REFERENCES Store (S_ID)

); 

 

CREATE TABLE Compliment ( 

    CPI_ID VARCHAR2(50), 

    CPI_Type VARCHAR2(50), 

    CPI_Subject VARCHAR2(100), 

    CPI_Rating NUMBER, 

    CPI_Comments VARCHAR2(255), 

    CPI_PublicConsent VARCHAR2(10), 

    CPI_Response VARCHAR2(255), 

    CPI_Resolution VARCHAR2(255), 

    CPI_ResolutionStatus VARCHAR2(50), 

    CPI_FollowUp VARCHAR2(50), 

    FEED_ID VARCHAR2(50), 

    CONSTRAINT pk_Compliment PRIMARY KEY (CPI_ID), 

    CONSTRAINT fk_Compliment FOREIGN KEY (FEED_ID) REFERENCES Feedback (FEED_ID) 

); 

 

CREATE TABLE Complaint ( 

    CPO_ID VARCHAR2(50), 

    CPO_Type VARCHAR2(100), 

    CPO_Subject VARCHAR2(200), 

    CPO_Comments VARCHAR2(1000), 

    CPO_Response VARCHAR2(1000), 

    CPO_Severity VARCHAR2(50), 

    CPO_Priority VARCHAR2(50), 

    CPO_Resolution VARCHAR2(1000), 

    CPO_ResolutionStatus VARCHAR2(100), 

    CPO_FollowUp VARCHAR2(100), 
    
    FEED_ID VARCHAR2(50),

    CONSTRAINT PK_Complain PRIMARY KEY (CPO_ID), 

    CONSTRAINT fk_Complain FOREIGN KEY (FEED_ID) REFERENCES Feedback (FEED_ID) 

); 

CREATE TABLE LoyaltyProgram ( 

    LP_ID VARCHAR2(50), 

    LP_Name VARCHAR2(100), 

    LP_Description VARCHAR2(255), 

    LP_PointConversionRate VARCHAR2(50), 

    LP_MinPurchaseAmount NUMBER, 

    LP_ExpiryDate DATE, 

    LP_ApplicableProduct VARCHAR2(100), 

    LP_ApplicableCategories VARCHAR2(255), 

    LP_IsActive VARCHAR2(10), 

    LP_MembershipFee NUMBER, 

    CONSTRAINT pk_LoyaltyProgram PRIMARY KEY (LP_ID) 

); 
 
CREATE TABLE Customer ( 

    C_ID VARCHAR2(50), 

    C_FirstName VARCHAR2(100), 

    C_LastName VARCHAR2(100), 

    C_Email VARCHAR2(255), 

    C_Phone VARCHAR2(20), 

    C_Street VARCHAR2(255), 

    C_City VARCHAR2(100), 

    C_State VARCHAR2(100), 

    C_Zipcode NUMBER, 

    C_LoyaltyPoints NUMBER,

    CONSTRAINT pk_customer PRIMARY KEY (C_ID)

);

CREATE TABLE WasteDisposal ( 

    WD_ID VARCHAR2(50), 

    WD_Date DATE, 

    WD_Type VARCHAR2(50), 

    WD_Quantity VARCHAR2(50), 

    WD_Reason VARCHAR2(50), 

    WD_Recycling_Percentage VARCHAR2(50), 

    WD_Equipment VARCHAR2(50), 

    WD_Method VARCHAR2(50), 

    WD_Cost VARCHAR2(50), 

    WD_Status VARCHAR2(50),

    S_ID VARCHAR2(50), 

    CONSTRAINT PK_WasteDisposal PRIMARY KEY (WD_ID),

    CONSTRAINT FK_WasteDisposal2 FOREIGN KEY (S_ID) REFERENCES Store (S_ID)
 
);

CREATE TABLE Payment ( 

    PY_ID VARCHAR2(50), 

    PY_Date DATE, 

    PY_Time VARCHAR2(10), 

    PY_TotalAmount FLOAT, 

    PY_Method VARCHAR2(50), 

    PY_InvoiceNumber VARCHAR2(50), 

    PY_TotalChange FLOAT, 

    PY_DiscountApplied NUMBER, 

    PY_TaxAmount FLOAT, 

    PY_NetAmount FLOAT,

    E_ID VARCHAR2(50),

    SP_ID VARCHAR2(50),

    C_ID VARCHAR2(50),

    S_ID VARCHAR2(50), 

    LP_ID VARCHAR2 (50),

    CONSTRAINT PK_Payment PRIMARY KEY (PY_ID),

    CONSTRAINT FK_Payment FOREIGN KEY (E_ID) REFERENCES Employee (E_ID),

    CONSTRAINT FK_Payment2 FOREIGN KEY (SP_ID) REFERENCES Supplier (SP_ID),

    CONSTRAINT FK_Payment3 FOREIGN KEY (C_ID) REFERENCES Customer (C_ID),

    CONSTRAINT FK_Payment4 FOREIGN KEY (LP_ID) REFERENCES LoyaltyProgram (LP_ID)

);
 
CREATE TABLE Product ( 

    P_ID VARCHAR2(50), 

    P_Name VARCHAR2(100), 

    P_Category VARCHAR2(100), 

    P_Price VARCHAR2(50), 

    P_StockQuantity NUMBER, 

    P_Manufacturer VARCHAR2(100), 

    P_ExpiryDate DATE, 

    P_Barcode VARCHAR2(50), 

    P_Weight VARCHAR2(50), 

    P_Size VARCHAR2(50),

    PY_ID VARCHAR2(50),

    C_ID VARCHAR2(50),

    WD_ID VARCHAR2(50),

    CONSTRAINT Product_pk PRIMARY KEY (P_ID),

    CONSTRAINT Product_fk FOREIGN KEY (PY_ID) REFERENCES Payment (PY_ID), 

    CONSTRAINT Product_fk2 FOREIGN KEY (C_ID) REFERENCES Customer (C_ID), 

    CONSTRAINT Product_fk3 FOREIGN KEY (WD_ID) REFERENCES WasteDisposal (WD_ID) 
 

);

CREATE TABLE Inventory ( 

    I_ID VARCHAR2(50), 

    I_TypeofProduct VARCHAR2(100), 

    I_Quantity NUMBER, 

    I_ReorderThreshold NUMBER, 

    I_ReorderQuantity NUMBER, 

    I_LastReorderQuantity NUMBER, 

    I_LastRestockQuantity NUMBER, 

    I_Status VARCHAR2(20), 

    I_UnitCost VARCHAR2(50), 

    I_StockCondition VARCHAR2(50), 
    
    P_ID VARCHAR2(50),

    CONSTRAINT Inventory_pk PRIMARY KEY (I_ID),
    
    CONSTRAINT Inventory_fk FOREIGN KEY (P_ID) REFERENCES Product (P_ID)

);

CREATE TABLE Maintenance ( 

    MTN_ID VARCHAR2(50), 

    MTN_Equipment VARCHAR2(100), 

    MTN_LastMaintenanceDate DATE, 

    MTN_NextMaintenanceDate DATE, 

    MTN_Type VARCHAR2(50), 

    MTN_Downtime VARCHAR2(50), 

    MTN_Resources VARCHAR2(100), 

    MTN_Cost VARCHAR2(50), 

    MTN_Status VARCHAR2(50), 

    MTN_Notes VARCHAR2(255),

    S_ID VARCHAR2(50),

    I_ID VARCHAR2(50), 

    CONSTRAINT PK_Maintenance PRIMARY KEY (MTN_ID),

    CONSTRAINT FK_Maintenance FOREIGN KEY (S_ID) REFERENCES Store (S_ID),

    CONSTRAINT FK_Maintenance2 FOREIGN KEY (I_ID) REFERENCES Inventory (I_ID)

); 


CREATE TABLE DiscountCoupon ( 

    DC_ID VARCHAR2(50), 

    DC_Code VARCHAR2(50), 

    DC_DiscountPercentage NUMBER, 

    DC_MinPurchaseAmount NUMBER, 

    DC_MaxUsage NUMBER, 

    DC_ExpiryDate DATE, 

    DC_ApplicableProduct VARCHAR2(100), 

    DC_ApplicableCategories VARCHAR2(100), 

    DC_IsActive VARCHAR2(10), 

    DC_UsageCount NUMBER, 

    C_ID VARCHAR2(50),

    E_ID VARCHAR2(50),

    S_ID VARCHAR2(50),

    P_ID VARCHAR2 (50),

    CONSTRAINT PK_DiscountCoupon PRIMARY KEY (DC_ID),

    CONSTRAINT FK_DiscountCoupon FOREIGN KEY (C_ID) REFERENCES Customer (C_ID),

    CONSTRAINT FK_DiscountCoupon2 FOREIGN KEY (E_ID) REFERENCES Employee (E_ID), 

    CONSTRAINT FK_DiscountCoupon3 FOREIGN KEY (S_ID) REFERENCES Store (S_ID), 

    CONSTRAINT FK_DiscountCoupon4 FOREIGN KEY (P_ID) REFERENCES Product (P_ID) 
 
); 

CREATE TABLE SecurityCamera (

    SEC_ID VARCHAR2(50),

    SEC_Location VARCHAR2(100),

    SEC_InstallationDate DATE,

    SEC_Resolution VARCHAR2(50),

    SEC_FieldOfView VARCHAR2(50),

    SEC_Model VARCHAR2(50),

    SEC_Status VARCHAR2(50),

    SEC_MaintenanceSchedule VARCHAR2(100),

    SEC_LastMaintenanceSchedule VARCHAR2(100),

    SEC_RecordingCapacity VARCHAR2(50),

    I_ID VARCHAR2(50),

    S_ID VARCHAR2(50),

    WD_ID VARCHAR2(50),

    CONSTRAINT pk_SecurityCamera PRIMARY KEY (Sec_ID),

    CONSTRAINT fk_SecurityCamera FOREIGN KEY (I_ID) REFERENCES Inventory (I_ID),

    CONSTRAINT fk_SecurityCamera2 FOREIGN KEY (S_ID) REFERENCES Store (S_ID),

    CONSTRAINT fk_SecurityCamera3 FOREIGN KEY (WD_ID) REFERENCES WasteDisposal (WD_ID)

); 

CREATE TABLE Payment_DiscountCoupon(

    PY_ID VARCHAR2(50),

    DC_ID VARCHAR2(50),

    CONSTRAINT pk_PaymentDiscountCoupon PRIMARY KEY (PY_ID, DC_ID),

    CONSTRAINT fk_PaymentDiscountCoupon FOREIGN KEY (PY_ID) REFERENCES Payment (PY_ID),

    CONSTRAINT fk_PaymentDiscountCoupon2 FOREIGN KEY (DC_ID) REFERENCES DiscountCoupon (DC_ID)
);

CREATE TABLE Product_DiscountCoupon(

    P_ID VARCHAR2(50),

    DC_ID VARCHAR2(50),

    CONSTRAINT pk_ProductDiscountCoupon PRIMARY KEY (P_ID, DC_ID),

    CONSTRAINT fk_ProductDiscountCoupon FOREIGN KEY (P_ID) REFERENCES Product (P_ID),

    CONSTRAINT fk_ProductDiscountCoupon2 FOREIGN KEY (DC_ID) REFERENCES DiscountCoupon (DC_ID)
);

CREATE TABLE  EmployeeInventory(

    E_ID VARCHAR2(50),

    I_ID VARCHAR2(50),

    CONSTRAINT pk_EmployeeInventory PRIMARY KEY (E_ID, I_ID),

    CONSTRAINT fk_EmployeeInventory FOREIGN KEY (E_ID) REFERENCES Employee (E_ID),

    CONSTRAINT fk_EmployeeInventory2 FOREIGN KEY (I_ID) REFERENCES Inventory (I_ID)
);

CREATE TABLE  EmployeeFeedback(

    E_ID VARCHAR2(50),

    FEED_ID VARCHAR2(50),

    CONSTRAINT pk_EmployeeFeedback PRIMARY KEY (E_ID, FEED_ID),

    CONSTRAINT fk_EmployeeFeedback FOREIGN KEY (E_ID) REFERENCES Employee (E_ID),

    CONSTRAINT fk_EmployeeFeedback2 FOREIGN KEY (FEED_ID) REFERENCES Feedback (FEED_ID)
);

CREATE TABLE  EmployeeCustomer(

    E_ID VARCHAR2(50),

    C_ID VARCHAR2(50),

    CONSTRAINT pk_EmployeeCustomer PRIMARY KEY (E_ID, C_ID),

    CONSTRAINT fk_EmployeeCustomer FOREIGN KEY (E_ID) REFERENCES Employee (E_ID),

    CONSTRAINT fk_EmployeeSuctomer2 FOREIGN KEY (C_ID) REFERENCES Customer (C_ID)
);

CREATE TABLE  EmployeePromotion(

    E_ID VARCHAR2(50),

    PROMO_ID VARCHAR2(50),

    CONSTRAINT pk_EmployeePromotion PRIMARY KEY (E_ID, PROMO_ID),

    CONSTRAINT fk_EmployeePromotion FOREIGN KEY (E_ID) REFERENCES Employee (E_ID),

    CONSTRAINT fk_EmployeePromotion2 FOREIGN KEY (PROMO_ID) REFERENCES Promotion (PROMO_ID)
);

CREATE TABLE Employee_DiscountCoupon(

    E_ID VARCHAR2(50),

    DC_ID VARCHAR2(50),

    CONSTRAINT pk_EmployeeDiscountCoupon PRIMARY KEY (E_ID, DC_ID),

    CONSTRAINT fk_EmployeeDiscountCoupon FOREIGN KEY (E_ID) REFERENCES Employee (E_ID),

    CONSTRAINT fk_EmployeeDiscountCoupon2 FOREIGN KEY (DC_ID) REFERENCES DiscountCoupon (DC_ID)
);

CREATE TABLE  EmployeeShelf(

    E_ID VARCHAR2(50),

    Shelf_ID VARCHAR2(50),

    CONSTRAINT pk_EmployeeShelf PRIMARY KEY (E_ID, Shelf_ID),

    CONSTRAINT fk_EmployeeShelf FOREIGN KEY (E_ID) REFERENCES Employee (E_ID),

    CONSTRAINT fk_EmployeeShelf2 FOREIGN KEY (Shelf_ID) REFERENCES Shelf (Shelf_ID)
);

CREATE TABLE  EmployeeStore(

    E_ID VARCHAR2(50),

    S_ID VARCHAR2(50),

    CONSTRAINT pk_EmployeeStore PRIMARY KEY (E_ID, S_ID),

    CONSTRAINT fk_EmployeeStore FOREIGN KEY (E_ID) REFERENCES Employee (E_ID),

    CONSTRAINT fk_EmployeeStore2 FOREIGN KEY (S_ID) REFERENCES Store (S_ID)
);

CREATE TABLE  EmployeeMaintenance(

    E_ID VARCHAR2(50),

    MTN_ID VARCHAR2(50),

    CONSTRAINT pk_EmployeeMaintenance PRIMARY KEY (E_ID, MTN_ID),

    CONSTRAINT fk_EmployeeMaintenance FOREIGN KEY (E_ID) REFERENCES Employee (E_ID),

    CONSTRAINT fk_EmployeeMaintenance2 FOREIGN KEY (MTN_ID) REFERENCES Maintenance (MTN_ID)
);

CREATE TABLE  EmployeeSupplier(

    E_ID VARCHAR2(50),

    SP_ID VARCHAR2(50),

    CONSTRAINT pk_EmployeeSupplier PRIMARY KEY (E_ID, SP_ID),

    CONSTRAINT fk_EmployeeSupplier FOREIGN KEY (E_ID) REFERENCES Employee (E_ID),

    CONSTRAINT fk_EmployeeSupplier2 FOREIGN KEY (SP_ID) REFERENCES Supplier (SP_ID)
);

CREATE TABLE  EmployeeProduct(

    E_ID VARCHAR2(50),

    P_ID VARCHAR2(50),

    CONSTRAINT pk_EmployeeProduct PRIMARY KEY (E_ID, P_ID),

    CONSTRAINT fk_EmployeeProduct FOREIGN KEY (E_ID) REFERENCES Employee (E_ID),

    CONSTRAINT fk_EmployeeProduct2 FOREIGN KEY (P_ID) REFERENCES Product (P_ID)
);

CREATE TABLE  StoreInventory(

    S_ID VARCHAR2(50),

    I_ID VARCHAR2(50),

    CONSTRAINT pk_StoreInventory PRIMARY KEY (S_ID, I_ID),

    CONSTRAINT fk_StoreInventory FOREIGN KEY (S_ID) REFERENCES Store (S_ID),

    CONSTRAINT fk_StoreInventory2 FOREIGN KEY (I_ID) REFERENCES Inventory (I_ID)
);

CREATE TABLE  ShelfMaintenance(

    Shelf_ID VARCHAR2(50),

    MTN_ID VARCHAR2(50),

    CONSTRAINT pk_ShelfMaintenance PRIMARY KEY (Shelf_ID, MTN_ID),

    CONSTRAINT fk_ShelfMaintenance FOREIGN KEY (Shelf_ID) REFERENCES Shelf (Shelf_ID),

    CONSTRAINT fk_ShelfMaintenance2 FOREIGN KEY (MTN_ID) REFERENCES Maintenance (MTN_ID)
);

CREATE TABLE  Manager_StoreClerk(

    M_ID VARCHAR2(50),

    SC_ID VARCHAR2(50),

    CONSTRAINT pk_Manager_StoreClerk PRIMARY KEY (M_ID, SC_ID),

    CONSTRAINT fk_Manager_StoreClerk FOREIGN KEY (M_ID) REFERENCES Manager (M_ID),

    CONSTRAINT fk_Manager_StoreClerk2 FOREIGN KEY (SC_ID) REFERENCES StoreClerk (SC_ID)
);

CREATE TABLE  ManagerTechnician(

    M_ID VARCHAR2(50),

    T_ID VARCHAR2(50),

    CONSTRAINT pk_ManagerTechnician PRIMARY KEY (M_ID, T_ID),

    CONSTRAINT fk_ManagerTechnician FOREIGN KEY (M_ID) REFERENCES Manager (M_ID),

    CONSTRAINT fk_ManagerTechnician2 FOREIGN KEY (T_ID) REFERENCES Technician (T_ID)
);

CREATE TABLE  CustomerPromotion(

    C_ID VARCHAR2(50),

    PROMO_ID VARCHAR2(50),

    CONSTRAINT pk_CustomerPromotion PRIMARY KEY (C_ID, PROMO_ID),

    CONSTRAINT fk_CustomerPromotion FOREIGN KEY (C_ID) REFERENCES Customer (C_ID),

    CONSTRAINT fk_CustomerPromotion2 FOREIGN KEY (PROMO_ID) REFERENCES Promotion (PROMO_ID)
);

CREATE TABLE  StorePromotion(

    S_ID VARCHAR2(50),

    PROMO_ID VARCHAR2(50),

    CONSTRAINT pk_StorePromotion PRIMARY KEY (S_ID, PROMO_ID),

    CONSTRAINT fk_StorePromotion FOREIGN KEY (S_ID) REFERENCES Store (S_ID),

    CONSTRAINT fk_StorePromotion2 FOREIGN KEY (PROMO_ID) REFERENCES Promotion (PROMO_ID)
);

CREATE TABLE  ProductPromotion(

    P_ID VARCHAR2(50),

    PROMO_ID VARCHAR2(50),

    CONSTRAINT pk_ProductPromotion PRIMARY KEY (P_ID, PROMO_ID),

    CONSTRAINT fk_ProductPromotion FOREIGN KEY (P_ID) REFERENCES Product (P_ID),

    CONSTRAINT fk_ProductPromotion2 FOREIGN KEY (PROMO_ID) REFERENCES Promotion (PROMO_ID)
);

CREATE TABLE  StoreInventroy(

    S_ID VARCHAR2(50),

    I_ID VARCHAR2(50),

    CONSTRAINT pk_StoreInventroy PRIMARY KEY (S_ID, I_ID),

    CONSTRAINT fk_StoreInventroy FOREIGN KEY (S_ID) REFERENCES Store (S_ID),

    CONSTRAINT fk_StoreInventroy2 FOREIGN KEY (I_ID) REFERENCES Inventory (I_ID)
);

CREATE TABLE  SecEmployee(

    SEC_ID VARCHAR2(50),

    E_ID VARCHAR2(50),

    CONSTRAINT pk_SecEmployee PRIMARY KEY (SEC_ID, E_ID),

    CONSTRAINT fk_SecEmployee FOREIGN KEY (SEC_ID) REFERENCES SecurityCamera (SEC_ID),

    CONSTRAINT fk_SecEmployee2 FOREIGN KEY (E_ID) REFERENCES Employee (E_ID)
);

CREATE TABLE  Employee_LoyaltyProgram(

    E_ID VARCHAR2(50),

    LP_ID VARCHAR2(50),

    CONSTRAINT pk_Employee_LoyaltyProgram PRIMARY KEY (E_ID, LP_ID),

    CONSTRAINT fk_Employee_LoyaltyProgram FOREIGN KEY (E_ID) REFERENCES Employee (E_ID),

    CONSTRAINT fk_Employee_LoyaltyProgram2 FOREIGN KEY (LP_ID) REFERENCES LoyaltyProgram (LP_ID)
);

CREATE TABLE  WasteDisposal_Employee(

    WD_ID VARCHAR2(50),

    E_ID VARCHAR2(50),

    CONSTRAINT pk_WasteDisposal_Employee PRIMARY KEY (WD_ID, E_ID),

    CONSTRAINT fk_WasteDisposal_Employee FOREIGN KEY (WD_ID) REFERENCES WasteDisposal (wD_ID),

    CONSTRAINT fk_WasteDisposal_Employee2 FOREIGN KEY (E_ID) REFERENCES Employee (E_ID)
);

CREATE TABLE  SupplierProduct(

    SP_ID VARCHAR2(50),

    P_ID VARCHAR2(50),

    CONSTRAINT pk_SupplierProduct PRIMARY KEY (SP_ID, P_ID),

    CONSTRAINT fk_SupplierProduct FOREIGN KEY (SP_ID) REFERENCES Supplier (SP_ID),

    CONSTRAINT fk_SupplierProduct2 FOREIGN KEY (P_ID) REFERENCES Product (P_ID)
);

CREATE TABLE  Feedback_LP(

    FEED_ID VARCHAR2(50),

    LP_ID VARCHAR2(50),

    CONSTRAINT pk_Feedback_LP PRIMARY KEY (FEED_ID, LP_ID),

    CONSTRAINT fk_Feedback_LP FOREIGN KEY (FEED_ID) REFERENCES Feedback (FEED_ID),

    CONSTRAINT fk_Feedback_LP2 FOREIGN KEY (LP_ID) REFERENCES LoyaltyProgram (LP_ID)
);

CREATE TABLE  Promotion_Feedback(

    FEED_ID VARCHAR2(50),

    PROMO_ID VARCHAR2(50),

    CONSTRAINT pk_Promotion_Feedback PRIMARY KEY (PROMO_ID, FEED_ID),

    CONSTRAINT fk_Promotion_Feedback FOREIGN KEY (PROMO_ID) REFERENCES Promotion (PROMO_ID),

    CONSTRAINT fk_Promotion_Feedback2 FOREIGN KEY (FEED_ID) REFERENCES Feedback (FEED_ID)
);

CREATE TABLE  FeedbackShelf(

    FEED_ID VARCHAR2(50),

    Shelf_ID VARCHAR2(50),

    CONSTRAINT pk_FeedbackShelf PRIMARY KEY (FEED_ID, Shelf_ID),

    CONSTRAINT fk_FeedbackShelf FOREIGN KEY (FEED_ID) REFERENCES Feedback (FEED_ID),

    CONSTRAINT fk_FeedbackShelf2 FOREIGN KEY (Shelf_ID) REFERENCES Shelf (Shelf_ID)
);

CREATE TABLE  FeedDC(

    FEED_ID VARCHAR2(50),

    DC_ID VARCHAR2(50),

    CONSTRAINT pk_FeedDC PRIMARY KEY (FEED_ID, DC_ID),

    CONSTRAINT fk_FeedDC FOREIGN KEY (FEED_ID) REFERENCES Feedback (FEED_ID),

    CONSTRAINT fk_FeedDC2 FOREIGN KEY (DC_ID) REFERENCES DiscountCoupon (DC_ID)
);

CREATE TABLE  FeedProd(

    FEED_ID VARCHAR2(50),

    P_ID VARCHAR2(50),

    CONSTRAINT pk_FeedProd PRIMARY KEY (FEED_ID, P_ID),

    CONSTRAINT fk_FeedProd FOREIGN KEY (FEED_ID) REFERENCES Feedback (FEED_ID),

    CONSTRAINT fk_FeedProd2 FOREIGN KEY (P_ID) REFERENCES Product (P_ID)
);

CREATE TABLE  FeedPay(

    FEED_ID VARCHAR2(50),

    PY_ID VARCHAR2(50),

    CONSTRAINT pk_FeedPay PRIMARY KEY (FEED_ID, PY_ID),

    CONSTRAINT fk_FeedPay FOREIGN KEY (FEED_ID) REFERENCES Feedback (FEED_ID),

    CONSTRAINT fk_FeedPay2 FOREIGN KEY (PY_ID) REFERENCES Payment (PY_ID)
);


CREATE TABLE  DSR_DC(

    Report_ID VARCHAR2(50),

    DC_ID VARCHAR2(50),

    CONSTRAINT pk_DSR_DC PRIMARY KEY (Report_ID, DC_ID),

    CONSTRAINT fk_DSR_DC FOREIGN KEY (Report_ID) REFERENCES DailySalesReport (Report_ID),

    CONSTRAINT fk_DSR_DC2 FOREIGN KEY (DC_ID) REFERENCES DiscountCoupon (DC_ID)
);

CREATE TABLE  DSR_Promo(

    Report_ID VARCHAR2(50),

    PROMO_ID VARCHAR2(50),

    CONSTRAINT pk_DSR_Promo PRIMARY KEY (Report_ID, PROMO_ID),

    CONSTRAINT fk_DSR_Promo FOREIGN KEY (Report_ID) REFERENCES DailySalesReport (Report_ID),

    CONSTRAINT fk_DSR_Promo2 FOREIGN KEY (PROMO_ID) REFERENCES Promotion (PROMO_ID)
);

CREATE TABLE  DSR_Pay(

    Report_ID VARCHAR2(50),

    PY_ID VARCHAR2(50),

    CONSTRAINT pk_DSR_Pay PRIMARY KEY (Report_ID, PY_ID),

    CONSTRAINT fk_DSR_Pay FOREIGN KEY (Report_ID) REFERENCES DailySalesReport (Report_ID),

    CONSTRAINT fk_DSR_Pay2 FOREIGN KEY (PY_ID) REFERENCES Payment (PY_ID)
);

CREATE TABLE  DSR_LP(

    Report_ID VARCHAR2(50),

    LP_ID VARCHAR2(50),

    CONSTRAINT pk_DSR_LP PRIMARY KEY (Report_ID, LP_ID),

    CONSTRAINT fk_DSR_LP FOREIGN KEY (Report_ID) REFERENCES DailySalesReport (Report_ID),

    CONSTRAINT fk_DSR_LP2 FOREIGN KEY (LP_ID) REFERENCES LoyaltyProgram (LP_ID)
);

CREATE TABLE  DSR_prod(

    Report_ID VARCHAR2(50),

    P_ID VARCHAR2(50),

    CONSTRAINT pk_DSR_Prod PRIMARY KEY (Report_ID, P_ID),

    CONSTRAINT fk_DSR_Prod FOREIGN KEY (Report_ID) REFERENCES DailySalesReport (Report_ID),

    CONSTRAINT fk_DSR_Prod2 FOREIGN KEY (P_ID) REFERENCES Product (P_ID)
);

CREATE TABLE  DSR_Inventory(

    Report_ID VARCHAR2(50),

    I_ID VARCHAR2(50),

    CONSTRAINT pk_DSR_Inventory PRIMARY KEY (Report_ID, I_ID),

    CONSTRAINT fk_DSR_Inventory FOREIGN KEY (Report_ID) REFERENCES DailySalesReport (Report_ID),

    CONSTRAINT fk_DSR_Inventory2 FOREIGN KEY (I_ID) REFERENCES Inventory (I_ID)
);

CREATE TABLE  DSR_Supplier(

    Report_ID VARCHAR2(50),

    SP_ID VARCHAR2(50),

    CONSTRAINT pk_DSR_Supplier PRIMARY KEY (Report_ID, SP_ID),

    CONSTRAINT fk_DSR_Supplier FOREIGN KEY (Report_ID) REFERENCES DailySalesReport (Report_ID),

    CONSTRAINT fk_DSR_Supplier2 FOREIGN KEY (SP_ID) REFERENCES Supplier (SP_ID)
);

CREATE TABLE  Supplier_SEC(

    SP_ID VARCHAR2(50),

    SEC_ID VARCHAR2(50),

    CONSTRAINT pk_Supplier_SEC PRIMARY KEY (SP_ID, SEC_ID),

    CONSTRAINT fk_Supplier_SEC FOREIGN KEY (SP_ID) REFERENCES Supplier (SP_ID),

    CONSTRAINT fk_Supplier_SEC2 FOREIGN KEY (SEC_ID) REFERENCES SecurityCamera (SEC_ID)

);


CREATE TABLE  Payment_Inventory(

    PY_ID VARCHAR2(50),

    I_ID VARCHAR2(50),

    CONSTRAINT pk_Payment_Inventory PRIMARY KEY (PY_ID, I_ID),

    CONSTRAINT fk_Payment_Inventory FOREIGN KEY (PY_ID) REFERENCES Payment (PY_ID),

    CONSTRAINT fk_Payment_Inventory2 FOREIGN KEY (I_ID) REFERENCES Inventory (I_ID)

);

CREATE TABLE  Store_Customer(

    S_ID VARCHAR2(50),

    C_ID VARCHAR2(50),

    CONSTRAINT pk_Store_Customer PRIMARY KEY (S_ID, C_ID),

    CONSTRAINT fk_Store_Customer FOREIGN KEY (S_ID) REFERENCES Store (S_ID),

    CONSTRAINT fk_Store_Customer2 FOREIGN KEY (C_ID) REFERENCES Customer (C_ID)

);

CREATE TABLE  CustomerShelf(

    C_ID VARCHAR2(50),

    Shelf_ID VARCHAR2(50),

    CONSTRAINT pk_CustomerShelf PRIMARY KEY (C_ID, Shelf_ID),

    CONSTRAINT fk_CustomerShelf FOREIGN KEY (C_ID) REFERENCES Customer (C_ID),

    CONSTRAINT fk_CustomerShelf2 FOREIGN KEY (Shelf_ID) REFERENCES Shelf (Shelf_ID)

);

CREATE TABLE  Promo_Pay(

    PROMO_ID VARCHAR2(50),

    PY_ID VARCHAR2(50),

    CONSTRAINT pk_Promo_Pay PRIMARY KEY (PROMO_ID, PY_ID),

    CONSTRAINT fk_Promo_Pay FOREIGN KEY (PROMO_ID) REFERENCES Promotion (PROMO_ID),

    CONSTRAINT fk_Promo_Pay2 FOREIGN KEY (PY_ID) REFERENCES Payment (PY_ID)

);

CREATE TABLE  LP_Prod(

    LP_ID VARCHAR2(50),

    P_ID VARCHAR2(50),

    CONSTRAINT pk_LP_Prod PRIMARY KEY (LP_ID, P_ID),

    CONSTRAINT fk_LP_Prod FOREIGN KEY (LP_ID) REFERENCES LoyaltyProgram (LP_ID),

    CONSTRAINT fk_LP_Prod2 FOREIGN KEY (P_ID) REFERENCES Product (P_ID)

);

CREATE TABLE  Pay_Shelf(

    PY_ID VARCHAR2(50),

    Shelf_ID VARCHAR2(50),

    CONSTRAINT pk_Pay_Shelf PRIMARY KEY (PY_ID, Shelf_ID),

    CONSTRAINT fk_Pay_Shelf FOREIGN KEY (PY_ID) REFERENCES Payment (PY_ID),

    CONSTRAINT fk_Pay_Shelf2 FOREIGN KEY (Shelf_ID) REFERENCES Shelf (Shelf_ID)

);

CREATE TABLE  Pay_SEC(

    PY_ID VARCHAR2(50),

    SEC_ID VARCHAR2(50),

    CONSTRAINT pk_Pay_SEC PRIMARY KEY (PY_ID, SEC_ID),

    CONSTRAINT fk_Pay_SEC FOREIGN KEY (PY_ID) REFERENCES Payment (PY_ID),

    CONSTRAINT fk_Pay_SEC2 FOREIGN KEY (SEC_ID) REFERENCES SecurityCamera (SEC_ID)

);

CREATE TABLE  MTN_SEC(

    MTN_ID VARCHAR2(50),

    SEC_ID VARCHAR2(50),

    CONSTRAINT pk_MTN_SEC PRIMARY KEY (MTN_ID, SEC_ID),

    CONSTRAINT fk_MTN_SEC FOREIGN KEY (MTN_ID) REFERENCES Maintenance (MTN_ID),

    CONSTRAINT fk_MTN_SEC2 FOREIGN KEY (SEC_ID) REFERENCES SecurityCamera (SEC_ID)

);


CREATE TABLE  Inven_Prod(

    I_ID VARCHAR2(50),

    P_ID VARCHAR2(50),

    CONSTRAINT pk_Inven_Prod PRIMARY KEY (I_ID, P_ID),

    CONSTRAINT fk_Inven_Prod FOREIGN KEY (I_ID) REFERENCES Inventory (I_ID),

    CONSTRAINT fk_Inven_Prod2 FOREIGN KEY (P_ID) REFERENCES Product (P_ID)

);

CREATE TABLE  LP_Store(

    LP_ID VARCHAR2(50),

    S_ID VARCHAR2(50),

    CONSTRAINT pk_LP_Store PRIMARY KEY (LP_ID, S_ID),

    CONSTRAINT fk_LP_Store FOREIGN KEY (LP_ID) REFERENCES LoyaltyProgram (LP_ID),

    CONSTRAINT fk_LP_Store2 FOREIGN KEY (S_ID) REFERENCES Store (S_ID)

);

CREATE TABLE  Shelf_Prod(

    Shelf_ID VARCHAR2(50),

    P_ID VARCHAR2(50),

    CONSTRAINT pk_Shelf_Prod PRIMARY KEY (Shelf_ID, P_ID),

    CONSTRAINT fk_Shelf_Prod FOREIGN KEY (Shelf_ID) REFERENCES Shelf (Shelf_ID),

    CONSTRAINT fk_Shelf_Prod2 FOREIGN KEY (P_ID) REFERENCES Product (P_ID)

);

CREATE TABLE  Customer_LP(

    C_ID VARCHAR2(50),

    LP_ID VARCHAR2(50),

    CONSTRAINT pk_Customer_LP PRIMARY KEY (C_ID, LP_ID),

    CONSTRAINT fk_Customer_LP FOREIGN KEY (C_ID) REFERENCES Customer (C_ID),

    CONSTRAINT fk_Custoemr_LP2 FOREIGN KEY (LP_ID) REFERENCES LoyaltyProgram (LP_ID)
);

CREATE TABLE  StoreSupplier(

    S_ID VARCHAR2(50),

    SP_ID VARCHAR2(50),

    CONSTRAINT pk_StoreSupplier PRIMARY KEY (S_ID, SP_ID),

    CONSTRAINT fk_StoreSupplier FOREIGN KEY (S_ID) REFERENCES Store (S_ID),

    CONSTRAINT fk_StoreSupplier2 FOREIGN KEY (SP_ID) REFERENCES Supplier (SP_ID)
);

CREATE TABLE PaymentWD(

    PY_ID VARCHAR2(50),

    WD_ID VARCHAR2(50),

    CONSTRAINT pk_PaymentWD PRIMARY KEY (PY_ID, WD_ID),

    CONSTRAINT fk_PaymentWD FOREIGN KEY (PY_ID) REFERENCES Payment (PY_ID),

    CONSTRAINT fk_PaymentWD2 FOREIGN KEY (WD_ID) REFERENCES WasteDisposal (WD_ID)

);

CREATE TABLE PaymentMTN(

    PY_ID VARCHAR2(50),

    MTN_ID VARCHAR2(50),

    CONSTRAINT pk_PaymentMTN PRIMARY KEY (PY_ID, MTN_ID),

    CONSTRAINT fk_PaymentMTN FOREIGN KEY (PY_ID) REFERENCES Payment (PY_ID),

    CONSTRAINT fk_PaymentMTN2 FOREIGN KEY (MTN_ID) REFERENCES Maintenance (MTN_ID)

);

CREATE TABLE  StoreProduct(

    S_ID VARCHAR2(50),

    P_ID VARCHAR2(50),

    CONSTRAINT pk_StoreProduct PRIMARY KEY (S_ID, P_ID),

    CONSTRAINT fk_StoreProduct FOREIGN KEY (S_ID) REFERENCES Store (S_ID),

    CONSTRAINT fk_StoreProduct2 FOREIGN KEY (P_ID) REFERENCES Product (P_ID)

);
