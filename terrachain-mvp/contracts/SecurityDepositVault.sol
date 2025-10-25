// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
interface IERC20 { function transferFrom(address,address,uint256) external returns (bool); function transfer(address,uint256) external returns (bool); }
contract SecurityDepositVault {
    IERC20 public usdc; address public admin; mapping(uint256=>uint256) public deposit;
    event DepositLocked(uint256 indexed leaseId,uint256 amount); event DepositReleased(uint256 indexed leaseId,address toTenant,address toLandlord,uint256 tenantAmt,uint256 landlordAmt);
    modifier onlyAdmin(){ require(msg.sender==admin,"not admin"); _; }
    constructor(address _usdc,address _admin){ usdc=IERC20(_usdc); admin=_admin; }
    function lock(uint256 leaseId,uint256 amountUSDC,address from) external onlyAdmin { require(usdc.transferFrom(from,address(this),amountUSDC),"transferFrom failed"); deposit[leaseId]+=amountUSDC; emit DepositLocked(leaseId,amountUSDC); }
    function release(uint256 leaseId,address toTenant,address toLandlord,uint256 tenantAmt,uint256 landlordAmt) external onlyAdmin {
        uint256 total=tenantAmt+landlordAmt; require(deposit[leaseId]>=total,"insufficient"); deposit[leaseId]-=total;
        if(tenantAmt>0) require(usdc.transfer(toTenant,tenantAmt),"tenant xfer failed"); if(landlordAmt>0) require(usdc.transfer(toLandlord,landlordAmt),"landlord xfer failed");
        emit DepositReleased(leaseId,toTenant,toLandlord,tenantAmt,landlordAmt);
    }
}
