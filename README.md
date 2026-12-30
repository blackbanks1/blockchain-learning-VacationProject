# blockchain-learning-VacationProject
Blockchain-based Academic certificate verification system-a smart contract that registers and verifies certificates.



Student Record:
---------------
student Full name : Byiringiro kefa,
Class:L5SOD B,
github username: blackbanks1,
Blockchain Repository:https://github.com/blackbanks1/blockchain-learning-VacationProject

other Github Repositories:
Machine learning Repository:https://github.com/blackbanks1/ml-learning-VacationProject
Machine learning Notebook URL:https://colab.research.google.com/drive/1OHhomUK1xW2KMoMjFt3nYUQa2IvUBJRx#scrollTo=lrJdjQRdEWSR
React project Repository:https://github.com/blackbanks1/React_vacationPr



## Blockchain-Based Academic Certificate Verification System

A Solidity smart contract built and tested in **Remix IDE (Remix VM)** that registers academic certificates using their SHA-256 hash and a fictional student reference, prevents duplicate registrations, and verifies submitted hashes against on-chain records.

Safety & Ethics Notice: This project uses fictional student data only and runs exclusively on the simulated Remix VM , where no real cryptocurrency, financial transactions, paid services, or real wallets are used.



     Smart Contract Overview (Certificationverification.sol):

 1. Contract Name: Certificationverification
 2. Deployed Network: Remix VM 

 3. Key Functions:

  1. registerCertificate : Stores a new certificate record on-chain, sets exists = true, blocks duplicate IDs using require, and emits a CertificateRegistered event.

  2. VerifyCertificate : Read-only (view) function that returns true if the ID exists and the submitted hash matches the stored hash, or false otherwise.

  3. admin() : Returns the address that deployed the contract.



     How to Run & Test in Remix IDE

1. Open Remix IDE via (https://remix.ethereum.org/) and stay on the default Remix VM environment to avoid gas cost and money use.
2. Open Certificationverification.sol in the "Solidity Compiler" tab and click "Compile".
3. Go to Deploy & Run Transactions, verify Environment is set to Remix VM, then click deploy.
4. Expand the deployed contract to interact with registerCertificate, VerifyCertificate, and admin.


Test case           inputs                  Expected Results         Actual result       screenshots(Deploy-testing)
1.Register     _certId:CERT-WMHS-2026-001     Transcation succeds &   succeded with green     1-Registration.jpeg
a certificate  _studentId:STU-001             emits event              checkmark
               _certhash:0x0b95b1894cf4d      
                2c661d77b22d3bedd5d0a542e  
                c28c2322f0275eb19782b54d8d

2.Verify valid _certId:CERT-WMHS-2026-001   Returns true     0:bool:true(succeded)          2-validcertificate.jpeg
certificate    _studentId:STU-001                    
               _certhash:0x0b95b1894cf4d  
                2c661d77b22d3bedd5d0a542e        
                c28c2322f0275eb19782b54d8d

3.Verify modi- _certId:CERT-WMHS-2026-001  Returns false     0:bool:false(correct)         3-modifedHash.jpeg
fied Hash      _studentId:STU-001               
               _certhash:0x0b95b1894cf4d     
                2c661d77b22d3bedd5d0a542e 
                c28c2322f0275eb19782b54d8d2
                
4.Duplication  _certId:CERT-WMHS-2026-001  Transaction denied with   "certificate ID already  4-Duplication.jpeg
               _studentId:STU-001          "certificate ID already    registered."            
               _certhash:0x0b95b1894cf4d    registered."          
                2c661d77b22d3bedd5d0a542e 
                c28c2322f0275eb19782b54d8d

5.Unknown cer- _certId: CERT-WMHS-2026-008383  Return false         0:bool:false(as expected)  5-UnkownID.jpeg
tificate       _certHash:0x0b95b1894cf4d2c661  
               d77b22d3bedd5d0a542ec28c2322f0
               275eb19782b54d8d              



## Repository Contents

 Certificationverification.sol : Solidity smart contract source code
 screenshots/ : Compilation, deployment, and Remix VM test screenshots
 README.md : Project documentation and Task 4 test results table













