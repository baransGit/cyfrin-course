//SPDX-Licensed-Identifier :MIT

pragma solidity ^0.8.18;
import {Test, console} from "forge-std/Test.sol";
import {DSCEngine} from "src/DSCEngine.sol";
import {DecentralizedStableCoin} from "src/DecentralizedStableCoin.sol";
contract TestDSCEngine is Test {
    DSCEngine dscEngine;
    DecentralizedStableCoin dsc;
    function setUp() public {
        vm.startBroadcast();

        dsc = new DecentralizedStableCoin();
    }
}
