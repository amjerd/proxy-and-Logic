# 🏦 Upgradeable Bank Smart Contract  

This project demonstrates an Upgradeable Bank using the Proxy + Logic pattern in Solidity.  
It shows how to upgrade smart contract logic without losing stored funds or user data.

When users deposit or withdraw, all Ether and balances remain in the Proxy contract,  
while the Logic contract simply executes the functions.  
Even after upgrading the Logic contract, the Proxy keeps all balances and data safe.

⚠️ Note: This version is not gas-optimized and not security-audited — built mainly for learning and experimentation.

---

### Tech Stack
- Solidity ^0.8.x
- Proxy + Logic architecture
- Delegatecall pattern
- Custom non-reentrancy guard

#Solidity #Blockchain #SmartContracts #ProxyPattern #Web3 #UpgradeableContracts
