// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
interface IERC20 { function transferFrom(address,address,uint256) external returns (bool); function transfer(address,uint256) external returns (bool); }
contract RentEscrow {
    IERC20 public usdc; address public admin; address public leaseManager;
    mapping(uint256=>uint256) public balances; mapping(uint256=>uint256) public paidTotal;
    event RentPaid(uint256 indexed leaseId, address payer, uint256 amount); event Withdrawn(uint256 indexed leaseId, address to, uint256 amount);
    modifier onlyAdmin(){ require(msg.sender==admin,"not admin"); _; }
    constructor(address _usdc,address _leaseManager,address _admin){ usdc=IERC20(_usdc); leaseManager=_leaseManager; admin=_admin; }
    function pay(uint256 leaseId,uint256 amountUSDC) external {
        require(amountUSDC>0,"zero"); require(usdc.transferFrom(msg.sender,address(this),amountUSDC),"transferFrom failed");
        balances[leaseId]+=amountUSDC; paidTotal[leaseId]+=amountUSDC; emit RentPaid(leaseId,msg.sender,amountUSDC);
    }
    function withdraw(uint256 leaseId,address to,uint256 amount) external onlyAdmin {
        require(balances[leaseId]>=amount,"insufficient"); balances[leaseId]-=amount; require(usdc.transfer(to,amount),"transfer failed");
        emit Withdrawn(leaseId,to,amount);
    }
}
