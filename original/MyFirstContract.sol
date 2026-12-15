// SPDX-License-Identifier: MIT
  pragma solidity ^0.8.20;

  contract MyFirstContract {
      uint256 public number = 10;

      function setNumber(uint256 newNumber) public {
          number = newNumber;
      }
  }
