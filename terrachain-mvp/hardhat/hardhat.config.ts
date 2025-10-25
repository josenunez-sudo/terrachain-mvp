import { HardhatUserConfig } from "hardhat/config";
import "@nomicfoundation/hardhat-toolbox";
import * as dotenv from "dotenv";
dotenv.config();
const PRIVATE_KEY = process.env.PRIVATE_KEY || "";
const BASE_SEPOLIA_RPC = process.env.BASE_SEPOLIA_RPC || "https://sepolia.base.org";
const config: HardhatUserConfig = {
  solidity: { version: "0.8.24", settings: { optimizer: { enabled: true, runs: 200 } } },
  networks: { hardhat: {}, base_sepolia: { url: BASE_SEPOLIA_RPC, accounts: PRIVATE_KEY ? [ "0x" + PRIVATE_KEY ] : [] } },
  etherscan: { apiKey: process.env.ETHERSCAN_API_KEY || "" }
};
export default config;
