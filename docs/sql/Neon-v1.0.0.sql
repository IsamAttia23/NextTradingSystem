-- NextTradingSystem v1.0.0: 25 EF Core migrations, idempotent.
-- Apply to the main database and each registered store database during maintenance.
-- Schema upgrade only; this file does not copy your local application data.

CREATE TABLE IF NOT EXISTS "__EFMigrationsHistory" (
    "MigrationId" character varying(150) NOT NULL,
    "ProductVersion" character varying(32) NOT NULL,
    CONSTRAINT "PK___EFMigrationsHistory" PRIMARY KEY ("MigrationId")
);

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
        IF NOT EXISTS(SELECT 1 FROM pg_namespace WHERE nspname = 'security') THEN
            CREATE SCHEMA security;
        END IF;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "Accounts" (
        "Id" uuid NOT NULL,
        "Name" character varying(150) NOT NULL,
        "ParentId" uuid,
        "AccountType" integer NOT NULL,
        "Balance" numeric(15,2) NOT NULL,
        "IsActive" boolean NOT NULL,
        "Code" text NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_Accounts" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Accounts_Accounts_ParentId" FOREIGN KEY ("ParentId") REFERENCES "Accounts" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "Branches" (
        "Id" uuid NOT NULL,
        "Name" character varying(150) NOT NULL,
        "Address" text,
        "Phone" text,
        "IsActive" boolean NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_Branches" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "Categories" (
        "Id" uuid NOT NULL,
        "Name" character varying(150) NOT NULL,
        "ParentId" uuid,
        "Description" text,
        "ImageUrl" text,
        "IsActive" boolean NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        "DeletedAt" timestamp with time zone,
        "DeletedBy" uuid,
        "DeletionReason" text,
        CONSTRAINT "PK_Categories" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Categories_Categories_ParentId" FOREIGN KEY ("ParentId") REFERENCES "Categories" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "JournalEntries" (
        "Id" uuid NOT NULL,
        "EntryNumber" character varying(50) NOT NULL,
        "EntryDate" date NOT NULL,
        "Description" text,
        "ReferenceType" character varying(40),
        "ReferenceId" uuid,
        "TotalDebit" numeric(15,2) NOT NULL,
        "TotalCredit" numeric(15,2) NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_JournalEntries" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE security."Permissions" (
        "Id" uuid NOT NULL,
        "Code" character varying(120) NOT NULL,
        "Module" character varying(80) NOT NULL,
        "Description" text,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_Permissions" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "RecycleBinEntries" (
        "Id" uuid NOT NULL,
        "EntityType" character varying(150) NOT NULL,
        "EntityId" uuid NOT NULL,
        "EntityDataJson" jsonb NOT NULL,
        "DeletedBy" uuid,
        "DeletedAt" timestamp with time zone NOT NULL,
        "DeleteReason" text,
        "ExpiresAt" timestamp with time zone,
        CONSTRAINT "PK_RecycleBinEntries" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE security."Roles" (
        "Id" uuid NOT NULL,
        "Description" text,
        "IsSystem" boolean NOT NULL,
        "Name" character varying(50) NOT NULL,
        "NormalizedName" character varying(256),
        "ConcurrencyStamp" text,
        CONSTRAINT "PK_Roles" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "SystemSettings" (
        "Key" character varying(150) NOT NULL,
        "ValueJson" jsonb NOT NULL,
        "Category" character varying(100) NOT NULL,
        "UpdatedAt" timestamp with time zone NOT NULL,
        CONSTRAINT "PK_SystemSettings" PRIMARY KEY ("Key")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "Tags" (
        "Id" uuid NOT NULL,
        "Name" character varying(100) NOT NULL,
        "Color" character varying(20) NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        "DeletedAt" timestamp with time zone,
        "DeletedBy" uuid,
        "DeletionReason" text,
        CONSTRAINT "PK_Tags" PRIMARY KEY ("Id")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "Units" (
        "Id" uuid NOT NULL,
        "Name" character varying(100) NOT NULL,
        "Symbol" character varying(20) NOT NULL,
        "BaseUnitId" uuid,
        "ConversionFactor" numeric(15,6) NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_Units" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Units_Units_BaseUnitId" FOREIGN KEY ("BaseUnitId") REFERENCES "Units" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE security."Users" (
        "Id" uuid NOT NULL,
        "FullName" character varying(150) NOT NULL,
        "IsActive" boolean NOT NULL,
        "LastLogin" timestamp with time zone,
        "LastInvalidLoginAttempt" timestamp with time zone,
        "CreatedOn" timestamp with time zone NOT NULL,
        "CreatedBy" text,
        "UpdatedOn" timestamp with time zone,
        "DeletedAt" timestamp with time zone,
        "DeletedBy" uuid,
        "DeletionReason" text,
        "AvatarUrl" bytea,
        "BranchId" uuid NOT NULL,
        "UserName" character varying(256),
        "NormalizedUserName" character varying(256),
        "Email" character varying(256),
        "NormalizedEmail" character varying(256),
        "EmailConfirmed" boolean NOT NULL,
        "PasswordHash" text,
        "SecurityStamp" text,
        "ConcurrencyStamp" text,
        "PhoneNumber" text,
        "PhoneNumberConfirmed" boolean NOT NULL,
        "TwoFactorEnabled" boolean NOT NULL,
        "LockoutEnd" timestamp with time zone,
        "LockoutEnabled" boolean NOT NULL,
        "AccessFailedCount" integer NOT NULL,
        CONSTRAINT "PK_Users" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Users_Branches_BranchId" FOREIGN KEY ("BranchId") REFERENCES "Branches" ("Id") ON DELETE SET NULL
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "Warehouses" (
        "Id" uuid NOT NULL,
        "Name" character varying(150) NOT NULL,
        "Code" character varying(30) NOT NULL,
        "Address" text,
        "BranchId" uuid,
        "IsDefault" boolean NOT NULL,
        "IsActive" boolean NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        "DeletedAt" timestamp with time zone,
        "DeletedBy" uuid,
        "DeletionReason" text,
        CONSTRAINT "PK_Warehouses" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Warehouses_Branches_BranchId" FOREIGN KEY ("BranchId") REFERENCES "Branches" ("Id") ON DELETE SET NULL
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "JournalLines" (
        "Id" uuid NOT NULL,
        "JournalEntryId" uuid NOT NULL,
        "AccountId" uuid NOT NULL,
        "Debit" numeric(15,2) NOT NULL,
        "Credit" numeric(15,2) NOT NULL,
        "Description" text,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_JournalLines" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_JournalLines_Accounts_AccountId" FOREIGN KEY ("AccountId") REFERENCES "Accounts" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_JournalLines_JournalEntries_JournalEntryId" FOREIGN KEY ("JournalEntryId") REFERENCES "JournalEntries" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE security."RoleClaims" (
        "Id" integer GENERATED BY DEFAULT AS IDENTITY,
        "RoleId" uuid NOT NULL,
        "ClaimType" text,
        "ClaimValue" text,
        CONSTRAINT "PK_RoleClaims" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_RoleClaims_Roles_RoleId" FOREIGN KEY ("RoleId") REFERENCES security."Roles" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE security."RolePermissions" (
        "RoleId" uuid NOT NULL,
        "PermissionId" uuid NOT NULL,
        CONSTRAINT "PK_RolePermissions" PRIMARY KEY ("RoleId", "PermissionId"),
        CONSTRAINT "FK_RolePermissions_Permissions_PermissionId" FOREIGN KEY ("PermissionId") REFERENCES security."Permissions" ("Id") ON DELETE CASCADE,
        CONSTRAINT "FK_RolePermissions_Roles_RoleId" FOREIGN KEY ("RoleId") REFERENCES security."Roles" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "Customers" (
        "Id" uuid NOT NULL,
        "Type" integer NOT NULL,
        "Name" character varying(200) NOT NULL,
        "CompanyName" text,
        "TaxNumber" text,
        "CommercialRegister" text,
        "Category" integer NOT NULL,
        "Phone" text,
        "Email" text,
        "Address" text,
        "CreditLimit" numeric(15,2) NOT NULL,
        "CurrentBalance" numeric(15,2) NOT NULL,
        "PaymentTermsDays" integer NOT NULL,
        "Notes" text,
        "IsActive" boolean NOT NULL,
        "TagId" uuid NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        "DeletedAt" timestamp with time zone,
        "DeletedBy" uuid,
        "DeletionReason" text,
        CONSTRAINT "PK_Customers" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Customers_Tags_TagId" FOREIGN KEY ("TagId") REFERENCES "Tags" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "Suppliers" (
        "Id" uuid NOT NULL,
        "Code" character varying(40),
        "Name" character varying(200) NOT NULL,
        "TaxNumber" text,
        "Phone" text,
        "Email" text,
        "Address" text,
        "CurrentBalance" numeric(15,2) NOT NULL,
        "PaymentTermsDays" integer NOT NULL,
        "Notes" text,
        "IsActive" boolean NOT NULL,
        "TagId" uuid NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        "DeletedAt" timestamp with time zone,
        "DeletedBy" uuid,
        "DeletionReason" text,
        CONSTRAINT "PK_Suppliers" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Suppliers_Tags_TagId" FOREIGN KEY ("TagId") REFERENCES "Tags" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "Products" (
        "Id" uuid NOT NULL,
        "Barcode" character varying(100),
        "Name" character varying(200) NOT NULL,
        "Description" text,
        "CategoryId" uuid,
        "UnitOfMeasureId" uuid,
        "CostPrice" numeric(15,2) NOT NULL,
        "RetailPrice" numeric(15,2) NOT NULL,
        "WholesalePrice" numeric(15,2) NOT NULL,
        "VipPrice" numeric(15,2) NOT NULL,
        "TaxRate" numeric(5,2) NOT NULL,
        "MinStock" numeric(15,3) NOT NULL,
        "MaxStock" numeric(15,3),
        "HasExpiry" boolean NOT NULL,
        "ImageUrl" text,
        "IsActive" boolean NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        "DeletedAt" timestamp with time zone,
        "DeletedBy" uuid,
        "DeletionReason" text,
        CONSTRAINT "PK_Products" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Products_Categories_CategoryId" FOREIGN KEY ("CategoryId") REFERENCES "Categories" ("Id") ON DELETE SET NULL,
        CONSTRAINT "FK_Products_Units_UnitOfMeasureId" FOREIGN KEY ("UnitOfMeasureId") REFERENCES "Units" ("Id") ON DELETE SET NULL
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "AuditLogs" (
        "Id" uuid NOT NULL,
        "UserId" uuid,
        "Action" integer NOT NULL,
        "EntityType" character varying(150) NOT NULL,
        "EntityId" uuid,
        "OldValuesJson" jsonb,
        "NewValuesJson" jsonb,
        "IpAddress" text,
        "UserAgent" character varying(1000),
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_AuditLogs" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_AuditLogs_Users_UserId" FOREIGN KEY ("UserId") REFERENCES security."Users" ("Id") ON DELETE SET NULL
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE security."UserClaims" (
        "Id" integer GENERATED BY DEFAULT AS IDENTITY,
        "UserId" uuid NOT NULL,
        "ClaimType" text,
        "ClaimValue" text,
        CONSTRAINT "PK_UserClaims" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_UserClaims_Users_UserId" FOREIGN KEY ("UserId") REFERENCES security."Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE security."UserLogins" (
        "LoginProvider" text NOT NULL,
        "ProviderKey" text NOT NULL,
        "ProviderDisplayName" text,
        "UserId" uuid NOT NULL,
        CONSTRAINT "PK_UserLogins" PRIMARY KEY ("LoginProvider", "ProviderKey"),
        CONSTRAINT "FK_UserLogins_Users_UserId" FOREIGN KEY ("UserId") REFERENCES security."Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE security."UserRoles" (
        "UserId" uuid NOT NULL,
        "RoleId" uuid NOT NULL,
        CONSTRAINT "PK_UserRoles" PRIMARY KEY ("UserId", "RoleId"),
        CONSTRAINT "FK_UserRoles_Roles_RoleId" FOREIGN KEY ("RoleId") REFERENCES security."Roles" ("Id") ON DELETE CASCADE,
        CONSTRAINT "FK_UserRoles_Users_UserId" FOREIGN KEY ("UserId") REFERENCES security."Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE security."UserTokens" (
        "UserId" uuid NOT NULL,
        "LoginProvider" text NOT NULL,
        "Name" text NOT NULL,
        "Value" text,
        CONSTRAINT "PK_UserTokens" PRIMARY KEY ("UserId", "LoginProvider", "Name"),
        CONSTRAINT "FK_UserTokens_Users_UserId" FOREIGN KEY ("UserId") REFERENCES security."Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "CustomerContacts" (
        "Id" uuid NOT NULL,
        "CustomerId" uuid NOT NULL,
        "Name" text NOT NULL,
        "Position" text,
        "Phone" text,
        "Email" text,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_CustomerContacts" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_CustomerContacts_Customers_CustomerId" FOREIGN KEY ("CustomerId") REFERENCES "Customers" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "SalesInvoices" (
        "Id" uuid NOT NULL,
        "InvoiceNumber" character varying(50) NOT NULL,
        "CustomerId" uuid,
        "WarehouseId" uuid NOT NULL,
        "UserId" uuid NOT NULL,
        "InvoiceDate" timestamp with time zone NOT NULL,
        "InvoiceType" integer NOT NULL,
        "SubTotal" numeric(15,2) NOT NULL,
        "DiscountAmount" numeric(15,2) NOT NULL,
        "TaxAmount" numeric(15,2) NOT NULL,
        "TotalAmount" numeric(15,2) NOT NULL,
        "PaidAmount" numeric(15,2) NOT NULL,
        "RemainingAmount" numeric(15,2) NOT NULL,
        "ChangeAmount" numeric(15,2) NOT NULL,
        "PaymentStatus" integer NOT NULL,
        "PaymentMethod" integer,
        "Status" integer NOT NULL,
        "Notes" text,
        "ParentInvoiceId" uuid,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_SalesInvoices" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_SalesInvoices_Customers_CustomerId" FOREIGN KEY ("CustomerId") REFERENCES "Customers" ("Id") ON DELETE SET NULL,
        CONSTRAINT "FK_SalesInvoices_SalesInvoices_ParentInvoiceId" FOREIGN KEY ("ParentInvoiceId") REFERENCES "SalesInvoices" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_SalesInvoices_Users_UserId" FOREIGN KEY ("UserId") REFERENCES security."Users" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_SalesInvoices_Warehouses_WarehouseId" FOREIGN KEY ("WarehouseId") REFERENCES "Warehouses" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "PurchaseOrders" (
        "Id" uuid NOT NULL,
        "Number" character varying(50) NOT NULL,
        "SupplierId" uuid NOT NULL,
        "WarehouseId" uuid NOT NULL,
        "OrderDate" date NOT NULL,
        "ExpectedDate" date,
        "Status" integer NOT NULL,
        "TotalAmount" numeric(15,2) NOT NULL,
        "Notes" text,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_PurchaseOrders" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_PurchaseOrders_Suppliers_SupplierId" FOREIGN KEY ("SupplierId") REFERENCES "Suppliers" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_PurchaseOrders_Warehouses_WarehouseId" FOREIGN KEY ("WarehouseId") REFERENCES "Warehouses" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "ProductBatches" (
        "Id" uuid NOT NULL,
        "ProductId" uuid NOT NULL,
        "BatchNumber" text NOT NULL,
        "ExpiryDate" date,
        "Quantity" numeric(15,3) NOT NULL,
        "WarehouseId" uuid NOT NULL,
        "CostPrice" numeric(15,2) NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_ProductBatches" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_ProductBatches_Products_ProductId" FOREIGN KEY ("ProductId") REFERENCES "Products" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_ProductBatches_Warehouses_WarehouseId" FOREIGN KEY ("WarehouseId") REFERENCES "Warehouses" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "StockMovements" (
        "Id" uuid NOT NULL,
        "ProductId" uuid NOT NULL,
        "WarehouseId" uuid NOT NULL,
        "Type" integer NOT NULL,
        "Quantity" numeric(15,3) NOT NULL,
        "UnitCost" numeric(15,2) NOT NULL,
        "ReferenceType" text,
        "ReferenceId" uuid,
        "Notes" text,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_StockMovements" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_StockMovements_Products_ProductId" FOREIGN KEY ("ProductId") REFERENCES "Products" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_StockMovements_Warehouses_WarehouseId" FOREIGN KEY ("WarehouseId") REFERENCES "Warehouses" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "Stocks" (
        "Id" uuid NOT NULL,
        "ProductId" uuid NOT NULL,
        "WarehouseId" uuid NOT NULL,
        "Quantity" numeric(15,3) NOT NULL,
        "ReservedQuantity" numeric(15,3) NOT NULL,
        "AverageCost" numeric(15,2) NOT NULL,
        "LastUpdated" timestamp with time zone NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_Stocks" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Stocks_Products_ProductId" FOREIGN KEY ("ProductId") REFERENCES "Products" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Stocks_Warehouses_WarehouseId" FOREIGN KEY ("WarehouseId") REFERENCES "Warehouses" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "PurchaseInvoices" (
        "Id" uuid NOT NULL,
        "InvoiceNumber" character varying(50) NOT NULL,
        "SupplierId" uuid NOT NULL,
        "WarehouseId" uuid NOT NULL,
        "PurchaseOrderId" uuid,
        "InvoiceDate" timestamp with time zone NOT NULL,
        "SubTotal" numeric(15,2) NOT NULL,
        "DiscountAmount" numeric(15,2) NOT NULL,
        "TaxAmount" numeric(15,2) NOT NULL,
        "TotalAmount" numeric(15,2) NOT NULL,
        "PaidAmount" numeric(15,2) NOT NULL,
        "RemainingAmount" numeric(15,2) NOT NULL,
        "PaymentStatus" integer NOT NULL,
        "Status" integer NOT NULL,
        "Notes" text,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_PurchaseInvoices" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_PurchaseInvoices_PurchaseOrders_PurchaseOrderId" FOREIGN KEY ("PurchaseOrderId") REFERENCES "PurchaseOrders" ("Id") ON DELETE SET NULL,
        CONSTRAINT "FK_PurchaseInvoices_Suppliers_SupplierId" FOREIGN KEY ("SupplierId") REFERENCES "Suppliers" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_PurchaseInvoices_Warehouses_WarehouseId" FOREIGN KEY ("WarehouseId") REFERENCES "Warehouses" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "PurchaseOrderItems" (
        "Id" uuid NOT NULL,
        "PurchaseOrderId" uuid NOT NULL,
        "ProductId" uuid NOT NULL,
        "Quantity" numeric(15,3) NOT NULL,
        "UnitPrice" numeric(15,2) NOT NULL,
        "Total" numeric(15,2) NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_PurchaseOrderItems" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_PurchaseOrderItems_Products_ProductId" FOREIGN KEY ("ProductId") REFERENCES "Products" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_PurchaseOrderItems_PurchaseOrders_PurchaseOrderId" FOREIGN KEY ("PurchaseOrderId") REFERENCES "PurchaseOrders" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "SalesInvoiceItems" (
        "Id" uuid NOT NULL,
        "InvoiceId" uuid NOT NULL,
        "ProductId" uuid NOT NULL,
        "Quantity" numeric(15,3) NOT NULL,
        "UnitPrice" numeric(15,2) NOT NULL,
        "UnitCost" numeric(15,2) NOT NULL,
        "DiscountAmount" numeric(15,2) NOT NULL,
        "TaxRate" numeric(5,2) NOT NULL,
        "TaxAmount" numeric(15,2) NOT NULL,
        "TotalAmount" numeric(15,2) NOT NULL,
        "ProductBatchId" uuid,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_SalesInvoiceItems" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_SalesInvoiceItems_ProductBatches_ProductBatchId" FOREIGN KEY ("ProductBatchId") REFERENCES "ProductBatches" ("Id") ON DELETE SET NULL,
        CONSTRAINT "FK_SalesInvoiceItems_Products_ProductId" FOREIGN KEY ("ProductId") REFERENCES "Products" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_SalesInvoiceItems_SalesInvoices_InvoiceId" FOREIGN KEY ("InvoiceId") REFERENCES "SalesInvoices" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "Payments" (
        "Id" uuid NOT NULL,
        "PaymentNumber" character varying(50) NOT NULL,
        "PaymentType" integer NOT NULL,
        "CustomerId" uuid,
        "SupplierId" uuid,
        "SalesInvoiceId" uuid,
        "PurchaseInvoiceId" uuid,
        "Amount" numeric(15,2) NOT NULL,
        "PaymentMethod" integer NOT NULL,
        "PaymentDate" date NOT NULL,
        "Notes" text,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_Payments" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_Payments_Customers_CustomerId" FOREIGN KEY ("CustomerId") REFERENCES "Customers" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Payments_PurchaseInvoices_PurchaseInvoiceId" FOREIGN KEY ("PurchaseInvoiceId") REFERENCES "PurchaseInvoices" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Payments_SalesInvoices_SalesInvoiceId" FOREIGN KEY ("SalesInvoiceId") REFERENCES "SalesInvoices" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_Payments_Suppliers_SupplierId" FOREIGN KEY ("SupplierId") REFERENCES "Suppliers" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE TABLE "PurchaseInvoiceItems" (
        "Id" uuid NOT NULL,
        "PurchaseInvoiceId" uuid NOT NULL,
        "ProductId" uuid NOT NULL,
        "Quantity" numeric(15,3) NOT NULL,
        "UnitPrice" numeric(15,2) NOT NULL,
        "DiscountAmount" numeric(15,2) NOT NULL,
        "TaxRate" numeric(5,2) NOT NULL,
        "TaxAmount" numeric(15,2) NOT NULL,
        "TotalAmount" numeric(15,2) NOT NULL,
        "ProductBatchId" uuid,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_PurchaseInvoiceItems" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_PurchaseInvoiceItems_ProductBatches_ProductBatchId" FOREIGN KEY ("ProductBatchId") REFERENCES "ProductBatches" ("Id") ON DELETE SET NULL,
        CONSTRAINT "FK_PurchaseInvoiceItems_Products_ProductId" FOREIGN KEY ("ProductId") REFERENCES "Products" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_PurchaseInvoiceItems_PurchaseInvoices_PurchaseInvoiceId" FOREIGN KEY ("PurchaseInvoiceId") REFERENCES "PurchaseInvoices" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_Accounts_ParentId" ON "Accounts" ("ParentId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_AuditLogs_CreatedAt" ON "AuditLogs" ("CreatedAt");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_AuditLogs_UserId" ON "AuditLogs" ("UserId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_Categories_ParentId" ON "Categories" ("ParentId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_CustomerContacts_CustomerId" ON "CustomerContacts" ("CustomerId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_Customers_TagId" ON "Customers" ("TagId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE UNIQUE INDEX "IX_JournalEntries_EntryNumber" ON "JournalEntries" ("EntryNumber");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_JournalEntries_ReferenceType_ReferenceId" ON "JournalEntries" ("ReferenceType", "ReferenceId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_JournalLines_AccountId" ON "JournalLines" ("AccountId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_JournalLines_JournalEntryId" ON "JournalLines" ("JournalEntryId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_Payments_CustomerId" ON "Payments" ("CustomerId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_Payments_PaymentDate" ON "Payments" ("PaymentDate");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE UNIQUE INDEX "IX_Payments_PaymentNumber" ON "Payments" ("PaymentNumber");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_Payments_PurchaseInvoiceId" ON "Payments" ("PurchaseInvoiceId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_Payments_SalesInvoiceId" ON "Payments" ("SalesInvoiceId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_Payments_SupplierId" ON "Payments" ("SupplierId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE UNIQUE INDEX "IX_Permissions_Code" ON security."Permissions" ("Code");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE UNIQUE INDEX "IX_ProductBatches_ProductId_WarehouseId_BatchNumber" ON "ProductBatches" ("ProductId", "WarehouseId", "BatchNumber");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_ProductBatches_WarehouseId" ON "ProductBatches" ("WarehouseId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE UNIQUE INDEX "IX_Products_Barcode" ON "Products" ("Barcode") WHERE "Barcode" IS NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_Products_CategoryId" ON "Products" ("CategoryId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_Products_UnitOfMeasureId" ON "Products" ("UnitOfMeasureId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_PurchaseInvoiceItems_ProductBatchId" ON "PurchaseInvoiceItems" ("ProductBatchId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_PurchaseInvoiceItems_ProductId" ON "PurchaseInvoiceItems" ("ProductId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_PurchaseInvoiceItems_PurchaseInvoiceId" ON "PurchaseInvoiceItems" ("PurchaseInvoiceId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE UNIQUE INDEX "IX_PurchaseInvoices_InvoiceNumber" ON "PurchaseInvoices" ("InvoiceNumber");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_PurchaseInvoices_PurchaseOrderId" ON "PurchaseInvoices" ("PurchaseOrderId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_PurchaseInvoices_SupplierId" ON "PurchaseInvoices" ("SupplierId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_PurchaseInvoices_WarehouseId" ON "PurchaseInvoices" ("WarehouseId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_PurchaseOrderItems_ProductId" ON "PurchaseOrderItems" ("ProductId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_PurchaseOrderItems_PurchaseOrderId" ON "PurchaseOrderItems" ("PurchaseOrderId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE UNIQUE INDEX "IX_PurchaseOrders_Number" ON "PurchaseOrders" ("Number");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_PurchaseOrders_SupplierId" ON "PurchaseOrders" ("SupplierId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_PurchaseOrders_WarehouseId" ON "PurchaseOrders" ("WarehouseId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_RecycleBinEntries_EntityType_EntityId" ON "RecycleBinEntries" ("EntityType", "EntityId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_RoleClaims_RoleId" ON security."RoleClaims" ("RoleId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_RolePermissions_PermissionId" ON security."RolePermissions" ("PermissionId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE UNIQUE INDEX "RoleNameIndex" ON security."Roles" ("NormalizedName");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_SalesInvoiceItems_InvoiceId" ON "SalesInvoiceItems" ("InvoiceId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_SalesInvoiceItems_ProductBatchId" ON "SalesInvoiceItems" ("ProductBatchId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_SalesInvoiceItems_ProductId" ON "SalesInvoiceItems" ("ProductId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_SalesInvoices_CustomerId" ON "SalesInvoices" ("CustomerId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE UNIQUE INDEX "IX_SalesInvoices_InvoiceNumber" ON "SalesInvoices" ("InvoiceNumber");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_SalesInvoices_ParentInvoiceId" ON "SalesInvoices" ("ParentInvoiceId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_SalesInvoices_UserId" ON "SalesInvoices" ("UserId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_SalesInvoices_WarehouseId" ON "SalesInvoices" ("WarehouseId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_StockMovements_ProductId_WarehouseId_CreatedAt" ON "StockMovements" ("ProductId", "WarehouseId", "CreatedAt");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_StockMovements_WarehouseId" ON "StockMovements" ("WarehouseId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE UNIQUE INDEX "IX_Stocks_ProductId_WarehouseId" ON "Stocks" ("ProductId", "WarehouseId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_Stocks_WarehouseId" ON "Stocks" ("WarehouseId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE UNIQUE INDEX "IX_Suppliers_Code" ON "Suppliers" ("Code") WHERE "Code" IS NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_Suppliers_TagId" ON "Suppliers" ("TagId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_Units_BaseUnitId" ON "Units" ("BaseUnitId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_UserClaims_UserId" ON security."UserClaims" ("UserId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_UserLogins_UserId" ON security."UserLogins" ("UserId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_UserRoles_RoleId" ON security."UserRoles" ("RoleId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "EmailIndex" ON security."Users" ("NormalizedEmail");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_Users_BranchId" ON security."Users" ("BranchId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE UNIQUE INDEX "UserNameIndex" ON security."Users" ("NormalizedUserName");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE INDEX "IX_Warehouses_BranchId" ON "Warehouses" ("BranchId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    CREATE UNIQUE INDEX "IX_Warehouses_Code" ON "Warehouses" ("Code");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261019140434_fix-schema') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261019140434_fix-schema', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261020083117_apply-RowVersion') THEN
    ALTER TABLE "SystemSettings" ADD "RowVersion" bytea NOT NULL DEFAULT BYTEA E'\\x';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261020083117_apply-RowVersion') THEN
    ALTER TABLE "Suppliers" ADD "RowVersion" bytea NOT NULL DEFAULT BYTEA E'\\x';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261020083117_apply-RowVersion') THEN
    ALTER TABLE "Stocks" ADD "RowVersion" bytea NOT NULL DEFAULT BYTEA E'\\x';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261020083117_apply-RowVersion') THEN
    ALTER TABLE "SalesInvoices" ADD "RowVersion" bytea NOT NULL DEFAULT BYTEA E'\\x';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261020083117_apply-RowVersion') THEN
    ALTER TABLE "PurchaseOrders" ADD "RowVersion" bytea NOT NULL DEFAULT BYTEA E'\\x';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261020083117_apply-RowVersion') THEN
    ALTER TABLE "PurchaseInvoices" ADD "RowVersion" bytea NOT NULL DEFAULT BYTEA E'\\x';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261020083117_apply-RowVersion') THEN
    ALTER TABLE "Products" ADD "RowVersion" bytea NOT NULL DEFAULT BYTEA E'\\x';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261020083117_apply-RowVersion') THEN
    ALTER TABLE "ProductBatches" ADD "RowVersion" bytea NOT NULL DEFAULT BYTEA E'\\x';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261020083117_apply-RowVersion') THEN
    ALTER TABLE "Payments" ADD "RowVersion" bytea NOT NULL DEFAULT BYTEA E'\\x';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261020083117_apply-RowVersion') THEN
    ALTER TABLE "JournalEntries" ADD "RowVersion" bytea NOT NULL DEFAULT BYTEA E'\\x';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261020083117_apply-RowVersion') THEN
    ALTER TABLE "Customers" ADD "RowVersion" bytea NOT NULL DEFAULT BYTEA E'\\x';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261020083117_apply-RowVersion') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261020083117_apply-RowVersion', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261027072142_UseApplicationManagedConcurrencyTokens') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261027072142_UseApplicationManagedConcurrencyTokens', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261102105206_ReconcileInfrastructureSchema') THEN
    DO $$ BEGIN
        IF EXISTS (SELECT 1 FROM security."Users" WHERE "NormalizedEmail" IS NOT NULL
                   GROUP BY "NormalizedEmail" HAVING COUNT(*) > 1) THEN
            RAISE EXCEPTION USING ERRCODE = '23505',
                MESSAGE = 'Duplicate normalized emails must be resolved before this migration can run.';
        END IF;
    END $$;
    ALTER TABLE "Customers" ADD COLUMN IF NOT EXISTS "AvatarUrl" bytea NULL;
    ALTER TABLE "Suppliers" ADD COLUMN IF NOT EXISTS "AvatarUrl" bytea NULL;
    CREATE UNIQUE INDEX IF NOT EXISTS "IX_StockMovements_ReferenceId_Type"
        ON "StockMovements" ("ReferenceId", "Type")
        WHERE "ReferenceType" IN ('Receipt', 'Transfer');
    CREATE UNIQUE INDEX IF NOT EXISTS "IX_Warehouses_IsDefault"
        ON "Warehouses" ("IsDefault") WHERE "IsDefault" = TRUE AND "DeletedAt" IS NULL;
    DROP INDEX IF EXISTS security."EmailIndex";
    CREATE UNIQUE INDEX "EmailIndex" ON security."Users" ("NormalizedEmail");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261102105206_ReconcileInfrastructureSchema') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261102105206_ReconcileInfrastructureSchema', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261105120000_SupportUsdProductCost') THEN
    ALTER TABLE "Products" ALTER COLUMN "CostPrice" TYPE numeric(24,8);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261105120000_SupportUsdProductCost') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261105120000_SupportUsdProductCost', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261106120000_UseProductSalePercentages') THEN
    ALTER TABLE "Products" ALTER COLUMN "RetailPrice" TYPE numeric(28,12);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261106120000_UseProductSalePercentages') THEN
    ALTER TABLE "Products" ALTER COLUMN "WholesalePrice" TYPE numeric(28,12);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261106120000_UseProductSalePercentages') THEN
    ALTER TABLE "Products" ALTER COLUMN "VipPrice" TYPE numeric(28,12);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261106120000_UseProductSalePercentages') THEN
    DO $$
    DECLARE rate numeric;
    BEGIN
        SELECT "ValueJson"::text::numeric INTO rate
        FROM "SystemSettings" WHERE "Key" = 'Currency.UsdToSdg';
        -- Without a configured rate, legacy product costs are still stored in SDG.
        rate := COALESCE(rate, 1);
        IF rate <= 0 THEN
            RAISE EXCEPTION 'Configure a positive Currency.UsdToSdg rate before converting sale prices.';
        END IF;
        IF EXISTS (SELECT 1 FROM "Products" WHERE "CostPrice" < 0
            OR ("CostPrice" = 0 AND ("RetailPrice" <> 0 OR "WholesalePrice" <> 0 OR "VipPrice" <> 0))
            OR "RetailPrice" < round("CostPrice" * rate, 2)
            OR "WholesalePrice" < round("CostPrice" * rate, 2)
            OR "VipPrice" < round("CostPrice" * rate, 2)) THEN
            RAISE EXCEPTION 'Review products with zero cost and nonzero sale prices, or sale prices below cost, before converting to percentages.';
        END IF;
        IF EXISTS (SELECT 1 FROM "Products" WHERE "CostPrice" > 0 AND
            (GREATEST("RetailPrice", "WholesalePrice", "VipPrice") / ("CostPrice" * rate) - 1) * 100 > 9999999999999.99) THEN
            RAISE EXCEPTION 'A legacy sale price requires a percentage larger than the supported input range.';
        END IF;
        UPDATE "Products" SET
            "RetailPrice" = CASE WHEN "CostPrice" = 0 THEN 0 ELSE GREATEST(0, ("RetailPrice" / ("CostPrice" * rate) - 1) * 100) END,
            "WholesalePrice" = CASE WHEN "CostPrice" = 0 THEN 0 ELSE GREATEST(0, ("WholesalePrice" / ("CostPrice" * rate) - 1) * 100) END,
            "VipPrice" = CASE WHEN "CostPrice" = 0 THEN 0 ELSE GREATEST(0, ("VipPrice" / ("CostPrice" * rate) - 1) * 100) END,
            "RowVersion" = decode(md5(random()::text || clock_timestamp()::text || "Id"::text), 'hex');
    END $$;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261106120000_UseProductSalePercentages') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261106120000_UseProductSalePercentages', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261107121526_AddAccountSecurity') THEN
    ALTER TABLE security."Users" ADD "MustChangePassword" boolean NOT NULL DEFAULT FALSE;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261107121526_AddAccountSecurity') THEN
    ALTER TABLE security."Users" ADD "RequiresAdministratorUnlock" boolean NOT NULL DEFAULT FALSE;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261107121526_AddAccountSecurity') THEN
    ALTER TABLE security."Users" ADD "TemporaryPasswordExpiresAt" timestamp with time zone;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261107121526_AddAccountSecurity') THEN
    ALTER TABLE security."Users" ADD "TemporaryPasswordUsedAt" timestamp with time zone;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261107121526_AddAccountSecurity') THEN
    CREATE TABLE security."AccountSecurityGrants" (
        "Id" uuid NOT NULL,
        "UserId" uuid NOT NULL,
        "TokenHash" character varying(64) NOT NULL,
        "Purpose" character varying(32) NOT NULL,
        "CredentialStamp" character varying(256) NOT NULL,
        "ExpiresAt" timestamp with time zone NOT NULL,
        "UsedAt" timestamp with time zone,
        CONSTRAINT "PK_AccountSecurityGrants" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_AccountSecurityGrants_Users_UserId" FOREIGN KEY ("UserId") REFERENCES security."Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261107121526_AddAccountSecurity') THEN
    CREATE TABLE security."OtpChallenges" (
        "Id" uuid NOT NULL,
        "UserId" uuid NOT NULL,
        "Purpose" integer NOT NULL,
        "SecretDigest" character varying(64) NOT NULL,
        "CredentialStamp" character varying(256) NOT NULL,
        "Email" character varying(256) NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "ExpiresAt" timestamp with time zone NOT NULL,
        "UsedAt" timestamp with time zone,
        "RevokedAt" timestamp with time zone,
        "FailedAttempts" integer NOT NULL,
        CONSTRAINT "PK_OtpChallenges" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_OtpChallenges_Users_UserId" FOREIGN KEY ("UserId") REFERENCES security."Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261107121526_AddAccountSecurity') THEN
    CREATE TABLE security."SecurityEmailMessages" (
        "Id" uuid NOT NULL,
        "UserId" uuid NOT NULL,
        "OtpChallengeId" uuid,
        "Recipient" character varying(256) NOT NULL,
        "Subject" character varying(200) NOT NULL,
        "EncryptedBody" text NOT NULL,
        "CredentialStamp" character varying(256) NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "ExpiresAt" timestamp with time zone NOT NULL,
        "NextAttemptAt" timestamp with time zone NOT NULL,
        "ClaimedUntil" timestamp with time zone,
        "SentAt" timestamp with time zone,
        "CancelledAt" timestamp with time zone,
        "Attempts" integer NOT NULL,
        CONSTRAINT "PK_SecurityEmailMessages" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_SecurityEmailMessages_Users_UserId" FOREIGN KEY ("UserId") REFERENCES security."Users" ("Id") ON DELETE CASCADE
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261107121526_AddAccountSecurity') THEN
    CREATE TABLE security."SecurityRequestWindows" (
        "Key" character varying(160) NOT NULL,
        "StartsAt" timestamp with time zone NOT NULL,
        "LastRequestAt" timestamp with time zone NOT NULL,
        "Count" integer NOT NULL,
        CONSTRAINT "PK_SecurityRequestWindows" PRIMARY KEY ("Key")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261107121526_AddAccountSecurity') THEN
    CREATE INDEX "IX_AccountSecurityGrants_ExpiresAt" ON security."AccountSecurityGrants" ("ExpiresAt");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261107121526_AddAccountSecurity') THEN
    CREATE UNIQUE INDEX "IX_AccountSecurityGrants_TokenHash" ON security."AccountSecurityGrants" ("TokenHash");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261107121526_AddAccountSecurity') THEN
    CREATE INDEX "IX_AccountSecurityGrants_UserId" ON security."AccountSecurityGrants" ("UserId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261107121526_AddAccountSecurity') THEN
    CREATE INDEX "IX_OtpChallenges_ExpiresAt" ON security."OtpChallenges" ("ExpiresAt");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261107121526_AddAccountSecurity') THEN
    CREATE INDEX "IX_OtpChallenges_UserId_Purpose_CreatedAt" ON security."OtpChallenges" ("UserId", "Purpose", "CreatedAt");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261107121526_AddAccountSecurity') THEN
    CREATE INDEX "IX_SecurityEmailMessages_SentAt_CancelledAt_NextAttemptAt" ON security."SecurityEmailMessages" ("SentAt", "CancelledAt", "NextAttemptAt");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261107121526_AddAccountSecurity') THEN
    CREATE INDEX "IX_SecurityEmailMessages_UserId" ON security."SecurityEmailMessages" ("UserId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261107121526_AddAccountSecurity') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261107121526_AddAccountSecurity', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109103423_MakeCrmReferencesOptional') THEN
    ALTER TABLE "Customers" DROP CONSTRAINT "FK_Customers_Tags_TagId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109103423_MakeCrmReferencesOptional') THEN
    ALTER TABLE "Suppliers" DROP CONSTRAINT "FK_Suppliers_Tags_TagId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109103423_MakeCrmReferencesOptional') THEN
    ALTER TABLE "Suppliers" ALTER COLUMN "TagId" DROP NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109103423_MakeCrmReferencesOptional') THEN
    ALTER TABLE "Customers" ALTER COLUMN "TagId" DROP NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109103423_MakeCrmReferencesOptional') THEN
    UPDATE "CustomerContacts" SET "Phone" = '' WHERE "Phone" IS NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109103423_MakeCrmReferencesOptional') THEN
    ALTER TABLE "CustomerContacts" ALTER COLUMN "Phone" SET NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109103423_MakeCrmReferencesOptional') THEN
    ALTER TABLE "CustomerContacts" ALTER COLUMN "CustomerId" DROP NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109103423_MakeCrmReferencesOptional') THEN
    ALTER TABLE "Customers" ADD CONSTRAINT "FK_Customers_Tags_TagId" FOREIGN KEY ("TagId") REFERENCES "Tags" ("Id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109103423_MakeCrmReferencesOptional') THEN
    ALTER TABLE "Suppliers" ADD CONSTRAINT "FK_Suppliers_Tags_TagId" FOREIGN KEY ("TagId") REFERENCES "Tags" ("Id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261109103423_MakeCrmReferencesOptional') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261109103423_MakeCrmReferencesOptional', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261115112800_AddProductPackaging') THEN
    ALTER TABLE "Products" ADD "PackagingUnitId" uuid;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261115112800_AddProductPackaging') THEN
    ALTER TABLE "Products" ADD "UnitsPerPackage" integer;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261115112800_AddProductPackaging') THEN
    CREATE INDEX "IX_Products_PackagingUnitId" ON "Products" ("PackagingUnitId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261115112800_AddProductPackaging') THEN
    ALTER TABLE "Products" ADD CONSTRAINT "FK_Products_Units_PackagingUnitId" FOREIGN KEY ("PackagingUnitId") REFERENCES "Units" ("Id") ON DELETE RESTRICT;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261115112800_AddProductPackaging') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261115112800_AddProductPackaging', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER TABLE "Payments" DROP CONSTRAINT "FK_Payments_PurchaseInvoices_PurchaseInvoiceId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    DROP INDEX "IX_Payments_PurchaseInvoiceId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER TABLE "Payments" DROP COLUMN "PurchaseInvoiceId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    DROP TABLE "PurchaseInvoiceItems";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    DROP TABLE "PurchaseInvoices";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER TABLE "SalesInvoices" RENAME TO "Invoices";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER TABLE "SalesInvoiceItems" RENAME TO "InvoiceItems";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER TABLE "Payments" RENAME COLUMN "SalesInvoiceId" TO "InvoiceId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER TABLE "Invoices" RENAME COLUMN "InvoiceType" TO "LegacyInvoiceTypeCode";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER TABLE "Invoices" ALTER COLUMN "LegacyInvoiceTypeCode" DROP NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER TABLE "Invoices" ADD "Type" integer NOT NULL DEFAULT 0;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER TABLE "Invoices" ALTER COLUMN "Type" DROP DEFAULT;
    UPDATE "StockMovements" SET "ReferenceType" = 'Invoice' WHERE "ReferenceType" = 'SalesInvoice';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER TABLE "Invoices" ADD "CreatedByFullName" character varying(200);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER TABLE "Invoices" ADD "CustomerName" character varying(200);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER TABLE "Invoices" ADD "DiscountType" integer;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER TABLE "Invoices" ADD "DiscountValue" numeric(15,2) NOT NULL DEFAULT 0.0;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER TABLE "Invoices" RENAME CONSTRAINT "PK_SalesInvoices" TO "PK_Invoices";
    ALTER TABLE "Invoices" RENAME CONSTRAINT "FK_SalesInvoices_Customers_CustomerId" TO "FK_Invoices_Customers_CustomerId";
    ALTER TABLE "Invoices" RENAME CONSTRAINT "FK_SalesInvoices_SalesInvoices_ParentInvoiceId" TO "FK_Invoices_Invoices_ParentInvoiceId";
    ALTER TABLE "Invoices" RENAME CONSTRAINT "FK_SalesInvoices_Users_UserId" TO "FK_Invoices_Users_UserId";
    ALTER TABLE "Invoices" RENAME CONSTRAINT "FK_SalesInvoices_Warehouses_WarehouseId" TO "FK_Invoices_Warehouses_WarehouseId";
    ALTER TABLE "InvoiceItems" RENAME CONSTRAINT "PK_SalesInvoiceItems" TO "PK_InvoiceItems";
    ALTER TABLE "InvoiceItems" RENAME CONSTRAINT "FK_SalesInvoiceItems_SalesInvoices_InvoiceId" TO "FK_InvoiceItems_Invoices_InvoiceId";
    ALTER TABLE "InvoiceItems" RENAME CONSTRAINT "FK_SalesInvoiceItems_ProductBatches_ProductBatchId" TO "FK_InvoiceItems_ProductBatches_ProductBatchId";
    ALTER TABLE "InvoiceItems" RENAME CONSTRAINT "FK_SalesInvoiceItems_Products_ProductId" TO "FK_InvoiceItems_Products_ProductId";
    ALTER TABLE "Payments" RENAME CONSTRAINT "FK_Payments_SalesInvoices_SalesInvoiceId" TO "FK_Payments_Invoices_InvoiceId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER INDEX "IX_SalesInvoices_CustomerId" RENAME TO "IX_Invoices_CustomerId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER INDEX "IX_SalesInvoices_InvoiceNumber" RENAME TO "IX_Invoices_InvoiceNumber";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER INDEX "IX_SalesInvoices_ParentInvoiceId" RENAME TO "IX_Invoices_ParentInvoiceId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER INDEX "IX_SalesInvoices_UserId" RENAME TO "IX_Invoices_UserId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER INDEX "IX_SalesInvoices_WarehouseId" RENAME TO "IX_Invoices_WarehouseId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER INDEX "IX_SalesInvoiceItems_InvoiceId" RENAME TO "IX_InvoiceItems_InvoiceId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER INDEX "IX_SalesInvoiceItems_ProductBatchId" RENAME TO "IX_InvoiceItems_ProductBatchId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER INDEX "IX_SalesInvoiceItems_ProductId" RENAME TO "IX_InvoiceItems_ProductId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    ALTER INDEX "IX_Payments_SalesInvoiceId" RENAME TO "IX_Payments_InvoiceId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261118122622_UnifyInvoiceSchema') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261118122622_UnifyInvoiceSchema', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261119100000_RepairInvoiceCreationColumns') THEN
    ALTER TABLE "Invoices"
        ADD COLUMN IF NOT EXISTS "CustomerName" character varying(200),
        ADD COLUMN IF NOT EXISTS "CreatedByFullName" character varying(200),
        ADD COLUMN IF NOT EXISTS "DiscountType" integer,
        ADD COLUMN IF NOT EXISTS "DiscountValue" numeric(15,2) NOT NULL DEFAULT 0;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261119100000_RepairInvoiceCreationColumns') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261119100000_RepairInvoiceCreationColumns', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261119102650_AddInvoiceConfirmationHistory') THEN
    ALTER TABLE "Invoices" ADD "LastActionAt" timestamp with time zone;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261119102650_AddInvoiceConfirmationHistory') THEN
    CREATE TABLE "InvoiceStatusHistory" (
        "Id" uuid NOT NULL,
        "InvoiceId" uuid NOT NULL,
        "OperationId" uuid NOT NULL,
        "FromStatus" integer NOT NULL,
        "ToStatus" integer NOT NULL,
        "ActionAt" timestamp with time zone NOT NULL,
        "ActorId" uuid NOT NULL,
        "ActorFullName" character varying(200) NOT NULL,
        "Reason" character varying(500),
        "PaymentAmount" numeric(15,2) NOT NULL,
        "PaymentMethod" integer,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_InvoiceStatusHistory" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_InvoiceStatusHistory_Invoices_InvoiceId" FOREIGN KEY ("InvoiceId") REFERENCES "Invoices" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_InvoiceStatusHistory_Users_ActorId" FOREIGN KEY ("ActorId") REFERENCES security."Users" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261119102650_AddInvoiceConfirmationHistory') THEN
    CREATE INDEX "IX_InvoiceStatusHistory_ActorId" ON "InvoiceStatusHistory" ("ActorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261119102650_AddInvoiceConfirmationHistory') THEN
    CREATE INDEX "IX_InvoiceStatusHistory_InvoiceId_ActionAt" ON "InvoiceStatusHistory" ("InvoiceId", "ActionAt");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261119102650_AddInvoiceConfirmationHistory') THEN
    CREATE UNIQUE INDEX "IX_InvoiceStatusHistory_InvoiceId_OperationId" ON "InvoiceStatusHistory" ("InvoiceId", "OperationId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261119102650_AddInvoiceConfirmationHistory') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261119102650_AddInvoiceConfirmationHistory', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261120033147_AddPaymentRecorderSnapshot') THEN
    ALTER TABLE "Payments" ADD "RecordedByFullName" character varying(200);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261120033147_AddPaymentRecorderSnapshot') THEN
    UPDATE "Payments" AS payment
    SET "RecordedByFullName" = history."ActorFullName"
    FROM "InvoiceStatusHistory" AS history
    WHERE history."OperationId" = payment."Id"
      AND history."InvoiceId" = payment."InvoiceId"
      AND history."PaymentAmount" = payment."Amount"
      AND history."PaymentMethod" = payment."PaymentMethod"
      AND payment."PaymentType" = 0
      AND payment."RecordedByFullName" IS NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261120033147_AddPaymentRecorderSnapshot') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261120033147_AddPaymentRecorderSnapshot', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261120192020_AddCustomerInvoiceAccounts') THEN
    DO $$
    DECLARE conflicts text;
    BEGIN
        SELECT string_agg("ReferenceType" || ':' || "ReferenceId"::text, ', ')
        INTO conflicts FROM (
            SELECT "ReferenceType", "ReferenceId" FROM "JournalEntries"
            WHERE "ReferenceId" IS NOT NULL AND "ReferenceType" IN ('Invoice', 'Payment')
            GROUP BY "ReferenceType", "ReferenceId" HAVING count(*) > 1
        ) duplicate_references;
        IF conflicts IS NOT NULL THEN
            RAISE EXCEPTION 'Review duplicate invoice/payment journal references before migration: %', conflicts;
        END IF;
    END $$;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261120192020_AddCustomerInvoiceAccounts') THEN
    ALTER TABLE "Customers" ADD "AccountId" uuid;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261120192020_AddCustomerInvoiceAccounts') THEN
    CREATE UNIQUE INDEX "UX_AutomaticPosting" ON "JournalEntries" ("ReferenceType", "ReferenceId") WHERE "ReferenceId" IS NOT NULL AND "ReferenceType" IN ('Invoice', 'Payment');
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261120192020_AddCustomerInvoiceAccounts') THEN
    CREATE UNIQUE INDEX "IX_Customers_AccountId" ON "Customers" ("AccountId") WHERE "AccountId" IS NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261120192020_AddCustomerInvoiceAccounts') THEN
    ALTER TABLE "Customers" ADD CONSTRAINT "FK_Customers_Accounts_AccountId" FOREIGN KEY ("AccountId") REFERENCES "Accounts" ("Id") ON DELETE RESTRICT;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261120192020_AddCustomerInvoiceAccounts') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261120192020_AddCustomerInvoiceAccounts', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121093105_RemoveAccountingSystem') THEN
    DELETE FROM "SystemSettings" WHERE "Key" = 'Accounting.InvoiceAccounts';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121093105_RemoveAccountingSystem') THEN
    ALTER TABLE "Customers" DROP CONSTRAINT "FK_Customers_Accounts_AccountId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121093105_RemoveAccountingSystem') THEN
    DROP TABLE "JournalLines";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121093105_RemoveAccountingSystem') THEN
    DROP TABLE "Accounts";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121093105_RemoveAccountingSystem') THEN
    DROP TABLE "JournalEntries";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121093105_RemoveAccountingSystem') THEN
    DROP INDEX "IX_Customers_AccountId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121093105_RemoveAccountingSystem') THEN
    ALTER TABLE "Customers" DROP COLUMN "AccountId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121093105_RemoveAccountingSystem') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261121093105_RemoveAccountingSystem', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    ALTER TABLE "Payments" ADD "Purpose" integer NOT NULL DEFAULT 0;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    ALTER TABLE "Payments" ADD "ReturnInvoiceId" uuid;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE TABLE "Accounts" (
        "Id" uuid NOT NULL,
        "Type" integer NOT NULL,
        "Code" character varying(32) NOT NULL,
        "Name" character varying(100) NOT NULL,
        "NormalSide" integer NOT NULL,
        "IsTechnical" boolean NOT NULL,
        CONSTRAINT "PK_Accounts" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_Accounts_NormalSide" CHECK ("NormalSide" IN (0, 1)),
        CONSTRAINT "CK_Accounts_Type" CHECK ("Type" BETWEEN 1 AND 7)
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE TABLE "CustomerDebtAccounts" (
        "Id" uuid NOT NULL,
        "CustomerId" uuid NOT NULL,
        "LastActivityAt" timestamp with time zone NOT NULL,
        "RowVersion" bytea NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_CustomerDebtAccounts" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_CustomerDebtAccounts_Customers_CustomerId" FOREIGN KEY ("CustomerId") REFERENCES "Customers" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE TABLE "LedgerEntries" (
        "Id" uuid NOT NULL,
        "OperationId" uuid NOT NULL,
        "PostingKey" character varying(160) NOT NULL,
        "RequestHash" character varying(64) NOT NULL,
        "Kind" integer NOT NULL,
        "ReferenceType" integer NOT NULL,
        "ReferenceId" uuid NOT NULL,
        "InvoiceId" uuid,
        "PaymentId" uuid,
        "EntryDate" date NOT NULL,
        "Description" character varying(500) NOT NULL,
        "ActorId" uuid NOT NULL,
        "ActorName" character varying(200) NOT NULL,
        "PostedAt" timestamp with time zone,
        "ReversesEntryId" uuid,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_LedgerEntries" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_LedgerEntries_Identifiers" CHECK ("OperationId" <> '00000000-0000-0000-0000-000000000000' AND "ReferenceId" <> '00000000-0000-0000-0000-000000000000'),
        CONSTRAINT "CK_LedgerEntries_Kind" CHECK ("Kind" BETWEEN 1 AND 6 AND "ReferenceType" BETWEEN 1 AND 4),
        CONSTRAINT "CK_LedgerEntries_PostingKey" CHECK ("PostingKey" = "Kind"::text || ':' || "ReferenceType"::text || ':' || replace("ReferenceId"::text, '-', '')),
        CONSTRAINT "CK_LedgerEntries_Reversal" CHECK (("Kind" = 6) = ("ReversesEntryId" IS NOT NULL) AND ("ReversesEntryId" IS NULL OR ("ReferenceType" = 4 AND "ReferenceId" = "ReversesEntryId"))),
        CONSTRAINT "CK_LedgerEntries_Source" CHECK (("ReferenceType" <> 1 OR "InvoiceId" IS NOT DISTINCT FROM "ReferenceId") AND ("ReferenceType" <> 2 OR "PaymentId" IS NOT DISTINCT FROM "ReferenceId")),
        CONSTRAINT "FK_LedgerEntries_Invoices_InvoiceId" FOREIGN KEY ("InvoiceId") REFERENCES "Invoices" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_LedgerEntries_LedgerEntries_ReversesEntryId" FOREIGN KEY ("ReversesEntryId") REFERENCES "LedgerEntries" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_LedgerEntries_Payments_PaymentId" FOREIGN KEY ("PaymentId") REFERENCES "Payments" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_LedgerEntries_Users_ActorId" FOREIGN KEY ("ActorId") REFERENCES security."Users" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE TABLE "DebtItems" (
        "Id" uuid NOT NULL,
        "DebtAccountId" uuid NOT NULL,
        "Kind" integer NOT NULL,
        "InvoiceId" uuid,
        "OriginalAmount" numeric(15,2) NOT NULL,
        "EffectiveDate" date NOT NULL,
        "Description" character varying(500) NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_DebtItems" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_DebtItems_Amount" CHECK ("OriginalAmount" > 0),
        CONSTRAINT "CK_DebtItems_Source" CHECK (("Kind" = 1 AND "InvoiceId" IS NOT NULL) OR ("Kind" = 2 AND "InvoiceId" IS NULL)),
        CONSTRAINT "FK_DebtItems_CustomerDebtAccounts_DebtAccountId" FOREIGN KEY ("DebtAccountId") REFERENCES "CustomerDebtAccounts" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_DebtItems_Invoices_InvoiceId" FOREIGN KEY ("InvoiceId") REFERENCES "Invoices" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE TABLE "AccountTransactions" (
        "Id" uuid NOT NULL,
        "LedgerEntryId" uuid NOT NULL,
        "Sequence" smallint NOT NULL,
        "AccountId" uuid NOT NULL,
        "CustomerId" uuid,
        "DebtItemId" uuid,
        "Description" character varying(500),
        "Debit" numeric(15,2) NOT NULL,
        "Credit" numeric(15,2) NOT NULL,
        CONSTRAINT "PK_AccountTransactions" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_AccountTransactions_Amounts" CHECK ("Debit" >= 0 AND "Credit" >= 0 AND (("Debit" > 0 AND "Credit" = 0) OR ("Credit" > 0 AND "Debit" = 0))),
        CONSTRAINT "CK_AccountTransactions_Debt" CHECK (("AccountId" = 'a1100000-0000-0000-0000-000000000004' AND "DebtItemId" IS NOT NULL AND "CustomerId" IS NOT NULL) OR ("AccountId" <> 'a1100000-0000-0000-0000-000000000004' AND "DebtItemId" IS NULL)),
        CONSTRAINT "CK_AccountTransactions_Sequence" CHECK ("Sequence" BETWEEN 1 AND 1000),
        CONSTRAINT "FK_AccountTransactions_Accounts_AccountId" FOREIGN KEY ("AccountId") REFERENCES "Accounts" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_AccountTransactions_Customers_CustomerId" FOREIGN KEY ("CustomerId") REFERENCES "Customers" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_AccountTransactions_DebtItems_DebtItemId" FOREIGN KEY ("DebtItemId") REFERENCES "DebtItems" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_AccountTransactions_LedgerEntries_LedgerEntryId" FOREIGN KEY ("LedgerEntryId") REFERENCES "LedgerEntries" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    INSERT INTO "Accounts" ("Id", "Code", "IsTechnical", "Name", "NormalSide", "Type")
    VALUES ('a1100000-0000-0000-0000-000000000001', 'SALES', FALSE, 'المبيعات', 1, 1);
    INSERT INTO "Accounts" ("Id", "Code", "IsTechnical", "Name", "NormalSide", "Type")
    VALUES ('a1100000-0000-0000-0000-000000000002', 'PURCHASES', FALSE, 'المشتريات', 0, 2);
    INSERT INTO "Accounts" ("Id", "Code", "IsTechnical", "Name", "NormalSide", "Type")
    VALUES ('a1100000-0000-0000-0000-000000000003', 'EXPENSES', FALSE, 'المنصرفات', 0, 3);
    INSERT INTO "Accounts" ("Id", "Code", "IsTechnical", "Name", "NormalSide", "Type")
    VALUES ('a1100000-0000-0000-0000-000000000004', 'RECEIVABLES', FALSE, 'الديون', 0, 4);
    INSERT INTO "Accounts" ("Id", "Code", "IsTechnical", "Name", "NormalSide", "Type")
    VALUES ('a1100000-0000-0000-0000-000000000005', 'TREASURY', FALSE, 'الخزينة', 0, 5);
    INSERT INTO "Accounts" ("Id", "Code", "IsTechnical", "Name", "NormalSide", "Type")
    VALUES ('a1100000-0000-0000-0000-000000000006', 'CUSTOMER-ADVANCES', TRUE, 'مقدمات العملاء والمستحق للرد', 1, 6);
    INSERT INTO "Accounts" ("Id", "Code", "IsTechnical", "Name", "NormalSide", "Type")
    VALUES ('a1100000-0000-0000-0000-000000000007', 'OPENING-BALANCES', TRUE, 'مقابل الأرصدة الافتتاحية', 1, 7);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE INDEX "IX_Payments_ReturnInvoiceId" ON "Payments" ("ReturnInvoiceId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    ALTER TABLE "Payments" ADD CONSTRAINT "CK_Payments_Purpose" CHECK ("Purpose" BETWEEN 0 AND 3);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE UNIQUE INDEX "IX_Accounts_Code" ON "Accounts" ("Code");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE UNIQUE INDEX "IX_Accounts_Type" ON "Accounts" ("Type");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE INDEX "IX_AccountTransactions_AccountId_LedgerEntryId" ON "AccountTransactions" ("AccountId", "LedgerEntryId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE INDEX "IX_AccountTransactions_CustomerId" ON "AccountTransactions" ("CustomerId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE INDEX "IX_AccountTransactions_DebtItemId" ON "AccountTransactions" ("DebtItemId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE UNIQUE INDEX "IX_AccountTransactions_LedgerEntryId_Sequence" ON "AccountTransactions" ("LedgerEntryId", "Sequence");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE UNIQUE INDEX "IX_CustomerDebtAccounts_CustomerId" ON "CustomerDebtAccounts" ("CustomerId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE INDEX "IX_DebtItems_DebtAccountId_EffectiveDate_Id" ON "DebtItems" ("DebtAccountId", "EffectiveDate", "Id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE UNIQUE INDEX "IX_DebtItems_InvoiceId" ON "DebtItems" ("InvoiceId") WHERE "InvoiceId" IS NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE INDEX "IX_LedgerEntries_ActorId" ON "LedgerEntries" ("ActorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE INDEX "IX_LedgerEntries_EntryDate_Id" ON "LedgerEntries" ("EntryDate", "Id");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE INDEX "IX_LedgerEntries_InvoiceId" ON "LedgerEntries" ("InvoiceId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE UNIQUE INDEX "IX_LedgerEntries_OperationId" ON "LedgerEntries" ("OperationId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE INDEX "IX_LedgerEntries_PaymentId" ON "LedgerEntries" ("PaymentId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE UNIQUE INDEX "IX_LedgerEntries_PostingKey" ON "LedgerEntries" ("PostingKey");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE UNIQUE INDEX "IX_LedgerEntries_ReversesEntryId" ON "LedgerEntries" ("ReversesEntryId") WHERE "ReversesEntryId" IS NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    ALTER TABLE "Payments" ADD CONSTRAINT "FK_Payments_Invoices_ReturnInvoiceId" FOREIGN KEY ("ReturnInvoiceId") REFERENCES "Invoices" ("Id") ON DELETE RESTRICT;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    CREATE FUNCTION "Accounting_RejectFixedAccountWrite"() RETURNS trigger LANGUAGE plpgsql AS $$
    BEGIN
        RAISE EXCEPTION 'AccountingFixedAccountsImmutable' USING ERRCODE = '23514';
    END $$;
    CREATE TRIGGER "TR_Accounts_Fixed" BEFORE INSERT OR UPDATE OR DELETE ON "Accounts"
        FOR EACH ROW EXECUTE FUNCTION "Accounting_RejectFixedAccountWrite"();

    CREATE FUNCTION "Accounting_ProtectEntry"() RETURNS trigger LANGUAGE plpgsql AS $$
    BEGIN
        IF TG_OP = 'DELETE' THEN
            RAISE EXCEPTION 'AccountingEntryImmutable' USING ERRCODE = '23514';
        END IF;
        IF OLD."PostedAt" IS NOT NULL OR NEW."PostedAt" IS NULL OR
            (to_jsonb(NEW) - ARRAY['PostedAt', 'UpdatedAt', 'UpdatedBy']) IS DISTINCT FROM
            (to_jsonb(OLD) - ARRAY['PostedAt', 'UpdatedAt', 'UpdatedBy']) THEN
            RAISE EXCEPTION 'AccountingEntryImmutable' USING ERRCODE = '23514';
        END IF;
        RETURN NEW;
    END $$;
    CREATE TRIGGER "TR_LedgerEntries_Immutable" BEFORE UPDATE OR DELETE ON "LedgerEntries"
        FOR EACH ROW EXECUTE FUNCTION "Accounting_ProtectEntry"();

    CREATE FUNCTION "Accounting_ProtectLine"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE posted timestamptz; owner_id uuid; phone text;
    BEGIN
        IF TG_OP <> 'INSERT' THEN
            RAISE EXCEPTION 'AccountingEntryImmutable' USING ERRCODE = '23514';
        END IF;
        SELECT "PostedAt" INTO posted FROM "LedgerEntries" WHERE "Id" = NEW."LedgerEntryId" FOR UPDATE;
        IF NOT FOUND OR posted IS NOT NULL THEN
            RAISE EXCEPTION 'AccountingEntryImmutable' USING ERRCODE = '23514';
        END IF;
        IF NEW."DebtItemId" IS NOT NULL THEN
            PERFORM 1 FROM "DebtItems" WHERE "Id" = NEW."DebtItemId" FOR UPDATE;
            SELECT a."CustomerId", c."Phone" INTO owner_id, phone FROM "DebtItems" d
            JOIN "CustomerDebtAccounts" a ON a."Id" = d."DebtAccountId"
            JOIN "Customers" c ON c."Id" = a."CustomerId"
            WHERE d."Id" = NEW."DebtItemId" AND c."DeletedAt" IS NULL AND c."IsActive";
            IF NOT FOUND OR owner_id IS DISTINCT FROM NEW."CustomerId" OR nullif(btrim(phone), '') IS NULL THEN
                RAISE EXCEPTION 'AccountingDebtCustomerInvalid' USING ERRCODE = '23514';
            END IF;
        END IF;
        RETURN NEW;
    END $$;
    CREATE TRIGGER "TR_AccountTransactions_Immutable" BEFORE INSERT OR UPDATE OR DELETE ON "AccountTransactions"
        FOR EACH ROW EXECUTE FUNCTION "Accounting_ProtectLine"();

    CREATE FUNCTION "Accounting_ValidateEntry"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE header "LedgerEntries"%ROWTYPE; debits numeric; credits numeric; line_count integer;
        original_count integer; cash numeric; payment_amount numeric; payment_type integer;
        payment_invoice uuid; payment_customer uuid; payment_date date;
    BEGIN
        SELECT * INTO header FROM "LedgerEntries" WHERE "Id" = NEW."Id";
        SELECT count(*), coalesce(sum("Debit"), 0), coalesce(sum("Credit"), 0)
            INTO line_count, debits, credits FROM "AccountTransactions" WHERE "LedgerEntryId" = header."Id";
        IF header."PostedAt" IS NULL OR line_count < 2 OR line_count > 1000 OR debits <> credits OR
            debits <= 0 OR debits > 9999999999999.99 THEN
            RAISE EXCEPTION 'AccountingUnbalancedEntry' USING ERRCODE = '23514';
        END IF;
        IF NOT ((header."Kind" IN (1, 4) AND header."ReferenceType" = 1) OR
            (header."Kind" IN (2, 5) AND header."ReferenceType" = 2) OR
            (header."Kind" = 3 AND header."ReferenceType" IN (3, 4)) OR
            (header."Kind" = 6 AND header."ReferenceType" = 4)) THEN
            RAISE EXCEPTION 'AccountingInvalidReference' USING ERRCODE = '23514';
        END IF;
        IF header."Kind" IN (2, 5) THEN
            SELECT "Amount", "PaymentType", "InvoiceId", "CustomerId", "PaymentDate"
                INTO payment_amount, payment_type, payment_invoice, payment_customer, payment_date
                FROM "Payments" WHERE "Id" = header."PaymentId";
            SELECT coalesce(sum("Debit" - "Credit"), 0) INTO cash FROM "AccountTransactions"
                WHERE "LedgerEntryId" = header."Id" AND "AccountId" = 'a1100000-0000-0000-0000-000000000005';
            IF payment_amount IS NULL OR payment_amount <= 0 OR payment_invoice IS DISTINCT FROM header."InvoiceId" OR
                payment_date IS DISTINCT FROM header."EntryDate" OR EXISTS (SELECT 1 FROM "AccountTransactions"
                    WHERE "LedgerEntryId" = header."Id" AND "CustomerId" IS DISTINCT FROM payment_customer) OR
                (header."Kind" = 2 AND (payment_type <> 0 OR cash <> payment_amount)) OR
                (header."Kind" = 5 AND (payment_type <> 1 OR cash <> -payment_amount)) THEN
                RAISE EXCEPTION 'AccountingPaymentMismatch' USING ERRCODE = '23514';
            END IF;
        END IF;
        IF header."ReferenceType" = 3 AND NOT EXISTS (
            SELECT 1 FROM "DebtItems" d JOIN "AccountTransactions" t ON t."DebtItemId" = d."Id"
            WHERE d."Id" = header."ReferenceId" AND d."Kind" = 2 AND t."LedgerEntryId" = header."Id"
            GROUP BY d."Id", d."OriginalAmount" HAVING sum(t."Debit" - t."Credit") = d."OriginalAmount") THEN
            RAISE EXCEPTION 'AccountingInvalidReference' USING ERRCODE = '23514';
        END IF;
        IF header."ReversesEntryId" IS NOT NULL THEN
            IF NOT EXISTS (SELECT 1 FROM "LedgerEntries" e WHERE e."Id" = header."ReversesEntryId"
                AND e."PostedAt" IS NOT NULL AND e."Kind" <> 6 AND e."EntryDate" <= header."EntryDate"
                AND e."InvoiceId" IS NOT DISTINCT FROM header."InvoiceId"
                AND e."PaymentId" IS NOT DISTINCT FROM header."PaymentId") THEN
                RAISE EXCEPTION 'AccountingReversalUnavailable' USING ERRCODE = '23514';
            END IF;
            SELECT count(*) INTO original_count FROM "AccountTransactions" WHERE "LedgerEntryId" = header."ReversesEntryId";
            IF original_count <> line_count OR EXISTS (
                SELECT "Sequence", "AccountId", "CustomerId", "DebtItemId", "Debit", "Credit"
                FROM "AccountTransactions" WHERE "LedgerEntryId" = header."ReversesEntryId"
                EXCEPT
                SELECT "Sequence", "AccountId", "CustomerId", "DebtItemId", "Credit", "Debit"
                FROM "AccountTransactions" WHERE "LedgerEntryId" = header."Id") THEN
                RAISE EXCEPTION 'AccountingReversalUnavailable' USING ERRCODE = '23514';
            END IF;
        END IF;
        RETURN NULL;
    END $$;
    CREATE CONSTRAINT TRIGGER "TR_LedgerEntries_Balanced" AFTER INSERT OR UPDATE ON "LedgerEntries"
        DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION "Accounting_ValidateEntry"();

    CREATE FUNCTION "Accounting_ValidateDebtBalance"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE balance numeric;
    BEGIN
        IF NEW."DebtItemId" IS NOT NULL THEN
            SELECT coalesce(sum(t."Debit" - t."Credit"), 0) INTO balance FROM "AccountTransactions" t
                JOIN "LedgerEntries" e ON e."Id" = t."LedgerEntryId"
                WHERE t."DebtItemId" = NEW."DebtItemId" AND e."PostedAt" IS NOT NULL;
            IF balance < 0 OR balance > 9999999999999.99 THEN
                RAISE EXCEPTION 'AccountingOverpayment' USING ERRCODE = '23514';
            END IF;
        END IF;
        RETURN NULL;
    END $$;
    CREATE CONSTRAINT TRIGGER "TR_AccountTransactions_DebtBalance" AFTER INSERT ON "AccountTransactions"
        DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION "Accounting_ValidateDebtBalance"();

    CREATE FUNCTION "Accounting_ProtectDebtItem"() RETURNS trigger LANGUAGE plpgsql AS $$
    BEGIN
        RAISE EXCEPTION 'AccountingEntryImmutable' USING ERRCODE = '23514';
    END $$;
    CREATE TRIGGER "TR_DebtItems_Immutable" BEFORE UPDATE OR DELETE ON "DebtItems"
        FOR EACH ROW EXECUTE FUNCTION "Accounting_ProtectDebtItem"();

    CREATE FUNCTION "Accounting_ProtectDebtAccount"() RETURNS trigger LANGUAGE plpgsql AS $$
    BEGIN
        IF TG_OP = 'DELETE' THEN
            RAISE EXCEPTION 'AccountingDebtAccountImmutable' USING ERRCODE = '23514';
        END IF;
        IF (to_jsonb(NEW) - ARRAY['LastActivityAt', 'RowVersion', 'UpdatedAt', 'UpdatedBy']) IS DISTINCT FROM
            (to_jsonb(OLD) - ARRAY['LastActivityAt', 'RowVersion', 'UpdatedAt', 'UpdatedBy']) THEN
            RAISE EXCEPTION 'AccountingDebtAccountImmutable' USING ERRCODE = '23514';
        END IF;
        RETURN NEW;
    END $$;
    CREATE TRIGGER "TR_CustomerDebtAccounts_Owner" BEFORE UPDATE OR DELETE ON "CustomerDebtAccounts"
        FOR EACH ROW EXECUTE FUNCTION "Accounting_ProtectDebtAccount"();
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261121105922_AddAccountingFoundation') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261121105922_AddAccountingFoundation', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261122100549_SupportInvoiceCancellationAndRefunds') THEN
        ALTER TABLE "Accounts" DISABLE TRIGGER "TR_Accounts_Fixed";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261122100549_SupportInvoiceCancellationAndRefunds') THEN
    ALTER TABLE "LedgerEntries" DROP CONSTRAINT "CK_LedgerEntries_Kind";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261122100549_SupportInvoiceCancellationAndRefunds') THEN
    ALTER TABLE "Accounts" DROP CONSTRAINT "CK_Accounts_Type";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261122100549_SupportInvoiceCancellationAndRefunds') THEN
    ALTER TABLE "InvoiceStatusHistory" ADD "RequestHash" character varying(64);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261122100549_SupportInvoiceCancellationAndRefunds') THEN
    INSERT INTO "Accounts" ("Id", "Code", "IsTechnical", "Name", "NormalSide", "Type")
    VALUES ('a1100000-0000-0000-0000-000000000008', 'CUSTOMER-REFUNDS', FALSE, 'المردودات المستحقة للعملاء', 1, 8);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261122100549_SupportInvoiceCancellationAndRefunds') THEN
    ALTER TABLE "LedgerEntries" ADD CONSTRAINT "CK_LedgerEntries_Kind" CHECK ("Kind" BETWEEN 1 AND 7 AND "ReferenceType" BETWEEN 1 AND 4);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261122100549_SupportInvoiceCancellationAndRefunds') THEN
    ALTER TABLE "Accounts" ADD CONSTRAINT "CK_Accounts_Type" CHECK ("Type" BETWEEN 1 AND 8);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261122100549_SupportInvoiceCancellationAndRefunds') THEN
        ALTER TABLE "Accounts" ENABLE TRIGGER "TR_Accounts_Fixed";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261122100549_SupportInvoiceCancellationAndRefunds') THEN
        CREATE OR REPLACE FUNCTION "Accounting_ValidateEntry"() RETURNS trigger LANGUAGE plpgsql AS $$
        DECLARE header "LedgerEntries"%ROWTYPE; debits numeric; credits numeric; line_count integer;
        original_count integer; cash numeric; payment_amount numeric; payment_type integer;
        payment_invoice uuid; payment_customer uuid; payment_date date;
        BEGIN
        SELECT * INTO header FROM "LedgerEntries" WHERE "Id" = NEW."Id";
        SELECT count(*), coalesce(sum("Debit"), 0), coalesce(sum("Credit"), 0)
        INTO line_count, debits, credits FROM "AccountTransactions" WHERE "LedgerEntryId" = header."Id";
        IF header."PostedAt" IS NULL OR line_count < 2 OR line_count > 1000 OR debits <> credits OR
        debits <= 0 OR debits > 9999999999999.99 THEN
        RAISE EXCEPTION 'AccountingUnbalancedEntry' USING ERRCODE = '23514';
        END IF;
        IF NOT ((header."Kind" IN (1, 4, 7) AND header."ReferenceType" = 1) OR
        (header."Kind" IN (2, 5) AND header."ReferenceType" = 2) OR
        (header."Kind" = 3 AND header."ReferenceType" IN (3, 4)) OR
        (header."Kind" = 6 AND header."ReferenceType" = 4)) THEN
        RAISE EXCEPTION 'AccountingInvalidReference' USING ERRCODE = '23514';
        END IF;
        IF header."Kind" IN (2, 5) THEN
        SELECT "Amount", "PaymentType", "InvoiceId", "CustomerId", "PaymentDate"
        INTO payment_amount, payment_type, payment_invoice, payment_customer, payment_date
        FROM "Payments" WHERE "Id" = header."PaymentId";
        SELECT coalesce(sum("Debit" - "Credit"), 0) INTO cash FROM "AccountTransactions"
        WHERE "LedgerEntryId" = header."Id" AND "AccountId" = 'a1100000-0000-0000-0000-000000000005';
        IF payment_amount IS NULL OR payment_amount <= 0 OR payment_invoice IS DISTINCT FROM header."InvoiceId" OR
        payment_date IS DISTINCT FROM header."EntryDate" OR EXISTS (SELECT 1 FROM "AccountTransactions"
        WHERE "LedgerEntryId" = header."Id" AND "CustomerId" IS DISTINCT FROM payment_customer) OR
        (header."Kind" = 2 AND (payment_type <> 0 OR cash <> payment_amount)) OR
        (header."Kind" = 5 AND (payment_type <> 1 OR cash <> -payment_amount)) THEN
        RAISE EXCEPTION 'AccountingPaymentMismatch' USING ERRCODE = '23514';
        END IF;
        END IF;
        IF header."ReferenceType" = 3 AND NOT EXISTS (
        SELECT 1 FROM "DebtItems" d JOIN "AccountTransactions" t ON t."DebtItemId" = d."Id"
        WHERE d."Id" = header."ReferenceId" AND d."Kind" = 2 AND t."LedgerEntryId" = header."Id"
        GROUP BY d."Id", d."OriginalAmount" HAVING sum(t."Debit" - t."Credit") = d."OriginalAmount") THEN
        RAISE EXCEPTION 'AccountingInvalidReference' USING ERRCODE = '23514';
        END IF;
        IF header."ReversesEntryId" IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM "LedgerEntries" e WHERE e."Id" = header."ReversesEntryId"
        AND e."PostedAt" IS NOT NULL AND e."Kind" <> 6 AND e."EntryDate" <= header."EntryDate"
        AND e."InvoiceId" IS NOT DISTINCT FROM header."InvoiceId"
        AND e."PaymentId" IS NOT DISTINCT FROM header."PaymentId") THEN
        RAISE EXCEPTION 'AccountingReversalUnavailable' USING ERRCODE = '23514';
        END IF;
        SELECT count(*) INTO original_count FROM "AccountTransactions" WHERE "LedgerEntryId" = header."ReversesEntryId";
        IF original_count <> line_count OR EXISTS (
        SELECT "Sequence", "AccountId", "CustomerId", "DebtItemId", "Debit", "Credit"
        FROM "AccountTransactions" WHERE "LedgerEntryId" = header."ReversesEntryId"
        EXCEPT
        SELECT "Sequence", "AccountId", "CustomerId", "DebtItemId", "Credit", "Debit"
        FROM "AccountTransactions" WHERE "LedgerEntryId" = header."Id") THEN
        RAISE EXCEPTION 'AccountingReversalUnavailable' USING ERRCODE = '23514';
        END IF;
        END IF;
        RETURN NULL;
        END $$;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261122100549_SupportInvoiceCancellationAndRefunds') THEN
        CREATE OR REPLACE FUNCTION "Accounting_ProtectLine"() RETURNS trigger LANGUAGE plpgsql AS $$
        DECLARE posted timestamptz; owner_id uuid; phone text;
        BEGIN
        IF TG_OP <> 'INSERT' THEN
        RAISE EXCEPTION 'AccountingEntryImmutable' USING ERRCODE = '23514';
        END IF;
        SELECT "PostedAt" INTO posted FROM "LedgerEntries" WHERE "Id" = NEW."LedgerEntryId" FOR UPDATE;
        IF NOT FOUND OR posted IS NOT NULL THEN
        RAISE EXCEPTION 'AccountingEntryImmutable' USING ERRCODE = '23514';
        END IF;
        IF NEW."DebtItemId" IS NOT NULL THEN
        PERFORM 1 FROM "DebtItems" WHERE "Id" = NEW."DebtItemId" FOR UPDATE;
        SELECT a."CustomerId", c."Phone" INTO owner_id, phone FROM "DebtItems" d
        JOIN "CustomerDebtAccounts" a ON a."Id" = d."DebtAccountId"
        JOIN "Customers" c ON c."Id" = a."CustomerId"
        WHERE d."Id" = NEW."DebtItemId" AND c."DeletedAt" IS NULL AND c."IsActive";
        IF NOT FOUND OR owner_id IS DISTINCT FROM NEW."CustomerId" OR nullif(btrim(phone), '') IS NULL THEN
        RAISE EXCEPTION 'AccountingDebtCustomerInvalid' USING ERRCODE = '23514';
        END IF;
        END IF;
        IF NEW."AccountId" = 'a1100000-0000-0000-0000-000000000008' THEN
        PERFORM 1 FROM "Invoices" i JOIN "LedgerEntries" e ON e."InvoiceId" = i."Id"
        WHERE e."Id" = NEW."LedgerEntryId" FOR UPDATE OF i;
        IF NOT FOUND THEN RAISE EXCEPTION 'AccountingInvalidReference' USING ERRCODE = '23514'; END IF;
        END IF;
        RETURN NEW;
        END $$;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261122100549_SupportInvoiceCancellationAndRefunds') THEN
        CREATE FUNCTION "Accounting_ValidateRefundBalance"() RETURNS trigger LANGUAGE plpgsql AS $$
        DECLARE invoice_id uuid; owner_id uuid; invoice_status integer; received numeric; balance numeric;
        BEGIN
        IF NEW."AccountId" <> 'a1100000-0000-0000-0000-000000000008' THEN RETURN NULL; END IF;
        SELECT i."Id", i."CustomerId", i."Status", i."PaidAmount" INTO invoice_id, owner_id, invoice_status, received
        FROM "Invoices" i JOIN "LedgerEntries" e ON e."InvoiceId" = i."Id" WHERE e."Id" = NEW."LedgerEntryId";
        SELECT coalesce(sum(t."Credit" - t."Debit"), 0) INTO balance FROM "AccountTransactions" t
        JOIN "LedgerEntries" e ON e."Id" = t."LedgerEntryId"
        WHERE t."AccountId" = NEW."AccountId" AND e."InvoiceId" = invoice_id AND e."PostedAt" IS NOT NULL;
        IF owner_id IS NULL OR owner_id IS DISTINCT FROM NEW."CustomerId" OR invoice_status <> 3 OR balance < 0 OR balance > received THEN
        RAISE EXCEPTION 'InvoiceRefundInvalid' USING ERRCODE = '23514';
        END IF;
        RETURN NULL;
        END $$;
        CREATE CONSTRAINT TRIGGER "TR_AccountTransactions_RefundBalance" AFTER INSERT ON "AccountTransactions"
        DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION "Accounting_ValidateRefundBalance"();
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261122100549_SupportInvoiceCancellationAndRefunds') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261122100549_SupportInvoiceCancellationAndRefunds', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261122181207_EnforcePostedSourceIntegrity') THEN
    CREATE FUNCTION "Accounting_ProtectPostedPayment"() RETURNS trigger LANGUAGE plpgsql AS $$
    BEGIN
        IF EXISTS (SELECT 1 FROM "LedgerEntries" WHERE "PaymentId" = OLD."Id" AND "PostedAt" IS NOT NULL) THEN
            RAISE EXCEPTION 'AccountingPostedPaymentImmutable' USING ERRCODE = '23514';
        END IF;
        IF TG_OP = 'DELETE' THEN RETURN OLD; END IF;
        RETURN NEW;
    END $$;
    CREATE TRIGGER "TR_Payments_PostedImmutable" BEFORE UPDATE OR DELETE ON "Payments"
        FOR EACH ROW EXECUTE FUNCTION "Accounting_ProtectPostedPayment"();

    CREATE FUNCTION "Accounting_ProtectRecognizedInvoice"() RETURNS trigger LANGUAGE plpgsql AS $$
    BEGIN
        IF EXISTS (SELECT 1 FROM "LedgerEntries" WHERE "InvoiceId" = OLD."Id" AND "Kind" = 1 AND "PostedAt" IS NOT NULL) AND
            (to_jsonb(NEW) - ARRAY['PaidAmount', 'RemainingAmount', 'PaymentStatus', 'PaymentMethod', 'Status', 'LastActionAt', 'RowVersion', 'UpdatedAt', 'UpdatedBy']) IS DISTINCT FROM
            (to_jsonb(OLD) - ARRAY['PaidAmount', 'RemainingAmount', 'PaymentStatus', 'PaymentMethod', 'Status', 'LastActionAt', 'RowVersion', 'UpdatedAt', 'UpdatedBy']) THEN
            RAISE EXCEPTION 'AccountingRecognizedInvoiceImmutable' USING ERRCODE = '23514';
        END IF;
        RETURN NEW;
    END $$;
    CREATE TRIGGER "TR_Invoices_RecognizedImmutable" BEFORE UPDATE ON "Invoices"
        FOR EACH ROW EXECUTE FUNCTION "Accounting_ProtectRecognizedInvoice"();

    CREATE FUNCTION "Accounting_ValidateInvoiceSettlement"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE i "Invoices"%ROWTYPE; receipts numeric; debt numeric;
    BEGIN
        SELECT * INTO i FROM "Invoices" WHERE "Id" = NEW."Id";
        IF NOT EXISTS (SELECT 1 FROM "LedgerEntries" WHERE "InvoiceId" = i."Id" AND "PostedAt" IS NOT NULL) THEN RETURN NULL; END IF;
        SELECT coalesce(sum("Amount"), 0) INTO receipts FROM "Payments" WHERE "InvoiceId" = i."Id" AND "PaymentType" = 0;
        IF i."CustomerId" IS NULL OR i."PaidAmount" <> receipts OR i."PaidAmount" < 0 OR i."TotalAmount" < i."PaidAmount" OR
            (i."Status" = 3 AND i."RemainingAmount" <> 0) OR
            (i."Status" <> 3 AND i."RemainingAmount" <> i."TotalAmount" - receipts) THEN
            RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
        END IF;
        IF EXISTS (SELECT 1 FROM "LedgerEntries" WHERE "InvoiceId" = i."Id" AND "Kind" = 1 AND "PostedAt" IS NOT NULL) THEN
            SELECT coalesce(sum(t."Debit" - t."Credit"), 0) INTO debt FROM "AccountTransactions" t
                JOIN "LedgerEntries" e ON e."Id" = t."LedgerEntryId" LEFT JOIN "DebtItems" d ON d."Id" = t."DebtItemId"
                WHERE t."AccountId" = 'a1100000-0000-0000-0000-000000000004' AND e."PostedAt" IS NOT NULL
                AND (e."InvoiceId" = i."Id" OR d."InvoiceId" = i."Id");
            IF debt <> i."RemainingAmount" THEN
                RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
            END IF;
        END IF;
        RETURN NULL;
    END $$;
    CREATE CONSTRAINT TRIGGER "TR_Invoices_Settlement" AFTER UPDATE ON "Invoices"
        DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION "Accounting_ValidateInvoiceSettlement"();

    CREATE FUNCTION "Accounting_ValidateOperationalEntry"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE h "LedgerEntries"%ROWTYPE; i "Invoices"%ROWTYPE; n integer;
        sales numeric; advances numeric; debts numeric; refunds numeric; cash numeric; purpose integer;
        received numeric; prior_advances numeric;
    BEGIN
        SELECT * INTO h FROM "LedgerEntries" WHERE "Id" = NEW."Id";
        IF h."Kind" = 6 AND (h."InvoiceId" IS NOT NULL OR h."PaymentId" IS NOT NULL OR
            EXISTS (SELECT 1 FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id" AND "DebtItemId" IS NOT NULL)) THEN
            RAISE EXCEPTION 'AccountingUseSourceCorrection' USING ERRCODE = '23514';
        END IF;
        IF h."EntryDate" = DATE '0001-01-01' THEN
            RAISE EXCEPTION 'AccountingPostingDateInvalid' USING ERRCODE = '23514';
        END IF;
        IF h."InvoiceId" IS NULL THEN RETURN NULL; END IF;
        SELECT * INTO i FROM "Invoices" WHERE "Id" = h."InvoiceId" FOR UPDATE;
        IF NOT FOUND OR i."Type" <> 0 OR i."LegacyInvoiceTypeCode" IS NOT NULL OR
            i."ParentInvoiceId" IS NOT NULL OR i."CustomerId" IS NULL OR
            EXISTS (SELECT 1 FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id" AND "CustomerId" IS DISTINCT FROM i."CustomerId") OR
            EXISTS (SELECT 1 FROM "AccountTransactions" t JOIN "DebtItems" d ON d."Id" = t."DebtItemId"
                WHERE t."LedgerEntryId" = h."Id" AND (d."InvoiceId" IS DISTINCT FROM i."Id" OR d."Kind" <> 1 OR
                    (h."Kind" = 1 AND d."OriginalAmount" <> i."RemainingAmount"))) THEN
            RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
        END IF;
        SELECT coalesce(sum("Amount"), 0) INTO received FROM "Payments" WHERE "InvoiceId" = i."Id" AND "PaymentType" = 0;
        IF i."PaidAmount" <> received OR i."PaidAmount" < 0 OR i."PaidAmount" > i."TotalAmount" OR
            (i."Status" = 3 AND i."RemainingAmount" <> 0) OR
            (i."Status" <> 3 AND i."RemainingAmount" <> i."TotalAmount" - received) THEN
            RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
        END IF;
        SELECT coalesce(sum(t."Credit" - t."Debit"), 0) INTO prior_advances FROM "AccountTransactions" t
            JOIN "LedgerEntries" e ON e."Id" = t."LedgerEntryId" WHERE e."InvoiceId" = i."Id" AND e."Id" <> h."Id"
            AND e."PostedAt" IS NOT NULL AND t."AccountId" = 'a1100000-0000-0000-0000-000000000006';
        SELECT count(*),
            coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000001'), 0),
            coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000006'), 0),
            coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000004'), 0),
            coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000008'), 0),
            coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000005'), 0)
            INTO n, sales, advances, debts, refunds, cash FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id";
        IF h."Kind" = 1 THEN
            IF i."Status" NOT IN (6, 7) OR i."TaxAmount" <> 0 OR i."TotalAmount" <= 0 OR
                i."PaidAmount" < 0 OR i."RemainingAmount" < 0 OR i."PaidAmount" + i."RemainingAmount" <> i."TotalAmount" OR
                sales <> -i."TotalAmount" OR advances <> i."PaidAmount" OR prior_advances <> i."PaidAmount" OR debts <> i."RemainingAmount" OR
                n <> 1 + (CASE WHEN i."PaidAmount" > 0 THEN 1 ELSE 0 END) + (CASE WHEN i."RemainingAmount" > 0 THEN 1 ELSE 0 END) THEN
                RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
            END IF;
        ELSIF h."Kind" = 7 THEN
            IF i."Status" <> 3 OR i."RemainingAmount" <> 0 OR i."PaidAmount" <= 0 OR n <> 2 OR
                advances <> i."PaidAmount" OR prior_advances <> i."PaidAmount" OR refunds <> -i."PaidAmount" THEN
                RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
            END IF;
        ELSIF h."Kind" IN (2, 5) THEN
            SELECT "Purpose" INTO purpose FROM "Payments" WHERE "Id" = h."PaymentId";
            IF (h."Kind" = 2 AND (i."Status" = 3 OR purpose IS DISTINCT FROM 1 OR n <> 2 OR cash <= 0 OR
                (i."Status" IN (6, 7) AND NOT EXISTS (SELECT 1 FROM "LedgerEntries" e WHERE e."InvoiceId" = i."Id" AND e."Kind" = 1 AND e."PostedAt" IS NOT NULL)) OR
                NOT ((advances = -cash AND debts = 0) OR (debts = -cash AND advances = 0)))) OR
               (h."Kind" = 5 AND (i."Status" <> 3 OR purpose IS DISTINCT FROM 3 OR n <> 2 OR cash >= 0 OR refunds <> -cash)) THEN
                RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
            END IF;
        ELSE
            RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
        END IF;
        RETURN NULL;
    END $$;
    CREATE CONSTRAINT TRIGGER "TR_LedgerEntries_SourceMeaning" AFTER INSERT OR UPDATE ON "LedgerEntries"
        DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION "Accounting_ValidateOperationalEntry"();
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261122181207_EnforcePostedSourceIntegrity') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261122181207_EnforcePostedSourceIntegrity', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    ALTER TABLE "Accounts" DISABLE TRIGGER "TR_Accounts_Fixed";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    ALTER TABLE "LedgerEntries" DROP CONSTRAINT "CK_LedgerEntries_Kind";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    ALTER TABLE "Accounts" DROP CONSTRAINT "CK_Accounts_Type";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    ALTER TABLE "Stocks" ADD "TotalCost" numeric(15,2) NOT NULL DEFAULT 0.0;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    ALTER TABLE "StockMovements" ADD "SupplierId" uuid;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    ALTER TABLE "StockMovements" ADD "TotalCost" numeric(15,2) NOT NULL DEFAULT 0.0;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    ALTER TABLE "Accounts" ADD "Category" integer NOT NULL DEFAULT 0;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    UPDATE "Accounts" SET "Category" = 4
    WHERE "Id" = 'a1100000-0000-0000-0000-000000000001';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    UPDATE "Accounts" SET "Category" = 5
    WHERE "Id" = 'a1100000-0000-0000-0000-000000000002';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    UPDATE "Accounts" SET "Category" = 5
    WHERE "Id" = 'a1100000-0000-0000-0000-000000000003';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    UPDATE "Accounts" SET "Category" = 1
    WHERE "Id" = 'a1100000-0000-0000-0000-000000000004';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    UPDATE "Accounts" SET "Category" = 1
    WHERE "Id" = 'a1100000-0000-0000-0000-000000000005';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    UPDATE "Accounts" SET "Category" = 2
    WHERE "Id" = 'a1100000-0000-0000-0000-000000000006';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    UPDATE "Accounts" SET "Category" = 3
    WHERE "Id" = 'a1100000-0000-0000-0000-000000000007';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    UPDATE "Accounts" SET "Category" = 2
    WHERE "Id" = 'a1100000-0000-0000-0000-000000000008';
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    INSERT INTO "Accounts" ("Id", "Category", "Code", "IsTechnical", "Name", "NormalSide", "Type")
    VALUES ('a1100000-0000-0000-0000-000000000009', 1, 'INVENTORY', FALSE, 'المخزون', 0, 9);
    INSERT INTO "Accounts" ("Id", "Category", "Code", "IsTechnical", "Name", "NormalSide", "Type")
    VALUES ('a1100000-0000-0000-0000-000000000010', 5, 'COST-OF-SALES', FALSE, 'تكلفة المبيعات', 0, 10);
    INSERT INTO "Accounts" ("Id", "Category", "Code", "IsTechnical", "Name", "NormalSide", "Type")
    VALUES ('a1100000-0000-0000-0000-000000000011', 2, 'GOODS-RECEIVED', FALSE, 'بضاعة مستلمة غير مفوترة', 1, 11);
    INSERT INTO "Accounts" ("Id", "Category", "Code", "IsTechnical", "Name", "NormalSide", "Type")
    VALUES ('a1100000-0000-0000-0000-000000000012', 2, 'PAYABLES', FALSE, 'الموردون', 1, 12);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    UPDATE "Stocks" SET "TotalCost" = round("Quantity" * "AverageCost", 2);
    UPDATE "StockMovements" SET "TotalCost" = round("Quantity" * "UnitCost", 2);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    ALTER TABLE "Stocks" ADD CONSTRAINT "CK_Stocks_TotalCost" CHECK ("TotalCost" >= 0 AND ("Quantity" <> 0 OR "TotalCost" = 0));
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    CREATE INDEX "IX_StockMovements_SupplierId" ON "StockMovements" ("SupplierId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    ALTER TABLE "StockMovements" ADD CONSTRAINT "CK_StockMovements_TotalCost" CHECK ("TotalCost" >= 0);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    ALTER TABLE "LedgerEntries" ADD CONSTRAINT "CK_LedgerEntries_Kind" CHECK ("Kind" BETWEEN 1 AND 8 AND "ReferenceType" BETWEEN 1 AND 5);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    ALTER TABLE "Accounts" ADD CONSTRAINT "CK_Accounts_Category" CHECK ("Category" BETWEEN 1 AND 5);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    ALTER TABLE "Accounts" ADD CONSTRAINT "CK_Accounts_Type" CHECK ("Type" BETWEEN 1 AND 12);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    ALTER TABLE "StockMovements" ADD CONSTRAINT "FK_StockMovements_Suppliers_SupplierId" FOREIGN KEY ("SupplierId") REFERENCES "Suppliers" ("Id") ON DELETE RESTRICT;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    CREATE OR REPLACE FUNCTION "Accounting_ValidateEntry"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE header "LedgerEntries"%ROWTYPE; debits numeric; credits numeric; line_count integer;
    original_count integer; cash numeric; payment_amount numeric; payment_type integer;
    payment_invoice uuid; payment_customer uuid; payment_date date;
    BEGIN
    SELECT * INTO header FROM "LedgerEntries" WHERE "Id" = NEW."Id";
    SELECT count(*), coalesce(sum("Debit"), 0), coalesce(sum("Credit"), 0)
    INTO line_count, debits, credits FROM "AccountTransactions" WHERE "LedgerEntryId" = header."Id";
    IF header."PostedAt" IS NULL OR line_count < 2 OR line_count > 1000 OR debits <> credits OR
    debits <= 0 OR debits > 9999999999999.99 THEN
    RAISE EXCEPTION 'AccountingUnbalancedEntry' USING ERRCODE = '23514';
    END IF;
    IF NOT ((header."Kind" IN (1, 4, 7) AND header."ReferenceType" = 1) OR
    (header."Kind" IN (2, 5) AND header."ReferenceType" = 2) OR
    (header."Kind" = 3 AND header."ReferenceType" IN (3, 4)) OR
    (header."Kind" = 6 AND header."ReferenceType" = 4) OR
    (header."Kind" = 8 AND header."ReferenceType" = 5 AND header."InvoiceId" IS NULL AND header."PaymentId" IS NULL)) THEN
    RAISE EXCEPTION 'AccountingInvalidReference' USING ERRCODE = '23514';
    END IF;
    IF header."Kind" IN (2, 5) THEN
    SELECT "Amount", "PaymentType", "InvoiceId", "CustomerId", "PaymentDate"
    INTO payment_amount, payment_type, payment_invoice, payment_customer, payment_date
    FROM "Payments" WHERE "Id" = header."PaymentId";
    SELECT coalesce(sum("Debit" - "Credit"), 0) INTO cash FROM "AccountTransactions"
    WHERE "LedgerEntryId" = header."Id" AND "AccountId" = 'a1100000-0000-0000-0000-000000000005';
    IF payment_amount IS NULL OR payment_amount <= 0 OR payment_invoice IS DISTINCT FROM header."InvoiceId" OR
    payment_date IS DISTINCT FROM header."EntryDate" OR EXISTS (SELECT 1 FROM "AccountTransactions"
    WHERE "LedgerEntryId" = header."Id" AND "CustomerId" IS DISTINCT FROM payment_customer) OR
    (header."Kind" = 2 AND (payment_type <> 0 OR cash <> payment_amount)) OR
    (header."Kind" = 5 AND (payment_type <> 1 OR cash <> -payment_amount)) THEN
    RAISE EXCEPTION 'AccountingPaymentMismatch' USING ERRCODE = '23514';
    END IF;
    END IF;
    IF header."ReferenceType" = 3 AND NOT EXISTS (
    SELECT 1 FROM "DebtItems" d JOIN "AccountTransactions" t ON t."DebtItemId" = d."Id"
    WHERE d."Id" = header."ReferenceId" AND d."Kind" = 2 AND t."LedgerEntryId" = header."Id"
    GROUP BY d."Id", d."OriginalAmount" HAVING sum(t."Debit" - t."Credit") = d."OriginalAmount") THEN
    RAISE EXCEPTION 'AccountingInvalidReference' USING ERRCODE = '23514';
    END IF;
    IF header."ReversesEntryId" IS NOT NULL THEN
    IF NOT EXISTS (SELECT 1 FROM "LedgerEntries" e WHERE e."Id" = header."ReversesEntryId"
    AND e."PostedAt" IS NOT NULL AND e."Kind" <> 6 AND e."EntryDate" <= header."EntryDate"
    AND e."InvoiceId" IS NOT DISTINCT FROM header."InvoiceId"
    AND e."PaymentId" IS NOT DISTINCT FROM header."PaymentId") THEN
    RAISE EXCEPTION 'AccountingReversalUnavailable' USING ERRCODE = '23514';
    END IF;
    SELECT count(*) INTO original_count FROM "AccountTransactions" WHERE "LedgerEntryId" = header."ReversesEntryId";
    IF original_count <> line_count OR EXISTS (
    SELECT "Sequence", "AccountId", "CustomerId", "DebtItemId", "Debit", "Credit"
    FROM "AccountTransactions" WHERE "LedgerEntryId" = header."ReversesEntryId"
    EXCEPT
    SELECT "Sequence", "AccountId", "CustomerId", "DebtItemId", "Credit", "Debit"
    FROM "AccountTransactions" WHERE "LedgerEntryId" = header."Id") THEN
    RAISE EXCEPTION 'AccountingReversalUnavailable' USING ERRCODE = '23514';
    END IF;
    END IF;
    RETURN NULL;
    END $$;
    CREATE OR REPLACE FUNCTION "Accounting_ValidateOperationalEntry"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE h "LedgerEntries"%ROWTYPE; i "Invoices"%ROWTYPE; n integer;
    sales numeric; advances numeric; debts numeric; refunds numeric; cash numeric; purpose integer;
    received numeric; prior_advances numeric; cost numeric; expense numeric; inventory numeric;
    BEGIN
    SELECT * INTO h FROM "LedgerEntries" WHERE "Id" = NEW."Id";
    IF h."Kind" = 6 AND (h."InvoiceId" IS NOT NULL OR h."PaymentId" IS NOT NULL OR
    EXISTS (SELECT 1 FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id" AND "DebtItemId" IS NOT NULL) OR
    EXISTS (SELECT 1 FROM "LedgerEntries" WHERE "Id" = h."ReversesEntryId" AND "Kind" = 8)) THEN
    RAISE EXCEPTION 'AccountingUseSourceCorrection' USING ERRCODE = '23514';
    END IF;
    IF h."EntryDate" = DATE '0001-01-01' THEN
    RAISE EXCEPTION 'AccountingPostingDateInvalid' USING ERRCODE = '23514';
    END IF;
    IF h."InvoiceId" IS NULL THEN RETURN NULL; END IF;
    SELECT * INTO i FROM "Invoices" WHERE "Id" = h."InvoiceId" FOR UPDATE;
    IF NOT FOUND OR i."Type" <> 0 OR i."LegacyInvoiceTypeCode" IS NOT NULL OR
    i."ParentInvoiceId" IS NOT NULL OR i."CustomerId" IS NULL OR
    EXISTS (SELECT 1 FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id" AND "CustomerId" IS DISTINCT FROM i."CustomerId") OR
    EXISTS (SELECT 1 FROM "AccountTransactions" t JOIN "DebtItems" d ON d."Id" = t."DebtItemId"
    WHERE t."LedgerEntryId" = h."Id" AND (d."InvoiceId" IS DISTINCT FROM i."Id" OR d."Kind" <> 1 OR
    (h."Kind" = 1 AND d."OriginalAmount" <> i."RemainingAmount"))) THEN
    RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
    END IF;
    SELECT coalesce(sum("Amount"), 0) INTO received FROM "Payments" WHERE "InvoiceId" = i."Id" AND "PaymentType" = 0;
    IF i."PaidAmount" <> received OR i."PaidAmount" < 0 OR i."PaidAmount" > i."TotalAmount" OR
    (i."Status" = 3 AND i."RemainingAmount" <> 0) OR
    (i."Status" <> 3 AND i."RemainingAmount" <> i."TotalAmount" - received) THEN
    RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
    END IF;
    SELECT coalesce(sum(t."Credit" - t."Debit"), 0) INTO prior_advances FROM "AccountTransactions" t
    JOIN "LedgerEntries" e ON e."Id" = t."LedgerEntryId" WHERE e."InvoiceId" = i."Id" AND e."Id" <> h."Id"
    AND e."PostedAt" IS NOT NULL AND t."AccountId" = 'a1100000-0000-0000-0000-000000000006';
    SELECT count(*),
    coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000001'), 0),
    coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000006'), 0),
    coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000004'), 0),
    coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000008'), 0),
    coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000005'), 0)
    INTO n, sales, advances, debts, refunds, cash FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id";
    IF h."Kind" = 1 THEN
    SELECT coalesce(sum("TotalCost"), 0) INTO cost FROM "StockMovements"
    WHERE "ReferenceType" = 'Invoice' AND "ReferenceId" = i."Id" AND "Type" = 1;
    SELECT coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000010'), 0),
    coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000009'), 0)
    INTO expense, inventory FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id";
    IF NOT EXISTS (SELECT 1 FROM "InvoiceItems" WHERE "InvoiceId" = i."Id") OR EXISTS (
    SELECT 1 FROM
    (SELECT "ProductId", sum("Quantity") AS qty FROM "InvoiceItems" WHERE "InvoiceId" = i."Id" GROUP BY "ProductId") expected
    FULL JOIN
    (SELECT "ProductId", sum("Quantity") AS qty FROM "StockMovements" WHERE "ReferenceType" = 'Invoice' AND "ReferenceId" = i."Id" AND "Type" = 1 GROUP BY "ProductId") actual
    ON actual."ProductId" = expected."ProductId"
    WHERE actual.qty IS DISTINCT FROM expected.qty) OR EXISTS (
    SELECT 1 FROM "StockMovements" WHERE "ReferenceType" = 'Invoice' AND "ReferenceId" = i."Id"
    AND ("Type" <> 1 OR "WarehouseId" <> i."WarehouseId")) THEN
    RAISE EXCEPTION 'AccountingInventoryPostingMismatch' USING ERRCODE = '23514';
    END IF;
    IF i."Status" NOT IN (6, 7) OR i."TaxAmount" <> 0 OR i."TotalAmount" < 0 OR
    i."PaidAmount" < 0 OR i."RemainingAmount" < 0 OR i."PaidAmount" + i."RemainingAmount" <> i."TotalAmount" OR
    sales <> -i."TotalAmount" OR advances <> i."PaidAmount" OR prior_advances <> i."PaidAmount" OR debts <> i."RemainingAmount" OR
    expense <> cost OR inventory <> -cost OR
    n <> (CASE WHEN i."TotalAmount" > 0 THEN 1 ELSE 0 END) + (CASE WHEN i."PaidAmount" > 0 THEN 1 ELSE 0 END) + (CASE WHEN i."RemainingAmount" > 0 THEN 1 ELSE 0 END) + (CASE WHEN cost > 0 THEN 2 ELSE 0 END) THEN
    RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
    END IF;
    ELSIF h."Kind" = 7 THEN
    IF i."Status" <> 3 OR i."RemainingAmount" <> 0 OR i."PaidAmount" <= 0 OR n <> 2 OR
    advances <> i."PaidAmount" OR prior_advances <> i."PaidAmount" OR refunds <> -i."PaidAmount" THEN
    RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
    END IF;
    ELSIF h."Kind" IN (2, 5) THEN
    SELECT "Purpose" INTO purpose FROM "Payments" WHERE "Id" = h."PaymentId";
    IF (h."Kind" = 2 AND (i."Status" = 3 OR purpose IS DISTINCT FROM 1 OR n <> 2 OR cash <= 0 OR
    (i."Status" IN (6, 7) AND NOT EXISTS (SELECT 1 FROM "LedgerEntries" e WHERE e."InvoiceId" = i."Id" AND e."Kind" = 1 AND e."PostedAt" IS NOT NULL)) OR
    NOT ((advances = -cash AND debts = 0) OR (debts = -cash AND advances = 0)))) OR
    (h."Kind" = 5 AND (i."Status" <> 3 OR purpose IS DISTINCT FROM 3 OR n <> 2 OR cash >= 0 OR refunds <> -cash)) THEN
    RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
    END IF;
    ELSE
    RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
    END IF;
    RETURN NULL;
    END $$;

    CREATE FUNCTION "Accounting_ProtectStockMovement"() RETURNS trigger LANGUAGE plpgsql AS $$
    BEGIN
    IF TG_OP <> 'INSERT' THEN RAISE EXCEPTION 'AccountingPostedInventoryImmutable' USING ERRCODE = '23514'; END IF;
    IF NEW."ReferenceType" = 'Invoice' THEN
    PERFORM 1 FROM "Invoices" WHERE "Id" = NEW."ReferenceId" FOR UPDATE;
    IF EXISTS (SELECT 1 FROM "LedgerEntries" WHERE "InvoiceId" = NEW."ReferenceId" AND "Kind" = 1 AND "PostedAt" IS NOT NULL) THEN
    RAISE EXCEPTION 'AccountingPostedInventoryImmutable' USING ERRCODE = '23514';
    END IF;
    ELSIF NEW."ReferenceType" = 'Receipt' AND EXISTS (SELECT 1 FROM "LedgerEntries" WHERE "Kind" = 8 AND "ReferenceType" = 5 AND "ReferenceId" = NEW."ReferenceId" AND "PostedAt" IS NOT NULL) THEN
    RAISE EXCEPTION 'AccountingPostedInventoryImmutable' USING ERRCODE = '23514';
    END IF;
    RETURN NEW;
    END $$;
    CREATE TRIGGER "TR_StockMovements_Immutable" BEFORE INSERT OR UPDATE OR DELETE ON "StockMovements"
    FOR EACH ROW EXECUTE FUNCTION "Accounting_ProtectStockMovement"();

    CREATE FUNCTION "Accounting_ValidateInventoryEntry"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE h "LedgerEntries"%ROWTYPE; m "StockMovements"%ROWTYPE; n integer; value numeric; inventory numeric; counter numeric; expected uuid;
    BEGIN
    SELECT * INTO h FROM "LedgerEntries" WHERE "Id" = NEW."Id";
    IF h."Kind" NOT IN (1, 8) AND EXISTS (SELECT 1 FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id" AND "AccountId" IN (
    'a1100000-0000-0000-0000-000000000009', 'a1100000-0000-0000-0000-000000000010', 'a1100000-0000-0000-0000-000000000011')) THEN
    RAISE EXCEPTION 'AccountingUseSourceCorrection' USING ERRCODE = '23514';
    END IF;
    IF h."Kind" <> 8 THEN RETURN NULL; END IF;
    SELECT count(*) INTO n FROM "StockMovements" WHERE "ReferenceType" = 'Receipt' AND "ReferenceId" = h."ReferenceId";
    SELECT * INTO m FROM "StockMovements" WHERE "ReferenceType" = 'Receipt' AND "ReferenceId" = h."ReferenceId" LIMIT 1;
    IF n <> 1 OR m."Type" NOT IN (0, 7) OR m."TotalCost" <= 0 OR m."Quantity" <= 0 OR
    (m."Type" = 0 AND m."SupplierId" IS NULL) THEN
    RAISE EXCEPTION 'AccountingInventoryPostingMismatch' USING ERRCODE = '23514';
    END IF;
    expected := CASE WHEN m."Type" = 7 THEN 'a1100000-0000-0000-0000-000000000007'::uuid ELSE 'a1100000-0000-0000-0000-000000000011'::uuid END;
    SELECT count(*), coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000009'), 0),
    coalesce(sum("Credit" - "Debit") FILTER (WHERE "AccountId" = expected), 0)
    INTO n, inventory, counter FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id";
    IF n <> 2 OR inventory <> m."TotalCost" OR counter <> m."TotalCost" OR EXISTS (
    SELECT 1 FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id" AND ("CustomerId" IS NOT NULL OR "DebtItemId" IS NOT NULL)) THEN
    RAISE EXCEPTION 'AccountingInventoryPostingMismatch' USING ERRCODE = '23514';
    END IF;
    RETURN NULL;
    END $$;
    CREATE CONSTRAINT TRIGGER "TR_LedgerEntries_InventorySource" AFTER INSERT OR UPDATE ON "LedgerEntries"
    DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION "Accounting_ValidateInventoryEntry"();

    CREATE FUNCTION "Accounting_ValidateStockMovement"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE n integer; q numeric; v numeric;
    BEGIN
    IF NEW."ReferenceType" = 'Receipt' AND NEW."TotalCost" > 0 AND NOT EXISTS (
    SELECT 1 FROM "LedgerEntries" WHERE "Kind" = 8 AND "ReferenceType" = 5 AND "ReferenceId" = NEW."ReferenceId" AND "PostedAt" IS NOT NULL) THEN
    RAISE EXCEPTION 'AccountingInventoryPostingMismatch' USING ERRCODE = '23514';
    END IF;
    IF NEW."ReferenceType" = 'Invoice' AND NEW."Type" = 1 AND
    (NEW."TotalCost" > 0 OR EXISTS (SELECT 1 FROM "Invoices" WHERE "Id" = NEW."ReferenceId" AND "TotalAmount" > 0)) AND NOT EXISTS (
    SELECT 1 FROM "LedgerEntries" WHERE "Kind" = 1 AND "InvoiceId" = NEW."ReferenceId" AND "PostedAt" IS NOT NULL) THEN
    RAISE EXCEPTION 'AccountingInventoryPostingMismatch' USING ERRCODE = '23514';
    END IF;
    IF NEW."ReferenceType" = 'Transfer' THEN
    SELECT count(*), coalesce(sum(CASE WHEN "Type" = 4 THEN "Quantity" ELSE -"Quantity" END), 0),
    coalesce(sum(CASE WHEN "Type" = 4 THEN "TotalCost" ELSE -"TotalCost" END), 0)
    INTO n, q, v FROM "StockMovements" WHERE "ReferenceType" = 'Transfer' AND "ReferenceId" = NEW."ReferenceId";
    IF n <> 2 OR q <> 0 OR v <> 0 OR NOT EXISTS (
    SELECT 1 FROM "StockMovements" WHERE "ReferenceType" = 'Transfer' AND "ReferenceId" = NEW."ReferenceId" AND
    "Type" <> NEW."Type" AND "Type" IN (4, 5) AND "ProductId" = NEW."ProductId" AND "WarehouseId" <> NEW."WarehouseId") THEN
    RAISE EXCEPTION 'AccountingInventoryPostingMismatch' USING ERRCODE = '23514';
    END IF;
    END IF;
    RETURN NULL;
    END $$;
    CREATE CONSTRAINT TRIGGER "TR_StockMovements_Accounting" AFTER INSERT ON "StockMovements"
    DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION "Accounting_ValidateStockMovement"();

    ALTER TABLE "Accounts" ENABLE TRIGGER "TR_Accounts_Fixed";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261123030514_AddInventoryFinancialPosting') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261123030514_AddInventoryFinancialPosting', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125031632_SupportManualInvoiceLinesAndOpeningApprovals') THEN
    ALTER TABLE "LedgerEntries" DROP CONSTRAINT "CK_LedgerEntries_Kind";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125031632_SupportManualInvoiceLinesAndOpeningApprovals') THEN
    ALTER TABLE "InvoiceItems" ALTER COLUMN "ProductId" DROP NOT NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125031632_SupportManualInvoiceLinesAndOpeningApprovals') THEN
    ALTER TABLE "InvoiceItems" ADD "ManualName" character varying(200);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125031632_SupportManualInvoiceLinesAndOpeningApprovals') THEN
    CREATE TABLE "AccountOpenings" (
        "Id" uuid NOT NULL,
        "OperationId" uuid NOT NULL,
        "Account" integer NOT NULL,
        "Date" date NOT NULL,
        "BeforeBalance" numeric(15,2) NOT NULL,
        "VerifiedBalance" numeric(15,2) NOT NULL,
        "PositionHash" character varying(64) NOT NULL,
        "Reason" character varying(500) NOT NULL,
        "ActorId" uuid NOT NULL,
        "ActorName" character varying(200) NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_AccountOpenings" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_AccountOpenings_Valid" CHECK ("Account" IN (5, 9) AND "Date" <> DATE '0001-01-01' AND "VerifiedBalance" >= 0 AND "VerifiedBalance" <> "BeforeBalance" AND length("PositionHash") = 64),
        CONSTRAINT "FK_AccountOpenings_Users_ActorId" FOREIGN KEY ("ActorId") REFERENCES security."Users" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125031632_SupportManualInvoiceLinesAndOpeningApprovals') THEN
    ALTER TABLE "LedgerEntries" ADD CONSTRAINT "CK_LedgerEntries_Kind" CHECK ("Kind" BETWEEN 1 AND 8 AND "ReferenceType" BETWEEN 1 AND 6);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125031632_SupportManualInvoiceLinesAndOpeningApprovals') THEN
    ALTER TABLE "InvoiceItems" ADD CONSTRAINT "CK_InvoiceItems_LineSource" CHECK (("ProductId" IS NOT NULL AND "ManualName" IS NULL) OR ("ProductId" IS NULL AND nullif(btrim("ManualName"), '') IS NOT NULL AND "UnitCost" = 0 AND "ProductBatchId" IS NULL));
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125031632_SupportManualInvoiceLinesAndOpeningApprovals') THEN
    CREATE UNIQUE INDEX "IX_AccountOpenings_Account" ON "AccountOpenings" ("Account");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125031632_SupportManualInvoiceLinesAndOpeningApprovals') THEN
    CREATE INDEX "IX_AccountOpenings_ActorId" ON "AccountOpenings" ("ActorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125031632_SupportManualInvoiceLinesAndOpeningApprovals') THEN
    CREATE UNIQUE INDEX "IX_AccountOpenings_OperationId" ON "AccountOpenings" ("OperationId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125031632_SupportManualInvoiceLinesAndOpeningApprovals') THEN
    CREATE OR REPLACE FUNCTION "Accounting_ValidateEntry"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE header "LedgerEntries"%ROWTYPE; debits numeric; credits numeric; line_count integer;
    original_count integer; cash numeric; payment_amount numeric; payment_type integer;
    payment_invoice uuid; payment_customer uuid; payment_date date;
    BEGIN
    SELECT * INTO header FROM "LedgerEntries" WHERE "Id" = NEW."Id";
    SELECT count(*), coalesce(sum("Debit"), 0), coalesce(sum("Credit"), 0)
    INTO line_count, debits, credits FROM "AccountTransactions" WHERE "LedgerEntryId" = header."Id";
    IF header."PostedAt" IS NULL OR line_count < 2 OR line_count > 1000 OR debits <> credits OR
    debits <= 0 OR debits > 9999999999999.99 THEN
    RAISE EXCEPTION 'AccountingUnbalancedEntry' USING ERRCODE = '23514';
    END IF;
    IF NOT ((header."Kind" IN (1, 4, 7) AND header."ReferenceType" = 1) OR
    (header."Kind" IN (2, 5) AND header."ReferenceType" = 2) OR
    (header."Kind" = 3 AND header."ReferenceType" IN (3, 4, 6)) OR
    (header."Kind" = 6 AND header."ReferenceType" = 4) OR
    (header."Kind" = 8 AND header."ReferenceType" = 5 AND header."InvoiceId" IS NULL AND header."PaymentId" IS NULL)) THEN
    RAISE EXCEPTION 'AccountingInvalidReference' USING ERRCODE = '23514';
    END IF;
    IF header."Kind" IN (2, 5) THEN
    SELECT "Amount", "PaymentType", "InvoiceId", "CustomerId", "PaymentDate"
    INTO payment_amount, payment_type, payment_invoice, payment_customer, payment_date
    FROM "Payments" WHERE "Id" = header."PaymentId";
    SELECT coalesce(sum("Debit" - "Credit"), 0) INTO cash FROM "AccountTransactions"
    WHERE "LedgerEntryId" = header."Id" AND "AccountId" = 'a1100000-0000-0000-0000-000000000005';
    IF payment_amount IS NULL OR payment_amount <= 0 OR payment_invoice IS DISTINCT FROM header."InvoiceId" OR
    payment_date IS DISTINCT FROM header."EntryDate" OR EXISTS (SELECT 1 FROM "AccountTransactions"
    WHERE "LedgerEntryId" = header."Id" AND "CustomerId" IS DISTINCT FROM payment_customer) OR
    (header."Kind" = 2 AND (payment_type <> 0 OR cash <> payment_amount)) OR
    (header."Kind" = 5 AND (payment_type <> 1 OR cash <> -payment_amount)) THEN
    RAISE EXCEPTION 'AccountingPaymentMismatch' USING ERRCODE = '23514';
    END IF;
    END IF;
    IF header."ReferenceType" = 3 AND NOT EXISTS (
    SELECT 1 FROM "DebtItems" d JOIN "AccountTransactions" t ON t."DebtItemId" = d."Id"
    WHERE d."Id" = header."ReferenceId" AND d."Kind" = 2 AND t."LedgerEntryId" = header."Id"
    GROUP BY d."Id", d."OriginalAmount" HAVING sum(t."Debit" - t."Credit") = d."OriginalAmount") THEN
    RAISE EXCEPTION 'AccountingInvalidReference' USING ERRCODE = '23514';
    END IF;
    IF header."ReversesEntryId" IS NOT NULL THEN
    IF NOT EXISTS (SELECT 1 FROM "LedgerEntries" e WHERE e."Id" = header."ReversesEntryId"
    AND e."PostedAt" IS NOT NULL AND e."Kind" <> 6 AND e."EntryDate" <= header."EntryDate"
    AND e."InvoiceId" IS NOT DISTINCT FROM header."InvoiceId"
    AND e."PaymentId" IS NOT DISTINCT FROM header."PaymentId") THEN
    RAISE EXCEPTION 'AccountingReversalUnavailable' USING ERRCODE = '23514';
    END IF;
    SELECT count(*) INTO original_count FROM "AccountTransactions" WHERE "LedgerEntryId" = header."ReversesEntryId";
    IF original_count <> line_count OR EXISTS (
    SELECT "Sequence", "AccountId", "CustomerId", "DebtItemId", "Debit", "Credit"
    FROM "AccountTransactions" WHERE "LedgerEntryId" = header."ReversesEntryId"
    EXCEPT
    SELECT "Sequence", "AccountId", "CustomerId", "DebtItemId", "Credit", "Debit"
    FROM "AccountTransactions" WHERE "LedgerEntryId" = header."Id") THEN
    RAISE EXCEPTION 'AccountingReversalUnavailable' USING ERRCODE = '23514';
    END IF;
    END IF;
    RETURN NULL;
    END $$;
    CREATE OR REPLACE FUNCTION "Accounting_ValidateOperationalEntry"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE h "LedgerEntries"%ROWTYPE; i "Invoices"%ROWTYPE; n integer;
    sales numeric; advances numeric; debts numeric; refunds numeric; cash numeric; purpose integer;
    received numeric; prior_advances numeric; cost numeric; expense numeric; inventory numeric;
    BEGIN
    SELECT * INTO h FROM "LedgerEntries" WHERE "Id" = NEW."Id";
    IF h."Kind" = 6 AND (h."InvoiceId" IS NOT NULL OR h."PaymentId" IS NOT NULL OR
    EXISTS (SELECT 1 FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id" AND "DebtItemId" IS NOT NULL) OR
    EXISTS (SELECT 1 FROM "LedgerEntries" WHERE "Id" = h."ReversesEntryId" AND "Kind" = 8)) THEN
    RAISE EXCEPTION 'AccountingUseSourceCorrection' USING ERRCODE = '23514';
    END IF;
    IF h."EntryDate" = DATE '0001-01-01' THEN
    RAISE EXCEPTION 'AccountingPostingDateInvalid' USING ERRCODE = '23514';
    END IF;
    IF h."InvoiceId" IS NULL THEN RETURN NULL; END IF;
    SELECT * INTO i FROM "Invoices" WHERE "Id" = h."InvoiceId" FOR UPDATE;
    IF NOT FOUND OR i."Type" <> 0 OR i."LegacyInvoiceTypeCode" IS NOT NULL OR
    i."ParentInvoiceId" IS NOT NULL OR i."CustomerId" IS NULL OR
    EXISTS (SELECT 1 FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id" AND "CustomerId" IS DISTINCT FROM i."CustomerId") OR
    EXISTS (SELECT 1 FROM "AccountTransactions" t JOIN "DebtItems" d ON d."Id" = t."DebtItemId"
    WHERE t."LedgerEntryId" = h."Id" AND (d."InvoiceId" IS DISTINCT FROM i."Id" OR d."Kind" <> 1 OR
    (h."Kind" = 1 AND d."OriginalAmount" <> i."RemainingAmount"))) THEN
    RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
    END IF;
    SELECT coalesce(sum("Amount"), 0) INTO received FROM "Payments" WHERE "InvoiceId" = i."Id" AND "PaymentType" = 0;
    IF i."PaidAmount" <> received OR i."PaidAmount" < 0 OR i."PaidAmount" > i."TotalAmount" OR
    (i."Status" = 3 AND i."RemainingAmount" <> 0) OR
    (i."Status" <> 3 AND i."RemainingAmount" <> i."TotalAmount" - received) THEN
    RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
    END IF;
    SELECT coalesce(sum(t."Credit" - t."Debit"), 0) INTO prior_advances FROM "AccountTransactions" t
    JOIN "LedgerEntries" e ON e."Id" = t."LedgerEntryId" WHERE e."InvoiceId" = i."Id" AND e."Id" <> h."Id"
    AND e."PostedAt" IS NOT NULL AND t."AccountId" = 'a1100000-0000-0000-0000-000000000006';
    SELECT count(*),
    coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000001'), 0),
    coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000006'), 0),
    coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000004'), 0),
    coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000008'), 0),
    coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000005'), 0)
    INTO n, sales, advances, debts, refunds, cash FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id";
    IF h."Kind" = 1 THEN
    SELECT coalesce(sum("TotalCost"), 0) INTO cost FROM "StockMovements"
    WHERE "ReferenceType" = 'Invoice' AND "ReferenceId" = i."Id" AND "Type" = 1;
    SELECT coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000010'), 0),
    coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000009'), 0)
    INTO expense, inventory FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id";
    IF NOT EXISTS (SELECT 1 FROM "InvoiceItems" WHERE "InvoiceId" = i."Id") OR EXISTS (
    SELECT 1 FROM
    (SELECT "ProductId", sum("Quantity") AS qty FROM "InvoiceItems" WHERE "InvoiceId" = i."Id" AND "ProductId" IS NOT NULL GROUP BY "ProductId") expected
    FULL JOIN
    (SELECT "ProductId", sum("Quantity") AS qty FROM "StockMovements" WHERE "ReferenceType" = 'Invoice' AND "ReferenceId" = i."Id" AND "Type" = 1 GROUP BY "ProductId") actual
    ON actual."ProductId" = expected."ProductId"
    WHERE actual.qty IS DISTINCT FROM expected.qty) OR EXISTS (
    SELECT 1 FROM "StockMovements" WHERE "ReferenceType" = 'Invoice' AND "ReferenceId" = i."Id"
    AND ("Type" <> 1 OR "WarehouseId" <> i."WarehouseId")) THEN
    RAISE EXCEPTION 'AccountingInventoryPostingMismatch' USING ERRCODE = '23514';
    END IF;
    IF i."Status" NOT IN (6, 7) OR i."TaxAmount" <> 0 OR i."TotalAmount" < 0 OR
    i."PaidAmount" < 0 OR i."RemainingAmount" < 0 OR i."PaidAmount" + i."RemainingAmount" <> i."TotalAmount" OR
    sales <> -i."TotalAmount" OR advances <> i."PaidAmount" OR prior_advances <> i."PaidAmount" OR debts <> i."RemainingAmount" OR
    expense <> cost OR inventory <> -cost OR
    n <> (CASE WHEN i."TotalAmount" > 0 THEN 1 ELSE 0 END) + (CASE WHEN i."PaidAmount" > 0 THEN 1 ELSE 0 END) + (CASE WHEN i."RemainingAmount" > 0 THEN 1 ELSE 0 END) + (CASE WHEN cost > 0 THEN 2 ELSE 0 END) THEN
    RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
    END IF;
    ELSIF h."Kind" = 7 THEN
    IF i."Status" <> 3 OR i."RemainingAmount" <> 0 OR i."PaidAmount" <= 0 OR n <> 2 OR
    advances <> i."PaidAmount" OR prior_advances <> i."PaidAmount" OR refunds <> -i."PaidAmount" THEN
    RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
    END IF;
    ELSIF h."Kind" IN (2, 5) THEN
    SELECT "Purpose" INTO purpose FROM "Payments" WHERE "Id" = h."PaymentId";
    IF (h."Kind" = 2 AND (i."Status" = 3 OR purpose IS DISTINCT FROM 1 OR n <> 2 OR cash <= 0 OR
    (i."Status" IN (6, 7) AND NOT EXISTS (SELECT 1 FROM "LedgerEntries" e WHERE e."InvoiceId" = i."Id" AND e."Kind" = 1 AND e."PostedAt" IS NOT NULL)) OR
    NOT ((advances = -cash AND debts = 0) OR (debts = -cash AND advances = 0)))) OR
    (h."Kind" = 5 AND (i."Status" <> 3 OR purpose IS DISTINCT FROM 3 OR n <> 2 OR cash >= 0 OR refunds <> -cash)) THEN
    RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
    END IF;
    ELSE
    RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
    END IF;
    RETURN NULL;
    END $$;
    CREATE OR REPLACE FUNCTION "Accounting_ValidateInventoryEntry"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE h "LedgerEntries"%ROWTYPE; m "StockMovements"%ROWTYPE; n integer; value numeric; inventory numeric; counter numeric; expected uuid;
    BEGIN
    SELECT * INTO h FROM "LedgerEntries" WHERE "Id" = NEW."Id";
    IF h."Kind" NOT IN (1, 8) AND NOT (h."Kind" = 3 AND h."ReferenceType" = 6) AND EXISTS (SELECT 1 FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id" AND "AccountId" IN (
    'a1100000-0000-0000-0000-000000000009', 'a1100000-0000-0000-0000-000000000010', 'a1100000-0000-0000-0000-000000000011')) THEN
    RAISE EXCEPTION 'AccountingUseSourceCorrection' USING ERRCODE = '23514';
    END IF;
    IF h."Kind" <> 8 THEN RETURN NULL; END IF;
    SELECT count(*) INTO n FROM "StockMovements" WHERE "ReferenceType" = 'Receipt' AND "ReferenceId" = h."ReferenceId";
    SELECT * INTO m FROM "StockMovements" WHERE "ReferenceType" = 'Receipt' AND "ReferenceId" = h."ReferenceId" LIMIT 1;
    IF n <> 1 OR m."Type" NOT IN (0, 7) OR m."TotalCost" <= 0 OR m."Quantity" <= 0 OR
    (m."Type" = 0 AND m."SupplierId" IS NULL) THEN
    RAISE EXCEPTION 'AccountingInventoryPostingMismatch' USING ERRCODE = '23514';
    END IF;
    expected := CASE WHEN m."Type" = 7 THEN 'a1100000-0000-0000-0000-000000000007'::uuid ELSE 'a1100000-0000-0000-0000-000000000011'::uuid END;
    SELECT count(*), coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000009'), 0),
    coalesce(sum("Credit" - "Debit") FILTER (WHERE "AccountId" = expected), 0)
    INTO n, inventory, counter FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id";
    IF n <> 2 OR inventory <> m."TotalCost" OR counter <> m."TotalCost" OR EXISTS (
    SELECT 1 FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id" AND ("CustomerId" IS NOT NULL OR "DebtItemId" IS NOT NULL)) THEN
    RAISE EXCEPTION 'AccountingInventoryPostingMismatch' USING ERRCODE = '23514';
    END IF;
    RETURN NULL;
    END $$;

    CREATE FUNCTION "Accounting_ProtectOpening"() RETURNS trigger LANGUAGE plpgsql AS $$
    BEGIN RAISE EXCEPTION 'AccountingEntryImmutable' USING ERRCODE = '23514'; END $$;
    CREATE TRIGGER "TR_AccountOpenings_Immutable" BEFORE UPDATE OR DELETE ON "AccountOpenings"
    FOR EACH ROW EXECUTE FUNCTION "Accounting_ProtectOpening"();

    CREATE FUNCTION "Accounting_ValidateOpeningDocument"() RETURNS trigger LANGUAGE plpgsql AS $$
    BEGIN
    IF NOT EXISTS (SELECT 1 FROM "LedgerEntries" WHERE "Kind" = 3 AND "ReferenceType" = 6 AND "ReferenceId" = NEW."Id" AND "PostedAt" IS NOT NULL) THEN
    RAISE EXCEPTION 'AccountingOpeningInvalid' USING ERRCODE = '23514';
    END IF;
    RETURN NULL;
    END $$;
    CREATE CONSTRAINT TRIGGER "TR_AccountOpenings_Posted" AFTER INSERT ON "AccountOpenings"
    DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION "Accounting_ValidateOpeningDocument"();

    CREATE FUNCTION "Accounting_ValidateOpeningEntry"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE h "LedgerEntries"%ROWTYPE; o "AccountOpenings"%ROWTYPE; n integer; target uuid; change numeric; equity numeric; before_value numeric; actual numeric; latest date;
    BEGIN
    SELECT * INTO h FROM "LedgerEntries" WHERE "Id" = NEW."Id";
    IF h."Kind" = 6 AND EXISTS (SELECT 1 FROM "LedgerEntries" WHERE "Id" = h."ReversesEntryId" AND "ReferenceType" = 6) THEN
    RAISE EXCEPTION 'AccountingUseSourceCorrection' USING ERRCODE = '23514';
    END IF;
    IF h."ReferenceType" <> 6 THEN RETURN NULL; END IF;
    SELECT * INTO o FROM "AccountOpenings" WHERE "Id" = h."ReferenceId";
    IF NOT FOUND OR h."Kind" <> 3 OR h."InvoiceId" IS NOT NULL OR h."PaymentId" IS NOT NULL OR
    h."OperationId" <> o."OperationId" OR h."EntryDate" <> o."Date" OR h."ActorId" <> o."ActorId" THEN
    RAISE EXCEPTION 'AccountingOpeningInvalid' USING ERRCODE = '23514';
    END IF;
    target := CASE WHEN o."Account" = 9 THEN 'a1100000-0000-0000-0000-000000000009'::uuid ELSE 'a1100000-0000-0000-0000-000000000005'::uuid END;
    SELECT count(*), coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = target), 0),
    coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000007'), 0)
    INTO n, change, equity FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id";
    SELECT coalesce(sum(t."Debit" - t."Credit"), 0), max(e."EntryDate") INTO before_value, latest
    FROM "AccountTransactions" t JOIN "LedgerEntries" e ON e."Id" = t."LedgerEntryId"
    WHERE e."Id" <> h."Id" AND e."PostedAt" IS NOT NULL AND t."AccountId" = target;
    IF n <> 2 OR change <> o."VerifiedBalance" - o."BeforeBalance" OR equity <> -change OR before_value <> o."BeforeBalance" OR
    latest > o."Date" OR EXISTS (SELECT 1 FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id" AND ("CustomerId" IS NOT NULL OR "DebtItemId" IS NOT NULL)) THEN
    RAISE EXCEPTION 'AccountingOpeningStale' USING ERRCODE = '23514';
    END IF;
    IF o."Account" = 9 THEN
    SELECT coalesce(sum("TotalCost"), 0) INTO actual FROM "Stocks";
    IF actual <> o."VerifiedBalance" THEN RAISE EXCEPTION 'AccountingOpeningStale' USING ERRCODE = '23514'; END IF;
    END IF;
    RETURN NULL;
    END $$;
    CREATE CONSTRAINT TRIGGER "TR_LedgerEntries_OpeningSource" AFTER INSERT OR UPDATE ON "LedgerEntries"
    DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION "Accounting_ValidateOpeningEntry"();

    CREATE FUNCTION "Accounting_ProtectInvoiceItem"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE source uuid;
    BEGIN
    source := CASE WHEN TG_OP = 'DELETE' THEN OLD."InvoiceId" ELSE NEW."InvoiceId" END;
    PERFORM 1 FROM "Invoices" WHERE "Id" = source FOR UPDATE;
    IF EXISTS (SELECT 1 FROM "LedgerEntries" WHERE "InvoiceId" = source AND "Kind" = 1 AND "PostedAt" IS NOT NULL) OR
    (TG_OP = 'UPDATE' AND EXISTS (SELECT 1 FROM "LedgerEntries" WHERE "InvoiceId" = OLD."InvoiceId" AND "Kind" = 1 AND "PostedAt" IS NOT NULL)) THEN
    RAISE EXCEPTION 'AccountingRecognizedInvoiceImmutable' USING ERRCODE = '23514';
    END IF;
    IF TG_OP = 'DELETE' THEN RETURN OLD; END IF;
    RETURN NEW;
    END $$;
    CREATE TRIGGER "TR_InvoiceItems_RecognizedImmutable" BEFORE INSERT OR UPDATE OR DELETE ON "InvoiceItems"
    FOR EACH ROW EXECUTE FUNCTION "Accounting_ProtectInvoiceItem"();
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125031632_SupportManualInvoiceLinesAndOpeningApprovals') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261125031632_SupportManualInvoiceLinesAndOpeningApprovals', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    ALTER TABLE "LedgerEntries" DROP CONSTRAINT "CK_LedgerEntries_Kind";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    ALTER TABLE "Accounts" DROP CONSTRAINT "CK_Accounts_Type";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    ALTER TABLE "AccountOpenings" DROP CONSTRAINT "CK_AccountOpenings_Valid";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    ALTER TABLE "Payments" ADD "CashAccount" integer NOT NULL DEFAULT 5;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    CREATE TABLE "CashReconciliations" (
        "Id" uuid NOT NULL,
        "OperationId" uuid NOT NULL,
        "Account" integer NOT NULL,
        "Date" date NOT NULL,
        "BookBalance" numeric(15,2) NOT NULL,
        "ExternalBalance" numeric(15,2) NOT NULL,
        "DepositsInTransit" numeric(15,2) NOT NULL,
        "OutstandingPayments" numeric(15,2) NOT NULL,
        "PositionHash" character varying(64) NOT NULL,
        "Evidence" character varying(200) NOT NULL,
        "Reason" character varying(500) NOT NULL,
        "ActorId" uuid NOT NULL,
        "ActorName" character varying(200) NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_CashReconciliations" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_CashReconciliation_Values" CHECK ("Account" IN (5,13,14,15) AND "DepositsInTransit" >= 0 AND "OutstandingPayments" >= 0 AND ("Account" <> 5 OR ("DepositsInTransit" = 0 AND "OutstandingPayments" = 0))),
        CONSTRAINT "FK_CashReconciliations_Users_ActorId" FOREIGN KEY ("ActorId") REFERENCES security."Users" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    CREATE TABLE "CashTransfers" (
        "Id" uuid NOT NULL,
        "OperationId" uuid NOT NULL,
        "FromAccount" integer NOT NULL,
        "ToAccount" integer NOT NULL,
        "Amount" numeric(15,2) NOT NULL,
        "Date" date NOT NULL,
        "Reason" character varying(500) NOT NULL,
        "ActorId" uuid NOT NULL,
        "ActorName" character varying(200) NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_CashTransfers" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_CashTransfer_Values" CHECK ("FromAccount" IN (5,13,14,15) AND "ToAccount" IN (5,13,14,15) AND "FromAccount" <> "ToAccount" AND "Amount" > 0 AND "OperationId" <> '00000000-0000-0000-0000-000000000000'),
        CONSTRAINT "FK_CashTransfers_Users_ActorId" FOREIGN KEY ("ActorId") REFERENCES security."Users" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    CREATE TABLE "FinancialPeriods" (
        "Id" uuid NOT NULL,
        "Name" character varying(100) NOT NULL,
        "Start" date NOT NULL,
        "End" date NOT NULL,
        "IsClosed" boolean NOT NULL,
        "Version" bigint NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_FinancialPeriods" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_FinancialPeriod_Dates" CHECK ("Start" > DATE '0001-01-01' AND "End" >= "Start")
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    CREATE TABLE "FinancialPeriodEvents" (
        "Id" uuid NOT NULL,
        "PeriodId" uuid NOT NULL,
        "Version" bigint NOT NULL,
        "IsClosed" boolean NOT NULL,
        "Reason" character varying(500) NOT NULL,
        "ActorId" uuid NOT NULL,
        "ActorName" character varying(200) NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_FinancialPeriodEvents" PRIMARY KEY ("Id"),
        CONSTRAINT "FK_FinancialPeriodEvents_FinancialPeriods_PeriodId" FOREIGN KEY ("PeriodId") REFERENCES "FinancialPeriods" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_FinancialPeriodEvents_Users_ActorId" FOREIGN KEY ("ActorId") REFERENCES security."Users" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    ALTER TABLE "Accounts" DISABLE TRIGGER "TR_Accounts_Fixed";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    INSERT INTO "Accounts" ("Id", "Category", "Code", "IsTechnical", "Name", "NormalSide", "Type")
    VALUES ('a1100000-0000-0000-0000-000000000013', 1, 'BANK', FALSE, 'البنك', 0, 13);
    INSERT INTO "Accounts" ("Id", "Category", "Code", "IsTechnical", "Name", "NormalSide", "Type")
    VALUES ('a1100000-0000-0000-0000-000000000014', 1, 'WALLET', FALSE, 'المحفظة', 0, 14);
    INSERT INTO "Accounts" ("Id", "Category", "Code", "IsTechnical", "Name", "NormalSide", "Type")
    VALUES ('a1100000-0000-0000-0000-000000000015', 1, 'CLEARING', FALSE, 'تحصيلات قيد التسوية', 0, 15);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    ALTER TABLE "Payments" ADD CONSTRAINT "CK_Payments_CashAccount" CHECK ("CashAccount" IN (5,13,14,15));
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    ALTER TABLE "LedgerEntries" ADD CONSTRAINT "CK_LedgerEntries_Kind" CHECK ("Kind" BETWEEN 1 AND 9 AND "ReferenceType" BETWEEN 1 AND 7);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    ALTER TABLE "Accounts" ADD CONSTRAINT "CK_Accounts_Type" CHECK ("Type" BETWEEN 1 AND 15);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    ALTER TABLE "AccountOpenings" ADD CONSTRAINT "CK_AccountOpenings_Valid" CHECK ("Account" IN (5, 9, 13, 14, 15) AND "Date" <> DATE '0001-01-01' AND "VerifiedBalance" >= 0 AND "VerifiedBalance" <> "BeforeBalance" AND length("PositionHash") = 64);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    CREATE INDEX "IX_CashReconciliations_ActorId" ON "CashReconciliations" ("ActorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    CREATE UNIQUE INDEX "IX_CashReconciliations_OperationId" ON "CashReconciliations" ("OperationId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    CREATE INDEX "IX_CashTransfers_ActorId" ON "CashTransfers" ("ActorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    CREATE UNIQUE INDEX "IX_CashTransfers_OperationId" ON "CashTransfers" ("OperationId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    CREATE INDEX "IX_FinancialPeriodEvents_ActorId" ON "FinancialPeriodEvents" ("ActorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    CREATE UNIQUE INDEX "IX_FinancialPeriodEvents_PeriodId_Version" ON "FinancialPeriodEvents" ("PeriodId", "Version");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    CREATE UNIQUE INDEX "IX_FinancialPeriods_Start" ON "FinancialPeriods" ("Start");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    ALTER TABLE "Accounts" ENABLE TRIGGER "TR_Accounts_Fixed";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    CREATE OR REPLACE FUNCTION "Accounting_ValidateEntry"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE header "LedgerEntries"%ROWTYPE; debits numeric; credits numeric; line_count integer;
    original_count integer; cash numeric; payment_amount numeric; payment_type integer;
    payment_invoice uuid; payment_customer uuid; payment_date date;
    BEGIN
    SELECT * INTO header FROM "LedgerEntries" WHERE "Id" = NEW."Id";
    SELECT count(*), coalesce(sum("Debit"), 0), coalesce(sum("Credit"), 0)
    INTO line_count, debits, credits FROM "AccountTransactions" WHERE "LedgerEntryId" = header."Id";
    IF header."PostedAt" IS NULL OR line_count < 2 OR line_count > 1000 OR debits <> credits OR
    debits <= 0 OR debits > 9999999999999.99 THEN
    RAISE EXCEPTION 'AccountingUnbalancedEntry' USING ERRCODE = '23514';
    END IF;
    IF NOT ((header."Kind" IN (1, 4, 7) AND header."ReferenceType" = 1) OR
    (header."Kind" IN (2, 5) AND header."ReferenceType" = 2) OR
    (header."Kind" = 3 AND header."ReferenceType" IN (3, 4, 6)) OR
    (header."Kind" = 6 AND header."ReferenceType" = 4) OR
    (header."Kind" = 9 AND header."ReferenceType" = 7 AND header."InvoiceId" IS NULL AND header."PaymentId" IS NULL) OR
    (header."Kind" = 8 AND header."ReferenceType" = 5 AND header."InvoiceId" IS NULL AND header."PaymentId" IS NULL)) THEN
    RAISE EXCEPTION 'AccountingInvalidReference' USING ERRCODE = '23514';
    END IF;
    IF header."Kind" IN (2, 5) THEN
    SELECT "Amount", "PaymentType", "InvoiceId", "CustomerId", "PaymentDate"
    INTO payment_amount, payment_type, payment_invoice, payment_customer, payment_date
    FROM "Payments" WHERE "Id" = header."PaymentId";
    SELECT coalesce(sum("Debit" - "Credit"), 0) INTO cash FROM "AccountTransactions"
    WHERE "LedgerEntryId" = header."Id" AND "AccountId" = ('a1100000-0000-0000-0000-' || lpad((SELECT "CashAccount"::text FROM "Payments" WHERE "Id" = header."PaymentId"), 12, '0'))::uuid;
    IF payment_amount IS NULL OR payment_amount <= 0 OR payment_invoice IS DISTINCT FROM header."InvoiceId" OR
    payment_date IS DISTINCT FROM header."EntryDate" OR EXISTS (SELECT 1 FROM "AccountTransactions"
    WHERE "LedgerEntryId" = header."Id" AND "CustomerId" IS DISTINCT FROM payment_customer) OR
    (header."Kind" = 2 AND (payment_type <> 0 OR cash <> payment_amount)) OR
    (header."Kind" = 5 AND (payment_type <> 1 OR cash <> -payment_amount)) THEN
    RAISE EXCEPTION 'AccountingPaymentMismatch' USING ERRCODE = '23514';
    END IF;
    END IF;
    IF header."ReferenceType" = 3 AND NOT EXISTS (
    SELECT 1 FROM "DebtItems" d JOIN "AccountTransactions" t ON t."DebtItemId" = d."Id"
    WHERE d."Id" = header."ReferenceId" AND d."Kind" = 2 AND t."LedgerEntryId" = header."Id"
    GROUP BY d."Id", d."OriginalAmount" HAVING sum(t."Debit" - t."Credit") = d."OriginalAmount") THEN
    RAISE EXCEPTION 'AccountingInvalidReference' USING ERRCODE = '23514';
    END IF;
    IF header."ReversesEntryId" IS NOT NULL THEN
    IF NOT EXISTS (SELECT 1 FROM "LedgerEntries" e WHERE e."Id" = header."ReversesEntryId"
    AND e."PostedAt" IS NOT NULL AND e."Kind" <> 6 AND e."EntryDate" <= header."EntryDate"
    AND e."InvoiceId" IS NOT DISTINCT FROM header."InvoiceId"
    AND e."PaymentId" IS NOT DISTINCT FROM header."PaymentId") THEN
    RAISE EXCEPTION 'AccountingReversalUnavailable' USING ERRCODE = '23514';
    END IF;
    SELECT count(*) INTO original_count FROM "AccountTransactions" WHERE "LedgerEntryId" = header."ReversesEntryId";
    IF original_count <> line_count OR EXISTS (
    SELECT "Sequence", "AccountId", "CustomerId", "DebtItemId", "Debit", "Credit"
    FROM "AccountTransactions" WHERE "LedgerEntryId" = header."ReversesEntryId"
    EXCEPT
    SELECT "Sequence", "AccountId", "CustomerId", "DebtItemId", "Credit", "Debit"
    FROM "AccountTransactions" WHERE "LedgerEntryId" = header."Id") THEN
    RAISE EXCEPTION 'AccountingReversalUnavailable' USING ERRCODE = '23514';
    END IF;
    END IF;
    RETURN NULL;
    END $$;
    CREATE OR REPLACE FUNCTION "Accounting_ValidateOperationalEntry"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE h "LedgerEntries"%ROWTYPE; i "Invoices"%ROWTYPE; n integer;
    sales numeric; advances numeric; debts numeric; refunds numeric; cash numeric; purpose integer;
    received numeric; prior_advances numeric; cost numeric; expense numeric; inventory numeric;
    BEGIN
    SELECT * INTO h FROM "LedgerEntries" WHERE "Id" = NEW."Id";
    IF h."Kind" = 6 AND (h."InvoiceId" IS NOT NULL OR h."PaymentId" IS NOT NULL OR
    EXISTS (SELECT 1 FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id" AND "DebtItemId" IS NOT NULL) OR
    EXISTS (SELECT 1 FROM "LedgerEntries" WHERE "Id" = h."ReversesEntryId" AND "Kind" IN (8,9))) THEN
    RAISE EXCEPTION 'AccountingUseSourceCorrection' USING ERRCODE = '23514';
    END IF;
    IF h."EntryDate" = DATE '0001-01-01' THEN
    RAISE EXCEPTION 'AccountingPostingDateInvalid' USING ERRCODE = '23514';
    END IF;
    IF h."InvoiceId" IS NULL THEN RETURN NULL; END IF;
    SELECT * INTO i FROM "Invoices" WHERE "Id" = h."InvoiceId" FOR UPDATE;
    IF NOT FOUND OR i."Type" <> 0 OR i."LegacyInvoiceTypeCode" IS NOT NULL OR
    i."ParentInvoiceId" IS NOT NULL OR i."CustomerId" IS NULL OR
    EXISTS (SELECT 1 FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id" AND "CustomerId" IS DISTINCT FROM i."CustomerId") OR
    EXISTS (SELECT 1 FROM "AccountTransactions" t JOIN "DebtItems" d ON d."Id" = t."DebtItemId"
    WHERE t."LedgerEntryId" = h."Id" AND (d."InvoiceId" IS DISTINCT FROM i."Id" OR d."Kind" <> 1 OR
    (h."Kind" = 1 AND d."OriginalAmount" <> i."RemainingAmount"))) THEN
    RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
    END IF;
    SELECT coalesce(sum("Amount"), 0) INTO received FROM "Payments" WHERE "InvoiceId" = i."Id" AND "PaymentType" = 0;
    IF i."PaidAmount" <> received OR i."PaidAmount" < 0 OR i."PaidAmount" > i."TotalAmount" OR
    (i."Status" = 3 AND i."RemainingAmount" <> 0) OR
    (i."Status" <> 3 AND i."RemainingAmount" <> i."TotalAmount" - received) THEN
    RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
    END IF;
    SELECT coalesce(sum(t."Credit" - t."Debit"), 0) INTO prior_advances FROM "AccountTransactions" t
    JOIN "LedgerEntries" e ON e."Id" = t."LedgerEntryId" WHERE e."InvoiceId" = i."Id" AND e."Id" <> h."Id"
    AND e."PostedAt" IS NOT NULL AND t."AccountId" = 'a1100000-0000-0000-0000-000000000006';
    SELECT count(*),
    coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000001'), 0),
    coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000006'), 0),
    coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000004'), 0),
    coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000008'), 0),
    coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" IN ('a1100000-0000-0000-0000-000000000005','a1100000-0000-0000-0000-000000000013','a1100000-0000-0000-0000-000000000014','a1100000-0000-0000-0000-000000000015')), 0)
    INTO n, sales, advances, debts, refunds, cash FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id";
    IF h."Kind" = 1 THEN
    SELECT coalesce(sum("TotalCost"), 0) INTO cost FROM "StockMovements"
    WHERE "ReferenceType" = 'Invoice' AND "ReferenceId" = i."Id" AND "Type" = 1;
    SELECT coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000010'), 0),
    coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000009'), 0)
    INTO expense, inventory FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id";
    IF NOT EXISTS (SELECT 1 FROM "InvoiceItems" WHERE "InvoiceId" = i."Id") OR EXISTS (
    SELECT 1 FROM
    (SELECT "ProductId", sum("Quantity") AS qty FROM "InvoiceItems" WHERE "InvoiceId" = i."Id" AND "ProductId" IS NOT NULL GROUP BY "ProductId") expected
    FULL JOIN
    (SELECT "ProductId", sum("Quantity") AS qty FROM "StockMovements" WHERE "ReferenceType" = 'Invoice' AND "ReferenceId" = i."Id" AND "Type" = 1 GROUP BY "ProductId") actual
    ON actual."ProductId" = expected."ProductId"
    WHERE actual.qty IS DISTINCT FROM expected.qty) OR EXISTS (
    SELECT 1 FROM "StockMovements" WHERE "ReferenceType" = 'Invoice' AND "ReferenceId" = i."Id"
    AND ("Type" <> 1 OR "WarehouseId" <> i."WarehouseId")) THEN
    RAISE EXCEPTION 'AccountingInventoryPostingMismatch' USING ERRCODE = '23514';
    END IF;
    IF i."Status" NOT IN (6, 7) OR i."TaxAmount" <> 0 OR i."TotalAmount" < 0 OR
    i."PaidAmount" < 0 OR i."RemainingAmount" < 0 OR i."PaidAmount" + i."RemainingAmount" <> i."TotalAmount" OR
    sales <> -i."TotalAmount" OR advances <> i."PaidAmount" OR prior_advances <> i."PaidAmount" OR debts <> i."RemainingAmount" OR
    expense <> cost OR inventory <> -cost OR
    n <> (CASE WHEN i."TotalAmount" > 0 THEN 1 ELSE 0 END) + (CASE WHEN i."PaidAmount" > 0 THEN 1 ELSE 0 END) + (CASE WHEN i."RemainingAmount" > 0 THEN 1 ELSE 0 END) + (CASE WHEN cost > 0 THEN 2 ELSE 0 END) THEN
    RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
    END IF;
    ELSIF h."Kind" = 7 THEN
    IF i."Status" <> 3 OR i."RemainingAmount" <> 0 OR i."PaidAmount" <= 0 OR n <> 2 OR
    advances <> i."PaidAmount" OR prior_advances <> i."PaidAmount" OR refunds <> -i."PaidAmount" THEN
    RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
    END IF;
    ELSIF h."Kind" IN (2, 5) THEN
    SELECT "Purpose" INTO purpose FROM "Payments" WHERE "Id" = h."PaymentId";
    IF (h."Kind" = 2 AND (i."Status" = 3 OR purpose IS DISTINCT FROM 1 OR n <> 2 OR cash <= 0 OR
    (i."Status" IN (6, 7) AND NOT EXISTS (SELECT 1 FROM "LedgerEntries" e WHERE e."InvoiceId" = i."Id" AND e."Kind" = 1 AND e."PostedAt" IS NOT NULL)) OR
    NOT ((advances = -cash AND debts = 0) OR (debts = -cash AND advances = 0)))) OR
    (h."Kind" = 5 AND (i."Status" <> 3 OR purpose IS DISTINCT FROM 3 OR n <> 2 OR cash >= 0 OR refunds <> -cash)) THEN
    RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
    END IF;
    ELSE
    RAISE EXCEPTION 'AccountingInvoicePostingMismatch' USING ERRCODE = '23514';
    END IF;
    RETURN NULL;
    END $$;
    CREATE OR REPLACE FUNCTION "Accounting_ValidateOpeningEntry"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE h "LedgerEntries"%ROWTYPE; o "AccountOpenings"%ROWTYPE; n integer; target uuid; change numeric; equity numeric; before_value numeric; actual numeric; latest date;
    BEGIN
    SELECT * INTO h FROM "LedgerEntries" WHERE "Id" = NEW."Id";
    IF h."Kind" = 6 AND EXISTS (SELECT 1 FROM "LedgerEntries" WHERE "Id" = h."ReversesEntryId" AND "ReferenceType" = 6) THEN
    RAISE EXCEPTION 'AccountingUseSourceCorrection' USING ERRCODE = '23514';
    END IF;
    IF h."ReferenceType" <> 6 THEN RETURN NULL; END IF;
    SELECT * INTO o FROM "AccountOpenings" WHERE "Id" = h."ReferenceId";
    IF NOT FOUND OR h."Kind" <> 3 OR h."InvoiceId" IS NOT NULL OR h."PaymentId" IS NOT NULL OR
    h."OperationId" <> o."OperationId" OR h."EntryDate" <> o."Date" OR h."ActorId" <> o."ActorId" THEN
    RAISE EXCEPTION 'AccountingOpeningInvalid' USING ERRCODE = '23514';
    END IF;
    target := ('a1100000-0000-0000-0000-' || lpad(o."Account"::text,12,'0'))::uuid;
    SELECT count(*), coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = target), 0),
    coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000007'), 0)
    INTO n, change, equity FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id";
    SELECT coalesce(sum(t."Debit" - t."Credit"), 0), max(e."EntryDate") INTO before_value, latest
    FROM "AccountTransactions" t JOIN "LedgerEntries" e ON e."Id" = t."LedgerEntryId"
    WHERE e."Id" <> h."Id" AND e."PostedAt" IS NOT NULL AND t."AccountId" = target;
    IF n <> 2 OR change <> o."VerifiedBalance" - o."BeforeBalance" OR equity <> -change OR before_value <> o."BeforeBalance" OR
    latest > o."Date" OR EXISTS (SELECT 1 FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id" AND ("CustomerId" IS NOT NULL OR "DebtItemId" IS NOT NULL)) THEN
    RAISE EXCEPTION 'AccountingOpeningStale' USING ERRCODE = '23514';
    END IF;
    IF o."Account" = 9 THEN
    SELECT coalesce(sum("TotalCost"), 0) INTO actual FROM "Stocks";
    IF actual <> o."VerifiedBalance" THEN RAISE EXCEPTION 'AccountingOpeningStale' USING ERRCODE = '23514'; END IF;
    END IF;
    RETURN NULL;
    END $$;
    CREATE FUNCTION "Finance_ProtectDocument"() RETURNS trigger LANGUAGE plpgsql AS $$
    BEGIN RAISE EXCEPTION 'AccountingEntryImmutable' USING ERRCODE='23514'; END $$;
    CREATE TRIGGER "TR_FinancialPeriodEvents_Immutable" BEFORE UPDATE OR DELETE ON "FinancialPeriodEvents" FOR EACH ROW EXECUTE FUNCTION "Finance_ProtectDocument"();
    CREATE TRIGGER "TR_CashTransfers_Immutable" BEFORE UPDATE OR DELETE ON "CashTransfers" FOR EACH ROW EXECUTE FUNCTION "Finance_ProtectDocument"();
    CREATE TRIGGER "TR_CashReconciliations_Immutable" BEFORE UPDATE OR DELETE ON "CashReconciliations" FOR EACH ROW EXECUTE FUNCTION "Finance_ProtectDocument"();
    CREATE FUNCTION "Finance_CheckPeriod"() RETURNS trigger LANGUAGE plpgsql AS $$
    BEGIN
    PERFORM pg_advisory_xact_lock(21470125);
    IF TG_OP='DELETE' THEN RAISE EXCEPTION 'AccountingEntryImmutable' USING ERRCODE='23514'; END IF;
    IF EXISTS (SELECT 1 FROM "FinancialPeriods" p WHERE p."Id"<>NEW."Id" AND p."Start"<=NEW."End" AND p."End">=NEW."Start") THEN
    RAISE EXCEPTION 'FinancialPeriodOverlap' USING ERRCODE='23514'; END IF;
    IF TG_OP='UPDATE' AND ((to_jsonb(NEW)-ARRAY['IsClosed','Version','UpdatedAt','UpdatedBy']) IS DISTINCT FROM (to_jsonb(OLD)-ARRAY['IsClosed','Version','UpdatedAt','UpdatedBy']) OR NEW."Version"<>OLD."Version"+1 OR NEW."IsClosed"=OLD."IsClosed") THEN
    RAISE EXCEPTION 'FinancialPeriodStale' USING ERRCODE='23514'; END IF;
    IF NEW."IsClosed" AND NEW."End">CURRENT_DATE THEN RAISE EXCEPTION 'FinancialPeriodFutureClose' USING ERRCODE='23514'; END IF;
    IF TG_OP='INSERT' AND (NEW."Version"<>1 OR NEW."IsClosed") THEN RAISE EXCEPTION 'FinancialPeriodInvalid' USING ERRCODE='23514'; END IF;
    RETURN NEW;
    END $$;
    CREATE TRIGGER "TR_FinancialPeriods_Control" BEFORE INSERT OR UPDATE OR DELETE ON "FinancialPeriods" FOR EACH ROW EXECUTE FUNCTION "Finance_CheckPeriod"();
    CREATE FUNCTION "Finance_RequirePeriodAudit"() RETURNS trigger LANGUAGE plpgsql AS $$
    BEGIN
    IF NOT EXISTS (SELECT 1 FROM "FinancialPeriodEvents" e WHERE e."PeriodId"=NEW."Id" AND e."Version"=NEW."Version" AND e."IsClosed"=NEW."IsClosed" AND length(trim(e."Reason"))>0) THEN
    RAISE EXCEPTION 'FinancialPeriodAuditRequired' USING ERRCODE='23514'; END IF;
    RETURN NULL;
    END $$;
    CREATE CONSTRAINT TRIGGER "TR_FinancialPeriods_Audit" AFTER INSERT OR UPDATE ON "FinancialPeriods" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION "Finance_RequirePeriodAudit"();
    CREATE FUNCTION "Finance_ValidatePeriodEvent"() RETURNS trigger LANGUAGE plpgsql AS $$
    BEGIN
    IF NOT EXISTS (SELECT 1 FROM "FinancialPeriods" p WHERE p."Id"=NEW."PeriodId" AND p."Version">=NEW."Version") OR length(trim(NEW."Reason"))=0 OR length(trim(NEW."ActorName"))=0 THEN
    RAISE EXCEPTION 'FinancialPeriodAuditRequired' USING ERRCODE='23514'; END IF;
    RETURN NULL;
    END $$;
    CREATE CONSTRAINT TRIGGER "TR_FinancialPeriodEvents_Valid" AFTER INSERT ON "FinancialPeriodEvents" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION "Finance_ValidatePeriodEvent"();
    CREATE FUNCTION "Finance_RequireOpenPeriod"() RETURNS trigger LANGUAGE plpgsql AS $$
    BEGIN
    PERFORM pg_advisory_xact_lock(21470125);
    IF NEW."EntryDate" = DATE '0001-01-01' OR NEW."EntryDate">CURRENT_DATE THEN RAISE EXCEPTION 'AccountingPostingDateInvalid' USING ERRCODE='23514'; END IF;
    IF EXISTS (SELECT 1 FROM "FinancialPeriods") AND NOT EXISTS (SELECT 1 FROM "FinancialPeriods" WHERE "Start"<=NEW."EntryDate" AND "End">=NEW."EntryDate" AND NOT "IsClosed") THEN
    RAISE EXCEPTION 'FinancialPeriodNotOpen' USING ERRCODE='23514'; END IF;
    RETURN NEW;
    END $$;
    CREATE TRIGGER "TR_LedgerEntries_OpenPeriod" BEFORE INSERT OR UPDATE ON "LedgerEntries" FOR EACH ROW EXECUTE FUNCTION "Finance_RequireOpenPeriod"();
    CREATE FUNCTION "Finance_ValidateTransfer"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE d "CashTransfers"%ROWTYPE; h "LedgerEntries"%ROWTYPE; n integer; prior numeric; target uuid; source uuid;
    BEGIN
    IF TG_TABLE_NAME='CashTransfers' THEN
    SELECT * INTO d FROM "CashTransfers" WHERE "Id"=NEW."Id";
    SELECT * INTO h FROM "LedgerEntries" WHERE "ReferenceType"=7 AND "ReferenceId"=d."Id";
    ELSE
    SELECT * INTO h FROM "LedgerEntries" WHERE "Id"=NEW."Id";
    IF h."Kind"<>9 THEN RETURN NULL; END IF;
    SELECT * INTO d FROM "CashTransfers" WHERE "Id"=h."ReferenceId";
    END IF;
    IF d."Id" IS NULL OR h."Id" IS NULL OR h."PostedAt" IS NULL OR h."Kind"<>9 OR h."ReferenceType"<>7 OR h."OperationId"<>d."OperationId" OR h."EntryDate"<>d."Date" OR h."ActorId"<>d."ActorId" OR h."Description"<>d."Reason" THEN
    RAISE EXCEPTION 'CashTransferInvalid' USING ERRCODE='23514'; END IF;
    source:=('a1100000-0000-0000-0000-' || lpad(d."FromAccount"::text,12,'0'))::uuid;
    target:=('a1100000-0000-0000-0000-' || lpad(d."ToAccount"::text,12,'0'))::uuid;
    SELECT count(*) INTO n FROM "AccountTransactions" WHERE "LedgerEntryId"=h."Id";
    IF n<>2 OR NOT EXISTS(SELECT 1 FROM "AccountTransactions" WHERE "LedgerEntryId"=h."Id" AND "AccountId"=source AND "Credit"=d."Amount" AND "Debit"=0 AND "CustomerId" IS NULL AND "DebtItemId" IS NULL) OR
    NOT EXISTS(SELECT 1 FROM "AccountTransactions" WHERE "LedgerEntryId"=h."Id" AND "AccountId"=target AND "Debit"=d."Amount" AND "Credit"=0 AND "CustomerId" IS NULL AND "DebtItemId" IS NULL) THEN
    RAISE EXCEPTION 'CashTransferInvalid' USING ERRCODE='23514'; END IF;
    SELECT coalesce(sum(t."Debit"-t."Credit"),0) INTO prior FROM "AccountTransactions" t JOIN "LedgerEntries" e ON e."Id"=t."LedgerEntryId" WHERE t."AccountId"=source AND e."PostedAt" IS NOT NULL AND e."Id"<>h."Id" AND e."EntryDate"<=d."Date";
    IF prior<d."Amount" THEN RAISE EXCEPTION 'CashInsufficientBalance' USING ERRCODE='23514'; END IF;
    RETURN NULL;
    END $$;
    CREATE CONSTRAINT TRIGGER "TR_CashTransfers_Posted" AFTER INSERT ON "CashTransfers" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION "Finance_ValidateTransfer"();
    CREATE CONSTRAINT TRIGGER "TR_LedgerEntries_TransferSource" AFTER INSERT OR UPDATE ON "LedgerEntries" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION "Finance_ValidateTransfer"();
    CREATE FUNCTION "Finance_ValidateReconciliation"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE amount numeric; target uuid;
    BEGIN
    PERFORM pg_advisory_xact_lock(21470125);
    target:=('a1100000-0000-0000-0000-' || lpad(NEW."Account"::text,12,'0'))::uuid;
    SELECT coalesce(sum(t."Debit"-t."Credit"),0) INTO amount FROM "AccountTransactions" t JOIN "LedgerEntries" e ON e."Id"=t."LedgerEntryId" WHERE t."AccountId"=target AND e."PostedAt" IS NOT NULL AND e."EntryDate"<=NEW."Date";
    IF amount<>NEW."BookBalance" OR length(NEW."PositionHash")<>64 OR length(trim(NEW."Evidence"))=0 OR length(trim(NEW."Reason"))=0 OR NEW."Date"=DATE '0001-01-01' OR NEW."Date">CURRENT_DATE THEN
    RAISE EXCEPTION 'CashReconciliationInvalid' USING ERRCODE='23514'; END IF;
    RETURN NEW;
    END $$;
    CREATE TRIGGER "TR_CashReconciliations_Validate" BEFORE INSERT ON "CashReconciliations" FOR EACH ROW EXECUTE FUNCTION "Finance_ValidateReconciliation"();
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261125075312_AddFinancialPeriodsAndCashControls') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261125075312_AddFinancialPeriodsAndCashControls', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261126090949_SupportTrialInvoiceOverselling') THEN
    ALTER TABLE "Stocks" DROP CONSTRAINT "CK_Stocks_TotalCost";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261126090949_SupportTrialInvoiceOverselling') THEN
    ALTER TABLE "StockMovements" ADD "CostAdjustment" numeric(15,2) NOT NULL DEFAULT 0.0;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261126090949_SupportTrialInvoiceOverselling') THEN
    ALTER TABLE "Stocks" ADD CONSTRAINT "CK_Stocks_TotalCost" CHECK (("Quantity" > 0 AND "TotalCost" >= 0) OR ("Quantity" < 0 AND "TotalCost" <= 0) OR ("Quantity" = 0 AND "TotalCost" = 0));
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261126090949_SupportTrialInvoiceOverselling') THEN
    CREATE OR REPLACE FUNCTION "Accounting_ValidateInventoryEntry"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE h "LedgerEntries"%ROWTYPE; m "StockMovements"%ROWTYPE; n integer; value numeric; inventory numeric; counter numeric; correction numeric; expected uuid;
    BEGIN
    SELECT * INTO h FROM "LedgerEntries" WHERE "Id" = NEW."Id";
    IF h."Kind" NOT IN (1, 8) AND NOT (h."Kind" = 3 AND h."ReferenceType" = 6) AND EXISTS (SELECT 1 FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id" AND "AccountId" IN (
    'a1100000-0000-0000-0000-000000000009', 'a1100000-0000-0000-0000-000000000010', 'a1100000-0000-0000-0000-000000000011')) THEN
    RAISE EXCEPTION 'AccountingUseSourceCorrection' USING ERRCODE = '23514';
    END IF;
    IF h."Kind" <> 8 THEN RETURN NULL; END IF;
    SELECT count(*) INTO n FROM "StockMovements" WHERE "ReferenceType" = 'Receipt' AND "ReferenceId" = h."ReferenceId";
    SELECT * INTO m FROM "StockMovements" WHERE "ReferenceType" = 'Receipt' AND "ReferenceId" = h."ReferenceId" LIMIT 1;
    IF n <> 1 OR m."Type" NOT IN (0, 7) OR m."TotalCost" < 0 OR m."TotalCost" + m."CostAdjustment" < 0 OR m."Quantity" <= 0 OR
    (m."Type" = 0 AND m."SupplierId" IS NULL) THEN
    RAISE EXCEPTION 'AccountingInventoryPostingMismatch' USING ERRCODE = '23514';
    END IF;
    expected := CASE WHEN m."Type" = 7 THEN 'a1100000-0000-0000-0000-000000000007'::uuid ELSE 'a1100000-0000-0000-0000-000000000011'::uuid END;
    SELECT count(*), coalesce(sum("Debit" - "Credit") FILTER (WHERE "AccountId" = 'a1100000-0000-0000-0000-000000000009'), 0),
    coalesce(sum("Credit" - "Debit") FILTER (WHERE "AccountId" = expected), 0)
    INTO n, inventory, counter FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id";
    SELECT coalesce(sum("Debit" - "Credit"), 0) INTO correction FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id" AND "AccountId" = 'a1100000-0000-0000-0000-000000000010';
    IF n <> (CASE WHEN m."TotalCost" > 0 THEN 1 ELSE 0 END) + (CASE WHEN m."TotalCost" + m."CostAdjustment" > 0 THEN 1 ELSE 0 END) + (CASE WHEN m."CostAdjustment" <> 0 THEN 1 ELSE 0 END) OR
    inventory <> m."TotalCost" OR counter <> m."TotalCost" + m."CostAdjustment" OR correction <> m."CostAdjustment" OR
    round(m."Quantity" * m."UnitCost", 2) <> m."TotalCost" + m."CostAdjustment" OR EXISTS (
    SELECT 1 FROM "AccountTransactions" WHERE "LedgerEntryId" = h."Id" AND ("CustomerId" IS NOT NULL OR "DebtItemId" IS NOT NULL)) THEN
    RAISE EXCEPTION 'AccountingInventoryPostingMismatch' USING ERRCODE = '23514';
    END IF;
    RETURN NULL;
    END $$;
    CREATE OR REPLACE FUNCTION "Accounting_ValidateStockMovement"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE n integer; q numeric; v numeric;
    BEGIN
    IF NEW."ReferenceType" = 'Receipt' AND (NEW."TotalCost" > 0 OR NEW."CostAdjustment" <> 0) AND NOT EXISTS (
    SELECT 1 FROM "LedgerEntries" WHERE "Kind" = 8 AND "ReferenceType" = 5 AND "ReferenceId" = NEW."ReferenceId" AND "PostedAt" IS NOT NULL) THEN
    RAISE EXCEPTION 'AccountingInventoryPostingMismatch' USING ERRCODE = '23514';
    END IF;
    IF NEW."ReferenceType" = 'Invoice' AND NEW."Type" = 1 AND
    (NEW."TotalCost" > 0 OR EXISTS (SELECT 1 FROM "Invoices" WHERE "Id" = NEW."ReferenceId" AND "TotalAmount" > 0)) AND NOT EXISTS (
    SELECT 1 FROM "LedgerEntries" WHERE "Kind" = 1 AND "InvoiceId" = NEW."ReferenceId" AND "PostedAt" IS NOT NULL) THEN
    RAISE EXCEPTION 'AccountingInventoryPostingMismatch' USING ERRCODE = '23514';
    END IF;
    IF NEW."ReferenceType" = 'Transfer' THEN
    SELECT count(*), coalesce(sum(CASE WHEN "Type" = 4 THEN "Quantity" ELSE -"Quantity" END), 0),
    coalesce(sum(CASE WHEN "Type" = 4 THEN "TotalCost" ELSE -"TotalCost" END), 0)
    INTO n, q, v FROM "StockMovements" WHERE "ReferenceType" = 'Transfer' AND "ReferenceId" = NEW."ReferenceId";
    IF n <> 2 OR q <> 0 OR v <> 0 OR NOT EXISTS (
    SELECT 1 FROM "StockMovements" WHERE "ReferenceType" = 'Transfer' AND "ReferenceId" = NEW."ReferenceId" AND
    "Type" <> NEW."Type" AND "Type" IN (4, 5) AND "ProductId" = NEW."ProductId" AND "WarehouseId" <> NEW."WarehouseId") THEN
    RAISE EXCEPTION 'AccountingInventoryPostingMismatch' USING ERRCODE = '23514';
    END IF;
    END IF;
    RETURN NULL;
    END $$;
    ALTER TABLE "StockMovements" ADD CONSTRAINT "CK_StockMovements_CostAdjustment" CHECK ("CostAdjustment" = 0 OR ("ReferenceType" = 'Receipt' AND "Type" = 0 AND "TotalCost" + "CostAdjustment" >= 0));
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261126090949_SupportTrialInvoiceOverselling') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261126090949_SupportTrialInvoiceOverselling', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261126091925_AddCustomerDebtBook') THEN
    ALTER TABLE "Payments" ADD "DebtAccountPaymentId" uuid;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261126091925_AddCustomerDebtBook') THEN
    ALTER TABLE "Invoices" ADD "DebtWithdrawalHash" character varying(64);
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261126091925_AddCustomerDebtBook') THEN
    CREATE TABLE "DebtAccountPayments" (
        "Id" uuid NOT NULL,
        "DebtAccountId" uuid NOT NULL,
        "Number" character varying(50) NOT NULL,
        "Amount" numeric(15,2) NOT NULL,
        "PaymentMethod" integer NOT NULL,
        "CashAccount" integer NOT NULL,
        "Date" date NOT NULL,
        "Notes" character varying(500),
        "RequestHash" character varying(64) NOT NULL,
        "ActorId" uuid NOT NULL,
        "ActorName" character varying(200) NOT NULL,
        "CreatedAt" timestamp with time zone NOT NULL,
        "CreatedBy" uuid,
        "UpdatedAt" timestamp with time zone,
        "UpdatedBy" uuid,
        CONSTRAINT "PK_DebtAccountPayments" PRIMARY KEY ("Id"),
        CONSTRAINT "CK_DebtAccountPayment_Valid" CHECK ("Amount" > 0 AND "CashAccount" IN (5,13,14,15) AND length("RequestHash") = 64),
        CONSTRAINT "FK_DebtAccountPayments_CustomerDebtAccounts_DebtAccountId" FOREIGN KEY ("DebtAccountId") REFERENCES "CustomerDebtAccounts" ("Id") ON DELETE RESTRICT,
        CONSTRAINT "FK_DebtAccountPayments_Users_ActorId" FOREIGN KEY ("ActorId") REFERENCES security."Users" ("Id") ON DELETE RESTRICT
    );
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261126091925_AddCustomerDebtBook') THEN
    CREATE INDEX "IX_Payments_DebtAccountPaymentId" ON "Payments" ("DebtAccountPaymentId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261126091925_AddCustomerDebtBook') THEN
    CREATE INDEX "IX_DebtAccountPayments_ActorId" ON "DebtAccountPayments" ("ActorId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261126091925_AddCustomerDebtBook') THEN
    CREATE INDEX "IX_DebtAccountPayments_DebtAccountId" ON "DebtAccountPayments" ("DebtAccountId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261126091925_AddCustomerDebtBook') THEN
    CREATE UNIQUE INDEX "IX_DebtAccountPayments_Number" ON "DebtAccountPayments" ("Number");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261126091925_AddCustomerDebtBook') THEN
    ALTER TABLE "Payments" ADD CONSTRAINT "FK_Payments_DebtAccountPayments_DebtAccountPaymentId" FOREIGN KEY ("DebtAccountPaymentId") REFERENCES "DebtAccountPayments" ("Id") ON DELETE RESTRICT;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261126091925_AddCustomerDebtBook') THEN

    CREATE TRIGGER "TR_DebtAccountPayments_Immutable" BEFORE UPDATE OR DELETE ON "DebtAccountPayments" FOR EACH ROW EXECUTE FUNCTION "Finance_ProtectDocument"();
    CREATE FUNCTION "DebtBook_ValidateAccountPayment"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE d "DebtAccountPayments"%ROWTYPE; customer uuid; total numeric; n integer;
    BEGIN
    IF TG_TABLE_NAME='DebtAccountPayments' THEN
    SELECT * INTO d FROM "DebtAccountPayments" WHERE "Id"=NEW."Id";
    ELSE
    IF NEW."DebtAccountPaymentId" IS NULL THEN RETURN NULL; END IF;
    SELECT * INTO d FROM "DebtAccountPayments" WHERE "Id"=NEW."DebtAccountPaymentId";
    END IF;
    SELECT "CustomerId" INTO customer FROM "CustomerDebtAccounts" WHERE "Id"=d."DebtAccountId";
    SELECT count(*),coalesce(sum("Amount"),0) INTO n,total FROM "Payments" WHERE "DebtAccountPaymentId"=d."Id";
    IF d."Id" IS NULL OR customer IS NULL OR d."Amount"<=0 OR total<>d."Amount" OR n=0 OR
    d."Number" <> 'ACC-' || replace(d."Id"::text,'-','') OR EXISTS (
    SELECT 1 FROM "Payments" p LEFT JOIN "Invoices" i ON i."Id"=p."InvoiceId" WHERE p."DebtAccountPaymentId"=d."Id" AND
    (p."CustomerId" IS DISTINCT FROM customer OR p."Amount"<=0 OR p."PaymentType"<>0 OR p."PaymentMethod"<>d."PaymentMethod" OR p."CashAccount"<>d."CashAccount" OR p."PaymentDate"<>d."Date" OR p."CreatedBy" IS DISTINCT FROM d."ActorId" OR
    (p."InvoiceId" IS NOT NULL AND (p."Purpose"<>1 OR i."CustomerId" IS DISTINCT FROM customer OR i."Status" NOT IN (6,7))) OR
    (p."InvoiceId" IS NULL AND p."Purpose"<>2) OR
    NOT EXISTS (SELECT 1 FROM "LedgerEntries" e WHERE e."PaymentId"=p."Id" AND e."Kind"=2 AND e."PostedAt" IS NOT NULL) OR
    (p."InvoiceId" IS NULL AND EXISTS (SELECT 1 FROM "LedgerEntries" e JOIN "AccountTransactions" t ON t."LedgerEntryId"=e."Id" JOIN "DebtItems" item ON item."Id"=t."DebtItemId" WHERE e."PaymentId"=p."Id" AND (item."Kind"<>2 OR item."DebtAccountId"<>d."DebtAccountId"))))) THEN
    RAISE EXCEPTION 'DebtBookPostingMismatch' USING ERRCODE='23514'; END IF;
    RETURN NULL;
    END $$;
    CREATE CONSTRAINT TRIGGER "TR_DebtAccountPayments_Source" AFTER INSERT ON "DebtAccountPayments" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION "DebtBook_ValidateAccountPayment"();
    CREATE CONSTRAINT TRIGGER "TR_Payments_DebtAccountSource" AFTER INSERT ON "Payments" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION "DebtBook_ValidateAccountPayment"();
    INSERT INTO "CustomerDebtAccounts" ("Id","CustomerId","LastActivityAt","RowVersion","CreatedAt")
    SELECT gen_random_uuid(),i."CustomerId",max(coalesce(i."LastActionAt",i."InvoiceDate")),uuid_send(gen_random_uuid()),now()
    FROM "Invoices" i WHERE i."CustomerId" IS NOT NULL AND i."Type"=0 AND i."LegacyInvoiceTypeCode" IS NULL AND i."ParentInvoiceId" IS NULL AND i."Status" IN (6,7)
    AND NOT EXISTS (SELECT 1 FROM "CustomerDebtAccounts" a WHERE a."CustomerId"=i."CustomerId")
    GROUP BY i."CustomerId" ON CONFLICT ("CustomerId") DO NOTHING;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261126091925_AddCustomerDebtBook') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261126091925_AddCustomerDebtBook', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128080324_AddDebtAccountCycles') THEN
    SET CONSTRAINTS ALL IMMEDIATE;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128080324_AddDebtAccountCycles') THEN
    DROP INDEX "IX_CustomerDebtAccounts_CustomerId";
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128080324_AddDebtAccountCycles') THEN
    ALTER TABLE "Invoices" ADD "DebtAccountId" uuid;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128080324_AddDebtAccountCycles') THEN
    ALTER TABLE "CustomerDebtAccounts" ADD "ClosedAt" timestamp with time zone;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128080324_AddDebtAccountCycles') THEN
    ALTER TABLE "CustomerDebtAccounts" ADD "ClosedBy" uuid;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128080324_AddDebtAccountCycles') THEN
    ALTER TABLE "CustomerDebtAccounts" ADD "CycleNumber" integer NOT NULL DEFAULT 1;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128080324_AddDebtAccountCycles') THEN
    CREATE INDEX "IX_Invoices_DebtAccountId" ON "Invoices" ("DebtAccountId");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128080324_AddDebtAccountCycles') THEN
    CREATE INDEX "IX_CustomerDebtAccounts_ClosedBy" ON "CustomerDebtAccounts" ("ClosedBy");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128080324_AddDebtAccountCycles') THEN
    CREATE UNIQUE INDEX "IX_CustomerDebtAccounts_CustomerId" ON "CustomerDebtAccounts" ("CustomerId") WHERE "ClosedAt" IS NULL;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128080324_AddDebtAccountCycles') THEN
    CREATE UNIQUE INDEX "IX_CustomerDebtAccounts_CustomerId_CycleNumber" ON "CustomerDebtAccounts" ("CustomerId", "CycleNumber");
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128080324_AddDebtAccountCycles') THEN
    ALTER TABLE "CustomerDebtAccounts" ADD CONSTRAINT "FK_CustomerDebtAccounts_Users_ClosedBy" FOREIGN KEY ("ClosedBy") REFERENCES security."Users" ("Id") ON DELETE RESTRICT;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128080324_AddDebtAccountCycles') THEN
    ALTER TABLE "Invoices" ADD CONSTRAINT "FK_Invoices_CustomerDebtAccounts_DebtAccountId" FOREIGN KEY ("DebtAccountId") REFERENCES "CustomerDebtAccounts" ("Id") ON DELETE RESTRICT;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128080324_AddDebtAccountCycles') THEN

    CREATE OR REPLACE FUNCTION "Accounting_ProtectDebtAccount"() RETURNS trigger LANGUAGE plpgsql AS $$
    BEGIN
     IF TG_OP='DELETE' THEN RAISE EXCEPTION 'AccountingDebtAccountImmutable' USING ERRCODE='23514'; END IF;
     IF OLD."ClosedAt" IS NOT NULL AND (to_jsonb(NEW)-ARRAY['RowVersion','UpdatedAt','UpdatedBy']) IS DISTINCT FROM (to_jsonb(OLD)-ARRAY['RowVersion','UpdatedAt','UpdatedBy']) THEN
      RAISE EXCEPTION 'DebtBookAccountClosed' USING ERRCODE='23514'; END IF;
     IF (to_jsonb(NEW)-ARRAY['LastActivityAt','ClosedAt','ClosedBy','RowVersion','UpdatedAt','UpdatedBy']) IS DISTINCT FROM
        (to_jsonb(OLD)-ARRAY['LastActivityAt','ClosedAt','ClosedBy','RowVersion','UpdatedAt','UpdatedBy']) THEN
      RAISE EXCEPTION 'AccountingDebtAccountImmutable' USING ERRCODE='23514'; END IF;
     RETURN NEW;
    END $$;
    ALTER TABLE "Invoices" DISABLE TRIGGER "TR_Invoices_RecognizedImmutable";
    UPDATE "Invoices" i SET "DebtAccountId"=a."Id" FROM "CustomerDebtAccounts" a
    WHERE i."CustomerId"=a."CustomerId" AND i."Type"=0 AND i."LegacyInvoiceTypeCode" IS NULL AND i."ParentInvoiceId" IS NULL AND i."Status" IN (6,7);
    ALTER TABLE "Invoices" ENABLE TRIGGER "TR_Invoices_RecognizedImmutable";
    UPDATE "CustomerDebtAccounts" a SET "ClosedAt"=now(),"LastActivityAt"=greatest(a."LastActivityAt",now()),"RowVersion"=uuid_send(gen_random_uuid())
    WHERE NOT EXISTS(SELECT 1 FROM "Invoices" i WHERE i."DebtAccountId"=a."Id" AND i."RemainingAmount">0)
    AND NOT EXISTS(SELECT 1 FROM "DebtItems" d WHERE d."DebtAccountId"=a."Id" AND NOT EXISTS(SELECT 1 FROM "AccountTransactions" t JOIN "LedgerEntries" e ON e."Id"=t."LedgerEntryId" WHERE t."DebtItemId"=d."Id" AND e."PostedAt" IS NOT NULL))
    AND (SELECT coalesce(sum(t."Debit"-t."Credit"),0) FROM "DebtItems" d JOIN "AccountTransactions" t ON t."DebtItemId"=d."Id" JOIN "LedgerEntries" e ON e."Id"=t."LedgerEntryId" WHERE d."DebtAccountId"=a."Id" AND e."PostedAt" IS NOT NULL)=0;
    ALTER TABLE "CustomerDebtAccounts" ADD CONSTRAINT "CK_DebtAccount_Cycle" CHECK ("CycleNumber">0 AND ("ClosedAt" IS NOT NULL OR "ClosedBy" IS NULL));
    ALTER TABLE "DebtAccountPayments" ADD CONSTRAINT "CK_DebtAccountPayment_Description" CHECK ("Notes" IS NOT NULL AND length(btrim("Notes"))>0) NOT VALID;

    CREATE FUNCTION "DebtBook_ProtectCycleMembership"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE aid uuid; owner uuid; closed timestamptz; require_open boolean := true;
    BEGIN
     IF TG_TABLE_NAME='Invoices' THEN
      IF TG_OP='UPDATE' AND OLD."DebtAccountId" IS NOT NULL THEN
       IF NEW."DebtAccountId" IS DISTINCT FROM OLD."DebtAccountId" THEN RAISE EXCEPTION 'DebtBookCycleImmutable' USING ERRCODE='23514'; END IF;
       require_open := false;
      END IF;
      aid := NEW."DebtAccountId";
     ELSE aid := NEW."DebtAccountId";
     END IF;
     IF aid IS NULL THEN RETURN NEW; END IF;
     SELECT "CustomerId","ClosedAt" INTO owner,closed FROM "CustomerDebtAccounts" WHERE "Id"=aid;
     IF owner IS NULL OR (require_open AND closed IS NOT NULL) THEN RAISE EXCEPTION 'DebtBookAccountClosed' USING ERRCODE='23514'; END IF;
     IF TG_TABLE_NAME='Invoices' THEN IF NEW."CustomerId" IS DISTINCT FROM owner THEN RAISE EXCEPTION 'DebtBookCycleMismatch' USING ERRCODE='23514'; END IF; END IF;
     RETURN NEW;
    END $$;
    CREATE TRIGGER "TR_Invoices_DebtCycle" BEFORE INSERT OR UPDATE ON "Invoices" FOR EACH ROW EXECUTE FUNCTION "DebtBook_ProtectCycleMembership"();
    CREATE TRIGGER "TR_DebtItems_OpenCycle" BEFORE INSERT ON "DebtItems" FOR EACH ROW EXECUTE FUNCTION "DebtBook_ProtectCycleMembership"();
    CREATE TRIGGER "TR_DebtAccountPayments_OpenCycle" BEFORE INSERT ON "DebtAccountPayments" FOR EACH ROW EXECUTE FUNCTION "DebtBook_ProtectCycleMembership"();

    CREATE FUNCTION "DebtBook_ValidateClosedCycle"() RETURNS trigger LANGUAGE plpgsql AS $$
    DECLARE aid uuid; closed timestamptz; balance numeric;
    BEGIN
     IF TG_TABLE_NAME='CustomerDebtAccounts' THEN aid:=NEW."Id";
     ELSE SELECT "DebtAccountId" INTO aid FROM "DebtItems" WHERE "Id"=NEW."DebtItemId"; END IF;
     IF aid IS NULL THEN RETURN NULL; END IF;
     SELECT "ClosedAt" INTO closed FROM "CustomerDebtAccounts" WHERE "Id"=aid;
     IF closed IS NULL THEN RETURN NULL; END IF;
     SELECT coalesce(sum(t."Debit"-t."Credit"),0) INTO balance FROM "DebtItems" d JOIN "AccountTransactions" t ON t."DebtItemId"=d."Id" JOIN "LedgerEntries" e ON e."Id"=t."LedgerEntryId" WHERE d."DebtAccountId"=aid AND e."PostedAt" IS NOT NULL;
     IF balance<>0 OR EXISTS(SELECT 1 FROM "Invoices" WHERE "DebtAccountId"=aid AND "RemainingAmount">0)
     OR EXISTS(SELECT 1 FROM "DebtItems" d WHERE d."DebtAccountId"=aid AND NOT EXISTS(SELECT 1 FROM "AccountTransactions" t JOIN "LedgerEntries" e ON e."Id"=t."LedgerEntryId" WHERE t."DebtItemId"=d."Id" AND e."PostedAt" IS NOT NULL))
     THEN RAISE EXCEPTION 'DebtBookUnsettledAccount' USING ERRCODE='23514'; END IF;
     RETURN NULL;
    END $$;
    CREATE CONSTRAINT TRIGGER "TR_DebtAccounts_ClosedBalance" AFTER INSERT OR UPDATE ON "CustomerDebtAccounts" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION "DebtBook_ValidateClosedCycle"();
    CREATE CONSTRAINT TRIGGER "TR_Transactions_ClosedCycle" AFTER INSERT ON "AccountTransactions" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION "DebtBook_ValidateClosedCycle"();
    CREATE OR REPLACE FUNCTION "DebtBook_ValidateAccountPayment"() RETURNS trigger LANGUAGE plpgsql AS $$
                    DECLARE d "DebtAccountPayments"%ROWTYPE; customer uuid; total numeric; n integer;
                    BEGIN
                    IF TG_TABLE_NAME='DebtAccountPayments' THEN
                    SELECT * INTO d FROM "DebtAccountPayments" WHERE "Id"=NEW."Id";
                    ELSE
                    IF NEW."DebtAccountPaymentId" IS NULL THEN RETURN NULL; END IF;
                    SELECT * INTO d FROM "DebtAccountPayments" WHERE "Id"=NEW."DebtAccountPaymentId";
                    END IF;
                    SELECT "CustomerId" INTO customer FROM "CustomerDebtAccounts" WHERE "Id"=d."DebtAccountId";
                    SELECT count(*),coalesce(sum("Amount"),0) INTO n,total FROM "Payments" WHERE "DebtAccountPaymentId"=d."Id";
                    IF d."Id" IS NULL OR customer IS NULL OR d."Amount"<=0 OR total<>d."Amount" OR n=0 OR
                    d."Number" <> 'ACC-' || replace(d."Id"::text,'-','') OR EXISTS (
                    SELECT 1 FROM "Payments" p LEFT JOIN "Invoices" i ON i."Id"=p."InvoiceId" WHERE p."DebtAccountPaymentId"=d."Id" AND
                    (p."CustomerId" IS DISTINCT FROM customer OR p."Amount"<=0 OR p."PaymentType"<>0 OR p."PaymentMethod"<>d."PaymentMethod" OR p."CashAccount"<>d."CashAccount" OR p."PaymentDate"<>d."Date" OR p."CreatedBy" IS DISTINCT FROM d."ActorId" OR
                    (p."InvoiceId" IS NOT NULL AND (p."Purpose"<>1 OR i."CustomerId" IS DISTINCT FROM customer OR i."DebtAccountId" IS DISTINCT FROM d."DebtAccountId" OR i."Status" NOT IN (6,7))) OR
                    (p."InvoiceId" IS NULL AND p."Purpose"<>2) OR
                    NOT EXISTS (SELECT 1 FROM "LedgerEntries" e WHERE e."PaymentId"=p."Id" AND e."Kind"=2 AND e."PostedAt" IS NOT NULL) OR
                    (p."InvoiceId" IS NULL AND EXISTS (SELECT 1 FROM "LedgerEntries" e JOIN "AccountTransactions" t ON t."LedgerEntryId"=e."Id" JOIN "DebtItems" item ON item."Id"=t."DebtItemId" WHERE e."PaymentId"=p."Id" AND (item."Kind"<>2 OR item."DebtAccountId"<>d."DebtAccountId"))))) THEN
                    RAISE EXCEPTION 'DebtBookPostingMismatch' USING ERRCODE='23514'; END IF;
                    RETURN NULL;
                    END $$;
    SET CONSTRAINTS ALL DEFERRED;
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128080324_AddDebtAccountCycles') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261128080324_AddDebtAccountCycles', '10.0.13');
    END IF;
END $EF$;
COMMIT;

START TRANSACTION;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128082634_AddStoreCatalog') THEN
    CREATE SCHEMA IF NOT EXISTS platform;
    CREATE TABLE platform."Stores" (
      "Id" uuid PRIMARY KEY, "Name" varchar(200) NOT NULL, "Slug" varchar(40) NOT NULL UNIQUE,
      "DatabaseName" varchar(64) NOT NULL UNIQUE, "State" integer NOT NULL,
      "OwnerName" varchar(200) NOT NULL, "OwnerUserName" varchar(100) NOT NULL, "OwnerEmail" varchar(256) NOT NULL,
      "RequestHash" varchar(64) NOT NULL, "CreatedBy" uuid NOT NULL REFERENCES security."Users"("Id") ON DELETE RESTRICT,
      "CreatedAt" timestamptz NOT NULL, "Version" integer NOT NULL DEFAULT 1,
      CONSTRAINT "CK_Store_Registration" CHECK (
        "State" IN (1,2,3,4) AND "Version">0 AND length(btrim("Name"))>0 AND length(btrim("OwnerName"))>0
        AND length(btrim("OwnerUserName"))>0 AND length(btrim("OwnerEmail"))>0 AND length("RequestHash")=64
        AND "Slug" ~ '^[a-z0-9][a-z0-9-]{1,39}$' AND "DatabaseName"='nts_trial_'||replace("Id"::text,'-',''))
    );
    CREATE FUNCTION platform."ProtectStoreRegistration"() RETURNS trigger LANGUAGE plpgsql AS $$
    BEGIN
      IF TG_OP='DELETE' THEN RAISE EXCEPTION 'StoreRegistrationRetained' USING ERRCODE='23514'; END IF;
      IF (to_jsonb(NEW)-ARRAY['State','Version']) IS DISTINCT FROM (to_jsonb(OLD)-ARRAY['State','Version'])
        OR NEW."Version"<>OLD."Version"+1 OR NOT (
          (OLD."State"=1 AND NEW."State" IN (2,3)) OR (OLD."State"=3 AND NEW."State"=1)
          OR (OLD."State"=2 AND NEW."State"=4) OR (OLD."State"=4 AND NEW."State"=2))
      THEN RAISE EXCEPTION 'StoreChanged' USING ERRCODE='23514'; END IF;
      RETURN NEW;
    END $$;
    CREATE TRIGGER "TR_Stores_Registration" BEFORE UPDATE OR DELETE ON platform."Stores" FOR EACH ROW EXECUTE FUNCTION platform."ProtectStoreRegistration"();
    END IF;
END $EF$;

DO $EF$
BEGIN
    IF NOT EXISTS(SELECT 1 FROM "__EFMigrationsHistory" WHERE "MigrationId" = '20261128082634_AddStoreCatalog') THEN
    INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
    VALUES ('20261128082634_AddStoreCatalog', '10.0.13');
    END IF;
END $EF$;
COMMIT;

