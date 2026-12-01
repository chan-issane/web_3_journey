// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SimpleStorage {
    uint256 private favoriteNumber;

    // 1. A Struct (Custom data type, just like C++)
    struct Person {
        uint256 favoriteNumber;
        string name;
    }

    // 2. A Dynamic Array (Like std::vector<Person> in C++)
    Person[] public listOfPeople;

    // 3. A Mapping (Like std::unordered_map<string, uint256> in C++)
    // Fast O(1) lookup: Name --> Favorite Number
    mapping(string => uint256) public nameToFavoriteNumber;

    function store(uint256 _favoriteNumber) public {
        favoriteNumber = _favoriteNumber;
    }

    function retrieve() public view returns (uint256) {
        return favoriteNumber;
    }

    // Add a person to both our Array AND our Mapping
    function addPerson(string memory _name, uint256 _favoriteNumber) public {
        listOfPeople.push(Person(_favoriteNumber, _name));
        nameToFavoriteNumber[_name] = _favoriteNumber;
    }
}