// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

contract Encoding{ 
    function combineStrings()public pure returns(string memory){
        return string(abi.encodePacked("Hello"," World"));
    }
    function encodeNumber()public pure returns(bytes memory){
        bytes memory number= abi.encode(1);
        return number;
    }
}