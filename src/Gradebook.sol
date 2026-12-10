// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract Gradebook {
    mapping(address => uint256) public scores;
    event Recorded(address indexed student, uint256 score);

    function record(uint256 score) external {
        require(score <= 100, "Maximum score is 100");
        scores[msg.sender] = score;
        emit Recorded(msg.sender, score);
    }

    function passed(uint256 score) public pure returns (bool) {
        return score >= 50 && score <= 100;
    }
}
