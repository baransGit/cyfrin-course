 //SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

contract SimpleStorage {

    uint256  myFavoriteNumber;
    struct Person {
         uint favoriteNumber;
        string name;
       
    }
    // Person public pat = Person({favoriteNumber:7,name:'Pat'}) ;  

        Person[] public  listOfPeople ;

        mapping(string => uint256) public nameToNumber;
    

     function store(uint256 _favoriteNumber) public virtual{
        myFavoriteNumber= _favoriteNumber;
   
    }

    function retrieve()public view returns (uint256){
        return myFavoriteNumber;
    } 

    function addPerson(string memory _name ,uint256 _favoriteNumber)public  {
       
        listOfPeople.push( Person(_favoriteNumber,_name));
        nameToNumber[_name]= _favoriteNumber;
        }

    
    
   

    }
