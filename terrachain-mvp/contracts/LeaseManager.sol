// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
contract LeaseManager {
    enum Status { Inactive, Active, Paused, Terminated }
    struct LeaseTerms {
        address tenant; address landlord; address rentRecipient;
        uint256 rentAmountUSDC; uint256 dueDay; uint256 graceDays; uint256 securityDepositUSDC;
        uint64 startDate; uint64 endDate; bytes32 offchainLeaseHash;
    }
    struct Lease { LeaseTerms terms; Status status; }
    uint256 public nextLeaseId; mapping(uint256=>Lease) public leases; address public admin;
    event LeaseCreated(uint256 indexed leaseId, address tenant, address landlord);
    event LeaseStatus(uint256 indexed leaseId, Status status);
    modifier onlyAdmin(){ require(msg.sender==admin,"not admin"); _; }
    constructor(address _admin){ admin=_admin; }
    function createLease(LeaseTerms calldata t) external onlyAdmin returns (uint256 leaseId){
        require(t.tenant!=address(0)&&t.landlord!=address(0),"bad parties"); require(t.dueDay>=1&&t.dueDay<=28,"bad due day");
        leaseId=++nextLeaseId; leases[leaseId]=Lease({terms:t,status:Status.Active});
        emit LeaseCreated(leaseId,t.tenant,t.landlord); emit LeaseStatus(leaseId,Status.Active);
    }
    function setStatus(uint256 leaseId, Status s) external onlyAdmin { leases[leaseId].status=s; emit LeaseStatus(leaseId,s); }
    function getTerms(uint256 leaseId) external view returns (LeaseTerms memory) { return leases[leaseId].terms; }
}
