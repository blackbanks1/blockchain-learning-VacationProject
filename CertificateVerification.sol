// SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

contract Certificationverification {
    address public admin; // a state variable it will permanetly remain on chain

    struct Certificate {
        string studentId;
        bytes32 certhash;
        uint256 timestamp;
        bool exists; // to check if the certificate id hasn't been used yet. 
     }
   mapping (string => Certificate) private certificates;

   event CertificateRegistered(
    string certId,
    string studentId,
    bytes32 certhash,
    uint256 timestamp
   );

   constructor(){
    admin = msg.sender;

   }
   function registerCertificate (string memory _certId, string memory _studentId, bytes32 _certhash
   ) public {require(!certificates[_certId].exists,"Certificate ID already Registered");
   certificates[_certId] = Certificate({
    studentId: _studentId,
    certhash: _certhash,
    timestamp: block.timestamp,
    exists:true 
   });
   emit CertificateRegistered(_certId, _studentId, _certhash, block.timestamp);
   }
   
   function VerifyCertificate(string memory _certId,bytes32 _certhash) public view returns (bool){
    if(!certificates[_certId].exists){ return false;}
    return certificates[_certId].certhash == _certhash;
   }

   }
