pragma solidity ^0.8.17;

contract Hello {
    string public greeting = "Hello, Web3!";

    function setGreeting(string calldata _g) external {
        greeting = _g;
    }
}
