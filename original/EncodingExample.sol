// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract EncodingExample {

    function encodeData()
        public
        pure
        returns (bytes memory)
    {
        return abi.encode(uint256(25), "Ali");
    }

    function decodeData(bytes memory data)
        public
        pure
        returns (uint256, string memory)
    {
        return abi.decode(data, (uint256, string));
    }

    function encodeAndDecode()
        public
        pure
        returns (uint256, string memory)
    {
        bytes memory data = abi.encode(uint256(25), "Ali");

        (uint256 age, string memory name) =
            abi.decode(data, (uint256, string));

        return (age, name);
    }
}
