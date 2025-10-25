import { ethers } from "hardhat";
import * as dotenv from "dotenv";
dotenv.config();
async function main() {
  const [deployer] = await ethers.getSigners();
  console.log("Deploying with:", deployer.address);
  const admin = deployer.address;
  const USDC = process.env.USDC_CONTRACT as string;
  if (!USDC) throw new Error("USDC_CONTRACT not set");
  const LeaseManager = await ethers.getContractFactory("LeaseManager");
  const leaseManager = await LeaseManager.deploy(admin);
  await leaseManager.deployed();
  console.log("LeaseManager:", leaseManager.address);
  const RentEscrow = await ethers.getContractFactory("RentEscrow");
  const rentEscrow = await RentEscrow.deploy(USDC, leaseManager.address, admin);
  await rentEscrow.deployed();
  console.log("RentEscrow:", rentEscrow.address);
  const SecurityDepositVault = await ethers.getContractFactory("SecurityDepositVault");
  const sdv = await SecurityDepositVault.deploy(USDC, admin);
  await sdv.deployed();
  console.log("SecurityDepositVault:", sdv.address);
  const MaintenanceTicket = await ethers.getContractFactory("MaintenanceTicket");
  const mt = await MaintenanceTicket.deploy(USDC, admin);
  await mt.deployed();
  console.log("MaintenanceTicket:", mt.address);
}
main().catch((e)=>{ console.error(e); process.exit(1); });
