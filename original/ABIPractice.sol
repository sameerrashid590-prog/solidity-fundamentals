// SPDX-License-Identifier: MIT
  pragma solidity ^0.8.20;

  contract ABIPractice {

      uint256 public age;

      function setAge(uint256 newAge) public {
          age = newAge;
      }

      // 1. Standard encoding
      function encodeData()
          public pure returns (bytes memory)
      {
          return abi.encode(uint256(25), "Ali");
      }

      // 2. Decoding
      function decodeData(bytes memory data)
          public pure returns (uint256, string memory)
      {
          return abi.decode(data, (uint256, string));
      }

      // 3. Packed encoding
      function packedData()
          public pure returns (bytes memory)
      {
          return abi.encodePacked(uint8(25), uint8(10));
      }

      // 4. Encode using signature
      function encodeSignature()
          public pure returns (bytes memory)
      {
          return abi.encodeWithSignature(
              "setAge(uint256)", 25
          );
      }

      // 5. Encode using selector
      function encodeSelector()
          public pure returns (bytes memory)
      {
          return abi.encodeWithSelector(
              this.setAge.selector, 25
          );
      }

      // 6. Type-checked function call encoding
      function encodeCallExample()
          public pure returns (bytes memory)
      {
          return abi.encodeCall(
              this.setAge, (25)
          );
      }

      // Function selector
      function getSelector()
          public pure returns (bytes4)
      {
          return this.setAge.selector;
      }
  }
