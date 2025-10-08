using { cuid, managed, Currency } from '@sap/cds/common';

namespace purchasecontracts;

entity Suppliers : cuid, managed {
  name           : String(100) not null;
  contactPerson  : String(100);
  email          : String(100);
  phone          : String(20);
  address        : String(255);
  city           : String(100);
  country        : String(100);
  capabilities   : String(500);
  status         : String(20) default 'Active';
  contracts      : Association to many PurchaseContracts on contracts.supplier = $self;
}

entity BudgetCategories : cuid {
  name        : String(100) not null;
  description : String(255);
  budgets     : Composition of many ContractBudgets on budgets.category = $self;
}

entity PurchaseContracts : cuid, managed {
  contractNumber : String(50) not null;
  title          : String(200) not null;
  description    : String(1000);
  supplier       : Association to Suppliers not null;
  startDate      : Date not null;
  endDate        : Date not null;
  totalValue     : Decimal(15,2) not null;
  currency       : Currency;
  status         : String(20) default 'Draft';
  budgets        : Composition of many ContractBudgets on budgets.contract = $self;
}

entity ContractBudgets : cuid, managed {
  contract        : Association to PurchaseContracts not null;
  category        : Association to BudgetCategories not null;
  allocatedAmount : Decimal(15,2) not null;
  spentAmount     : Decimal(15,2) default 0;
  remainingAmount : Decimal(15,2);
}