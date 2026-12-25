// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract CSTAKCoin is ERC721URIStorage, Ownable {
    uint256 public constant TOKEN_ID = 1;
    bool public minted;

    error AlreadyMinted();

    constructor() ERC721("CSTAK Coin", "CSTAK") Ownable(msg.sender) {}

    function mint(address to, string memory tokenURI) public onlyOwner returns (uint256) {
        if (minted) revert AlreadyMinted();
        minted = true;
        _safeMint(to, TOKEN_ID);
        _setTokenURI(TOKEN_ID, tokenURI);
        return TOKEN_ID;
    }
}
