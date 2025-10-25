// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;
contract DummyUSDC {
    string public name="Dummy USDC"; string public symbol="dUSDC"; uint8 public decimals=6;
    mapping(address=>uint256) public balanceOf; mapping(address=>mapping(address,uint256)) public allowance;
    constructor(){ balanceOf[msg.sender]=1_000_000_000_000; }
    function transfer(address to,uint256 value) external returns(bool){ require(balanceOf[msg.sender]>=value,"bal"); balanceOf[msg.sender]-=value; balanceOf[to]+=value; return true; }
    function approve(address spender,uint256 value) external returns(bool){ allowance[msg.sender][spender]=value; return true; }
    function transferFrom(address from,address to,uint256 value) external returns(bool){ require(balanceOf[from]>=value,"bal"); require(allowance[from][msg.sender]>=value,"allow"); allowance[from][msg.sender]-=value; balanceOf[from]-=value; balanceOf[to]+=value; return true; }
}
