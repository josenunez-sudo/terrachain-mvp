import { expect } from "chai";
import { ethers } from "hardhat";
describe("TerraChain MVP", function () {
  it("deploys", async function () {
    const [admin] = await ethers.getSigners();
    const DummyUSDC = await ethers.getContractFactory("DummyUSDC");
    const usdc = await DummyUSDC.deploy(); await usdc.deployed();
    const LeaseManager = await ethers.getContractFactory("LeaseManager");
    const lm = await LeaseManager.deploy(admin.address); await lm.deployed();
    const RentEscrow = await ethers.getContractFactory("RentEscrow");
    const re = await RentEscrow.deploy(usdc.address, lm.address, admin.address); await re.deployed();
    expect(await re.admin()).to.eq(admin.address);
  });
});
