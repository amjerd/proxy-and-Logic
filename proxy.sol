// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract BankProxy {
    address public logicContract; // points to the current logic
    address public owner;

    constructor(address _logic) {
        logicContract = _logic;
        owner = msg.sender;
    }

    // upgrade to new logic contract
    function upgrade(address _newLogic) public {
        require(msg.sender == owner, "Only owner can upgrade");
        logicContract = _newLogic;
    }

    // fallback: forwards everything to logic contract
    fallback() external payable {
        (bool success,) = logicContract.delegatecall(msg.data);
        require(success, "delegatecall failed");
    }

    // receive ether directly
    receive() external payable {}
}
