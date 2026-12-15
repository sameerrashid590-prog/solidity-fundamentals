// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MyStorage {

    uint256 public age = 25;
    string public name = "Ali";
    bool public active = true;

    function getAge() public view returns (uint256) {
        return age;
    }

    function add(uint256 a, uint256 b)
        public
        pure
        returns (uint256)
    {
        return a + b;
    }

    function setAge(uint256 newAge) public {
        age = newAge;
    }
}
