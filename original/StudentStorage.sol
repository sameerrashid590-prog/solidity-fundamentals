// SPDX-License-Identifier: MIT
  pragma solidity ^0.8.20;

  contract StudentStorage {
      address public owner;
      string public studentName = "Sameer";
      uint256 public studentAge = 25;
      bool public isActive = true;

      uint256[] public numbers;
      mapping(address => uint256) public scores;

      constructor() {
          owner = msg.sender;
      }

      function updateStudent(
          string memory _name,
          uint256 _age
      ) public {
          studentName = _name;
          studentAge = _age;
      }

      function addNumber(uint256 _number) public {
          numbers.push(_number);
      }

      function setMyScore(uint256 _score) public {
          scores[msg.sender] = _score;
      }

      function getStudent()
          public
          view
          returns (string memory, uint256, bool)
      {
          return (studentName, studentAge, isActive);
      }
  }
