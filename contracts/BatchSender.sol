// SPDX-License-Identifier: MIT
pragma solidity 0.8.28;

contract BatchSender {
    event Sent(address indexed from, address indexed to, uint256 amount);

    // Send equal `amount` to each address in `tos`. Caller must send amount * tos.length
    function sendEqual(address[] calldata tos, uint256 amount) external payable {
        uint256 need = amount * tos.length;
        require(msg.value == need, "BatchSender: incorrect ETH sent");

        for (uint256 i = 0; i < tos.length; ++i) {
            payable(tos[i]).transfer(amount);
            emit Sent(msg.sender, tos[i], amount);
        }
    }

    // Utility: check how much ETH required for given recipients & amount
    function requiredValue(address[] calldata tos, uint256 amount) external pure returns (uint256) {
        return amount * tos.length;
    }
}
