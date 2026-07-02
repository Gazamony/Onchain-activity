# Onchain Activity

A minimal, professional starter repository demonstrating on-chain development fundamentals with Solidity and common Web3 tooling. This repository is intended to show clear, discoverable Web3 activity (Solidity contracts and typical tooling configuration) while remaining lightweight and easy to extend.

Key goals
- Provide a clear, auditable signal of Web3 work for profile scanners and reviewers.
- Serve as a simple starter for deploying, testing, and interacting with a Solidity contract.
- Be easy to read and extend into larger projects.

Contents
- contracts/Hello.sol — a minimal Solidity contract that stores and updates a greeting.
- package.json — lists core dependencies (ethers and hardhat) for local development.
- hardhat.config.js — a minimal Hardhat configuration.
- README.md — this file.
- .gitignore — common ignores for node-based projects.

Quick start

Prerequisites
- Node.js (16+ recommended) and npm/yarn
- Git (optional, for cloning)

Install
1. Clone the repo (or use the GitHub UI):
   git clone https://github.com/Gazamony/Onchain-activity.git
   cd Onchain-activity

2. Install dependencies:
   npm install

Compile
- Compile the Solidity contract with Hardhat:
  npx hardhat compile

Run a quick local console
- Start an interactive Hardhat console and interact with the contract (example using the Hardhat local network):
  npx hardhat node
  // In another terminal:
  npx hardhat console --network localhost

Example Hardhat console session (read/update the greeting)
- Deploy from the console (example snippet — paste into the Hardhat console after running the local node):
  const Hello = await ethers.getContractFactory("Hello");
  const hello = await Hello.deploy();
  await hello.deployed();
  console.log("Deployed to:", hello.address);
  // Read current greeting
  (await hello.greeting()).toString();
  // Update greeting
  await hello.setGreeting("Hello, Onchain World!");
  (await hello.greeting()).toString();

Notes and recommendations
- This repository is intentionally minimal to make Web3 keywords, contract files, and tooling obvious to automated scanners and reviewers.
- To make the project more useful in practice, consider adding:
  - A test suite (e.g., using Mocha/Chai + Waffle / Hardhat)
  - Deployment scripts for testnets (scripts/deploy.js)
  - GitHub Actions CI for compilation and tests
  - Example front-end integration or minimal ethers.js script that demonstrates reading and writing to the contract

Repository topics (recommended)
- web3, solidity, smart-contracts

Contributing
- Contributions are welcome. Please open an issue or submit a pull request for improvements, e.g., tests, deployment scripts, or example integrations.

License
- This repository is provided under the MIT License (add a LICENSE file if you choose to apply this).

Contact
- For questions or help extending this project, open an issue on GitHub or reference my GitHub profile.
