using { purchasecontracts } from '../db/schema';

service PurchaseContractService {
  
  @odata.draft.enabled
  entity Suppliers as projection on purchasecontracts.Suppliers;
  
  @odata.draft.enabled
  entity PurchaseContracts as projection on purchasecontracts.PurchaseContracts;
  
  entity ContractBudgets as projection on purchasecontracts.ContractBudgets;
  
  entity BudgetCategories as projection on purchasecontracts.BudgetCategories;
}