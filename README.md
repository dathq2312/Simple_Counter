# 🔢 Simple Counter - IOTA Smart Contract

A beginner-friendly decentralized counter application built on the IOTA blockchain. This project demonstrates fundamental smart contract concepts including state management, shared objects, and transaction contexts.

---

## 📋 Table of Contents

- [Live Demo](#-live-demo)
- [Features](#-features)
- [Architecture](#️-architecture)
- [Project Structure](#-project-structure)
- [Technologies Used](#️-technologies-used)
- [Getting Started](#-getting-started)
- [Smart Contract API](#-smart-contract-api)
- [Deployment](#-deployment)
- [Contributing](#-contributing)
- [Contract Address](#-contract-address)

---

## 🌐 Live Demo

**Testnet Explorer:** [View on IOTA Explorer](https://explorer.iota.cafe/object/[TO_BE_FILLED]?network=testnet)

**Package ID:** `[TO BE FILLED AFTER DEPLOYMENT]`

**Counter Object:** `[TO BE FILLED AFTER DEPLOYMENT]`

---

## ✨ Features

- ✅ **Create Counter** - Initialize a new counter starting at 0
- ✅ **Increment** - Increase counter value by 1 (public access)
- ✅ **Decrement** - Decrease counter value by 1 with underflow protection
- ✅ **Reset** - Reset counter to 0 (owner-only)
- ✅ **Set Value** - Set counter to specific value (owner-only)
- ✅ **View Value** - Read current counter value without transaction
- ✅ **Ownership Control** - Owner-specific functions with access control
- ✅ **Shared Object** - Anyone can interact with the counter
- ✅ **Gas Optimized** - Minimal transaction costs

---

## 🏗️ Architecture

### System Design
```
┌─────────────────────────────────────────────────────┐
│                   User Interface                     │
│              (Web3 Wallet / CLI)                     │
└──────────────────┬──────────────────────────────────┘
                   │
                   │ Transaction Calls
                   │
┌──────────────────▼──────────────────────────────────┐
│              IOTA Blockchain                         │
│  ┌───────────────────────────────────────────────┐  │
│  │        Simple Counter Contract                │  │
│  │                                               │  │
│  │  ┌─────────────────────────────────────────┐ │  │
│  │  │  Counter Object (Shared)                │ │  │
│  │  │  - id: UID                              │ │  │
│  │  │  - value: u64                           │ │  │
│  │  │  - owner: address                       │ │  │
│  │  └─────────────────────────────────────────┘ │  │
│  │                                               │  │
│  │  Functions:                                   │  │
│  │  • create()         [Public]                  │  │
│  │  • increment()      [Public]                  │  │
│  │  • decrement()      [Public]                  │  │
│  │  • reset()          [Owner Only]              │  │
│  │  • set_value()      [Owner Only]              │  │
│  │  • get_value()      [View]                    │  │
│  └───────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────┘
```

### Data Flow

1. **Initialization:** User calls `create()` → Counter object created → Shared on blockchain
2. **Public Operations:** Any user calls `increment()`/`decrement()` → Value updates
3. **Owner Operations:** Owner calls `reset()`/`set_value()` → Ownership verified → Value updates
4. **Reading State:** Anyone calls `get_value()` → Returns current value (no gas cost)

---

## 📁 Project Structure
```
simple_counter/
├── Move.toml                    # Package configuration
├── README.md                    # This file
└── sources/
    └── counter.move             # Main smart contract

Contract Module Structure:
└── simple_counter::counter
    ├── Structs
    │   └── Counter              # State object
    └── Functions
        ├── create()             # Constructor
        ├── increment()          # Public mutator
        ├── decrement()          # Public mutator
        ├── reset()              # Owner mutator
        ├── set_value()          # Owner mutator
        └── get_value()          # Public view
```

---

## 🛠️ Technologies Used

| Technology | Purpose | Version |
|------------|---------|---------|
| **Move Language** | Smart contract development | 2024.beta |
| **IOTA Blockchain** | Decentralized ledger | Testnet |
| **IOTA Framework** | Core blockchain libraries | Latest |
| **IOTA CLI** | Deployment & interaction | 1.12.0+ |

### Key Dependencies

- `iota::object` - Object model and UID management
- `iota::transfer` - Object ownership transfers
- `iota::tx_context` - Transaction context utilities

---

## 🚀 Getting Started

### Prerequisites

- **IOTA CLI** installed ([Installation Guide](https://docs.iota.org/developer/getting-started/install-iota))
- **Testnet account** with gas tokens
- **Git** (optional, for cloning)

### Installation
```bash
# Navigate to contract directory
cd /path/to/simple_counter

# Build the contract
iota move build

# Run tests (if available)
iota move test
```

### Deployment
```bash
# Publish to testnet
iota client publish --gas-budget 100000000

# Save the Package ID from output
# Look for: "PackageID: 0x..."
```

### Quick Start Usage
```bash
# 1. Create a counter
iota client call \
  --package <PACKAGE_ID> \
  --module counter \
  --function create \
  --gas-budget 10000000

# 2. Increment the counter
iota client call \
  --package <PACKAGE_ID> \
  --module counter \
  --function increment \
  --args <COUNTER_OBJECT_ID> \
  --gas-budget 10000000

# 3. View objects to see updated value
iota client object <COUNTER_OBJECT_ID>
```

---

## 📜 Smart Contract API

### Data Structures

#### `Counter`
```move
public struct Counter has key {
    id: UID,           // Unique object identifier
    value: u64,        // Current counter value
    owner: address,    // Creator/owner address
}
```

### Functions

#### `create(ctx: &mut TxContext)`
**Description:** Creates a new counter initialized to 0  
**Access:** Public  
**Parameters:**
- `ctx` - Transaction context (auto-provided)

**Returns:** None (creates shared object)

**Example:**
```bash
iota client call --package <PKG> --module counter --function create --gas-budget 10000000
```

---

#### `increment(counter: &mut Counter)`
**Description:** Increases counter value by 1  
**Access:** Public (anyone can call)  
**Parameters:**
- `counter` - Mutable reference to Counter object

**Example:**
```bash
iota client call --package <PKG> --module counter --function increment \
  --args <COUNTER_ID> --gas-budget 10000000
```

---

#### `decrement(counter: &mut Counter)`
**Description:** Decreases counter value by 1 (minimum 0)  
**Access:** Public  
**Parameters:**
- `counter` - Mutable reference to Counter object

**Safety:** Prevents underflow (won't go below 0)

**Example:**
```bash
iota client call --package <PKG> --module counter --function decrement \
  --args <COUNTER_ID> --gas-budget 10000000
```

---

#### `reset(counter: &mut Counter, ctx: &mut TxContext)`
**Description:** Resets counter to 0  
**Access:** Owner only  
**Parameters:**
- `counter` - Mutable reference to Counter object
- `ctx` - Transaction context

**Errors:**
- `0` - Caller is not the owner

**Example:**
```bash
iota client call --package <PKG> --module counter --function reset \
  --args <COUNTER_ID> --gas-budget 10000000
```

---

#### `set_value(counter: &mut Counter, new_value: u64, ctx: &mut TxContext)`
**Description:** Sets counter to specific value  
**Access:** Owner only  
**Parameters:**
- `counter` - Mutable reference to Counter object
- `new_value` - New value to set
- `ctx` - Transaction context

**Example:**
```bash
iota client call --package <PKG> --module counter --function set_value \
  --args <COUNTER_ID> 42 --gas-budget 10000000
```

---

#### `get_value(counter: &Counter): u64`
**Description:** Returns current counter value  
**Access:** Public (read-only)  
**Parameters:**
- `counter` - Reference to Counter object

**Returns:** `u64` - Current value

**Note:** This is a view function (no gas cost for reading)

---

## 🌐 Deployment

### Testnet Deployment
```bash
# 1. Ensure you're on testnet
iota client active-env
# Should show: testnet

# 2. Check gas balance
iota client gas

# 3. Build contract
iota move build

# 4. Publish
iota client publish --gas-budget 100000000

# 5. Save output
# Package ID: 0x...
# Counter creation will happen on first create() call
```

### Post-Deployment Checklist

- [ ] Save Package ID to config
- [ ] Update README with Package ID
- [ ] Create initial counter object
- [ ] Test all functions
- [ ] Verify on block explorer
- [ ] Document Counter Object ID

### Gas Costs (Approximate)

| Operation | Gas Cost (NANOS) |
|-----------|------------------|
| Deploy Contract | ~50,000,000 |
| Create Counter | ~5,000,000 |
| Increment | ~1,000,000 |
| Decrement | ~1,000,000 |
| Reset | ~1,500,000 |
| Set Value | ~1,500,000 |

---

## 🤝 Contributing

Contributions are welcome! Here's how you can help:

### Reporting Bugs

1. Check existing issues
2. Create detailed bug report with:
   - Steps to reproduce
   - Expected vs actual behavior
   - Transaction hash (if applicable)
   - Environment details

### Suggesting Enhancements

- Open an issue with `[FEATURE]` prefix
- Describe the use case
- Explain expected behavior

### Pull Requests

1. Fork the repository
2. Create feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Open Pull Request

### Development Guidelines

- Follow Move style guide
- Add tests for new features
- Update documentation
- Keep functions gas-efficient

---

## 📄 Contract Address
https://explorer.iota.org/object/0x9bdd2d1df4eb6f6670be1ceb3e280e84ec79900d097b39eecf498ee5aa97aeed?network=testnet
![alt text](image.png)
### Testnet
```
Package ID:     [TO BE FILLED AFTER DEPLOYMENT]
Module Name:    counter
Counter Object: [TO BE FILLED AFTER CREATE]
Network:        IOTA Testnet
Explorer:       https://explorer.iota.cafe
```

### Mainnet
```
Status:         Not yet deployed
Package ID:     TBD
Network:        IOTA Mainnet
```

---

## 📊 Version History

| Version | Date | Changes |
|---------|------|---------|
| 1.0.0 | 2024-XX-XX | Initial release with basic counter functionality |

---

## 📝 License

This project is licensed under the MIT License.

---

## 🔗 Links

- **IOTA Documentation:** https://docs.iota.org
- **Move Language Book:** https://move-language.github.io/move/
- **IOTA Explorer:** https://explorer.iota.cafe
- **IOTA Discord:** https://discord.iota.org

---

## 👨‍💻 Author

**FPT University - Semester 6 Project**

Built with ❤️ using IOTA and Move

---

## 🙏 Acknowledgments

- IOTA Foundation for the blockchain platform
- Move Language team for the smart contract language
- Community contributors and testers

---

**Last Updated:** December 2024