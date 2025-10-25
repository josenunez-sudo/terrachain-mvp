// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
interface IERC20 { function transferFrom(address,address,uint256) external returns (bool); function transfer(address,uint256) external returns (bool); }
contract MaintenanceTicket {
    IERC20 public usdc; address public admin;
    struct Ticket { address vendor; uint256 funded; uint256 budget; bytes32 offchainHash; bool paid; }
    uint256 public nextId; mapping(uint256=>Ticket] public tickets;
    event TicketOpened(uint256 indexed id,address vendor,uint256 budget); event Funded(uint256 indexed id,uint256 amount); event TicketPaid(uint256 indexed id,address vendor,uint256 amount);
    modifier onlyAdmin(){ require(msg.sender==admin,"not admin"); _; }
    constructor(address _usdc,address _admin){ usdc=IERC20(_usdc); admin=_admin; }
    function open(bytes32 offchainHash,uint256 maxBudgetUSDC,address vendor) external onlyAdmin returns (uint256 id){ id=++nextId; tickets[id]=Ticket({vendor:vendor,funded:0,budget:maxBudgetUSDC,offchainHash:offchainHash,paid:false}); emit TicketOpened(id,vendor,maxBudgetUSDC); }
    function fund(uint256 id,uint256 amountUSDC,address from) external onlyAdmin { require(usdc.transferFrom(from,address(this),amountUSDC),"transferFrom failed"); tickets[id].funded+=amountUSDC; emit Funded(id,amountUSDC); }
    function approveAndPayout(uint256 id,uint256 amountUSDC) external onlyAdmin { Ticket storage t=tickets[id]; require(!t.paid,"already"); require(amountUSDC<=t.funded && amountUSDC<=t.budget,"exceeds"); t.funded-=amountUSDC; t.paid=true; require(usdc.transfer(t.vendor,amountUSDC),"transfer failed"); emit TicketPaid(id,t.vendor,amountUSDC); }
}
