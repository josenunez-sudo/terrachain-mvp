import os
from web3 import Web3
RPC = os.getenv("BASE_SEPOLIA_RPC", "https://sepolia.base.org")
w3 = Web3(Web3.HTTPProvider(RPC))
LEASE_MANAGER_ADDRESS = os.getenv("LEASE_MANAGER_ADDRESS")
RENT_ESCROW_ADDRESS = os.getenv("RENT_ESCROW_ADDRESS")
SECURITY_DEPOSIT_VAULT_ADDRESS = os.getenv("SECURITY_DEPOSIT_VAULT_ADDRESS")
MAINTENANCE_TICKET_ADDRESS = os.getenv("MAINTENANCE_TICKET_ADDRESS")
LEASE_MANAGER_ABI = [{"inputs":[{"components":[
    {"internalType":"address","name":"tenant","type":"address"},
    {"internalType":"address","name":"landlord","type":"address"},
    {"internalType":"address","name":"rentRecipient","type":"address"},
    {"internalType":"uint256","name":"rentAmountUSDC","type":"uint256"},
    {"internalType":"uint256","name":"dueDay","type":"uint256"},
    {"internalType":"uint256","name":"graceDays","type":"uint256"},
    {"internalType":"uint256","name":"securityDepositUSDC","type":"uint256"},
    {"internalType":"uint64","name":"startDate","type":"uint64"},
    {"internalType":"uint64","name":"endDate","type":"uint64"},
    {"internalType":"bytes32","name":"offchainLeaseHash","type":"bytes32"}],
    "internalType":"struct LeaseManager.LeaseTerms","name":"t","type":"tuple"}],
   "name":"createLease","outputs":[{"internalType":"uint256","name":"leaseId","type":"uint256"}],
   "stateMutability":"nonpayable","type":"function"}]
RENT_ESCROW_ABI = [
  {"inputs":[{"internalType":"uint256","name":"leaseId","type":"uint256"},{"internalType":"uint256","name":"amountUSDC","type":"uint256"}],
   "name":"pay","outputs":[],"stateMutability":"nonpayable","type":"function"},
  {"inputs":[{"internalType":"uint256","name":"leaseId","type":"uint256"},{"internalType":"address","name":"to","type":"address"},{"internalType":"uint256","name":"amount","type":"uint256"}],
   "name":"withdraw","outputs":[],"stateMutability":"nonpayable","type":"function"}]
SECURITY_DEPOSIT_ABI = [
  {"inputs":[{"internalType":"uint256","name":"leaseId","type":"uint256"},{"internalType":"uint256","name":"amountUSDC","type":"uint256"},{"internalType":"address","name":"from","type":"address"}],
   "name":"lock","outputs":[],"stateMutability":"nonpayable","type":"function"},
  {"inputs":[{"internalType":"uint256","name":"leaseId","type":"uint256"},{"internalType":"address","name":"toTenant","type":"address"},{"internalType":"address","name":"toLandlord","type":"address"},{"internalType":"uint256","name":"tenantAmt","type":"uint256"},{"internalType":"uint256","name":"landlordAmt","type":"uint256"}],
   "name":"release","outputs":[],"stateMutability":"nonpayable","type":"function"}]
MAINTENANCE_TICKET_ABI = [
  {"inputs":[{"internalType":"bytes32","name":"offchainHash","type":"bytes32"},{"internalType":"uint256","name":"maxBudgetUSDC","type":"uint256"},{"internalType":"address","name":"vendor","type":"address"}],
   "name":"open","outputs":[{"internalType":"uint256","name":"id","type":"uint256"}],"stateMutability":"nonpayable","type":"function"},
  {"inputs":[{"internalType":"uint256","name":"id","type":"uint256"},{"internalType":"uint256","name":"amountUSDC","type":"uint256"},{"internalType":"address","name":"from","type":"address"}],
   "name":"fund","outputs":[],"stateMutability":"nonpayable","type":"function"},
  {"inputs":[{"internalType":"uint256","name":"id","type":"uint256"},{"internalType":"uint256","name":"amountUSDC","type":"uint256"}],
   "name":"approveAndPayout","outputs":[],"stateMutability":"nonpayable","type":"function"}]
def _contract(addr, abi):
    if not addr: raise RuntimeError("Contract address not set in env")
    return w3.eth.contract(address=Web3.to_checksum_address(addr), abi=abi)
lease_manager = lambda: _contract(LEASE_MANAGER_ADDRESS, LEASE_MANAGER_ABI)
rent_escrow = lambda: _contract(RENT_ESCROW_ADDRESS, RENT_ESCROW_ABI)
security_deposit = lambda: _contract(SECURITY_DEPOSIT_VAULT_ADDRESS, SECURITY_DEPOSIT_ABI)
maintenance_ticket = lambda: _contract(MAINTENANCE_TICKET_ADDRESS, MAINTENANCE_TICKET_ABI)
