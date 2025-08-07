// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Test, console} from "forge-std/Test.sol";

import {FundMe} from "../../src/FundMe.sol";

import {DeployFundMe} from "../../script/DeployFundMe.s.sol";

import {FundFundMe, WithdrawFundMe} from "../../script/Interactions.s.sol";

contract InteractionsTest is Test {
    FundMe fundMe;

    address USER = makeAddr("user");
    uint256 constant SEND_VALUE = 10e18; // 10 ETH in wei
    uint256 constant STARTING_BALANCE = 10e18;
    uint256 constant GAS_PRICE = 1;

    function setUp() external {
        // Deploy the FundMe contract using the deployment script
        DeployFundMe deployFundMe = new DeployFundMe();
        fundMe = deployFundMe.run();
        vm.deal(USER, STARTING_BALANCE); // Give USER 10 ETH
    }

    function testUserCanFundInteractions() public {
        uint256 userStartingBalance = address(USER).balance;
        uint256 ownerStartingBalance = address(fundMe.getOwner()).balance;
        uint256 originalFundMeBalance = address(fundMe).balance;

        vm.prank(USER);
        fundMe.fund{value: SEND_VALUE}();

        // FundFundMe fundFundMe = new FundFundMe();
        // fundFundMe.fundFundMe(address(fundMe));

        WithdrawFundMe withdrawFundMe = new WithdrawFundMe();
        withdrawFundMe.withdrawFundMe(address(fundMe));

        uint256 newUserBalance = address(USER).balance;
        uint256 newOwnerBalance = address(fundMe.getOwner()).balance;
        console.log("address of the owner:", fundMe.getOwner());
        console.log("my address:", msg.sender);

        assert(address(fundMe).balance == 0);
        assertEq(newUserBalance + SEND_VALUE, userStartingBalance);
        assertEq(
            ownerStartingBalance + SEND_VALUE + originalFundMeBalance,
            newOwnerBalance
        );
    }
}
