namespace purchaseContractManagement;
using { cuid, Currency } from '@sap/cds/common';

entity Suppliers : cuid {
  name: String(100);
  contactEmail: String(100);
  phoneNumber: String(20);
  address: String(200);
  status: String(10);
  contracts: Association to many PurchaseContracts on contracts.supplier = $self;
}

entity PurchaseContracts : cuid {
  contractNumber: String(20);
  title: String(100);
  description: String(500);
  startDate: Date;
  endDate: Date;
  totalContractValue: Decimal(15,2);
  Currency: Currency;
  status: String(15);
  supplier: Association to Suppliers;
  budgets: Composition of many ContractBudgets on budgets.purchaseContract = $self;
}

entity ContractBudgets : cuid {
  budgetName: String(100);
  targetAmount: Decimal(15,2);
  Currency: Currency;
  spentAmount: Decimal(15,2);
  remainingAmount: Decimal(15,2) = (targetAmount - spentAmount) stored;
  budgetCategory: String(50);
  status: String(15);
  purchaseContract: Association to PurchaseContracts;
}

