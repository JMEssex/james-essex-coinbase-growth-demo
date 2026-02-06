# Coinbase Growth Easter Egg - Mainnet Demo  
**James Essex** applying for **Senior Software Engineer, Frontend (Consumer - Growth & App Infra)**  
Job # **GCFE05US-GAI** - February 2026

### What is this?

A tiny, on-chain **easter egg** I deployed to Ethereum mainnet specifically to say hi during my Coinbase application process.

Why? Because:
- I'm genuinely excited about scaling Coinbase above 1 Billion users.
- I wanted to show real onchain activity (not just talk about Solidity)
- Who doesn't love finding a hidden message in the blockchain? 😄

### The Contract

**Name**: `JamesEssexGrowthDemo`  
**Deployed at**: [0x24dfd803f8aed92fb744dcbaf984c0bfb1dedb5d]  
**Etherscan (verified source + read greet())**: [https://etherscan.io/address/0x24dfd803f8aed92fb744dcbaf984c0bfb1dedb5d#readContract](https://etherscan.io/address/0x24dfd803f8aed92fb744dcbaf984c0bfb1dedb5d#readContract)

Just call the `greet()` function — it'll say hello back with my application pitch.  
(Only I can update it via `updateMessage()`, so no one can graffiti it.)

### Tech Highlights

- Solidity ^0.8.31
- Immutable deployer + owner-only updates (basic but thoughtful access control)
- Event emission on change (because observability matters)
- Deployed via Remix + Base Wallet on Ethereum mainnet.
- Full unit tests in `tests/JamesEssexGrowthDemo.test.sol`

### Why this matters to me

From leading React/TypeScript monorepos at Blue Origin to owning fraud-reducing signup flows at Zipcar, I love building high-impact user experiences.  
Throw in some Solidity from my Revolux.io blockchain days and I'm ready to help grow Coinbase's consumer side: *onchain and off*.

If you're reading this: thanks for checking it out!  
Let's talk about scaling economic freedom together. 🚀

- James Essex  
GitHub: jmessex | LinkedIn: jmessex | Basename: jamesessex.base.eth

Made with ☕ and a dream of a billion active users

## License
[MIT License](./LICENSE) - feel free to fork, remix, or use as inspiration (just keep the copyright notice).