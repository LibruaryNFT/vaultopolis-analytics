# Vaultopolis Analytics

The free market intelligence layer for Flow collectibles. Live analytics, deal scoring, and portfolio tracking across 21,000+ NBA Top Shot, NFL All Day, and Disney Pinnacle editions.

**Live at [vaultopolis.com](https://vaultopolis.com)**

## What is Vaultopolis Analytics?

Vaultopolis Analytics provides comprehensive, free market intelligence for the three largest collectible ecosystems on Flow:

- **NBA Top Shot** — 13,800+ editions tracked
- **NFL All Day** — 5,800+ editions tracked
- **Disney Pinnacle** — 1,800+ editions tracked

### Features

- **Edition Analytics** — Browse and compare editions with 65+ metrics including floor price, estimated value, sales velocity, liquidity scores, and grail ratings
- **Live Marketplace Feeds** — Real-time listing monitoring with automated deal scoring (fire/great/good/fair/overpriced)
- **Portfolio Tracking** — Connect your Flow wallet to analyze holdings, view estimated values, and track grail scores across all three collections
- **TSHOT Analytics** — Daily swap statistics, user distribution, leaderboards, and vault metrics for the TSHOT liquidity protocol
- **Multi-Account Support** — Full HybridCustody support for parent/child account management

### Analytics Metrics

Each edition is tracked with 65+ data points including:

| Category | Metrics |
|---|---|
| Pricing | Floor price, estimated value (FMV), low ask, average sale price |
| Volume | Sales count (7d/30d/180d), sales velocity, momentum score |
| Supply | Total minted, listed count, locked count, burn count |
| Liquidity | Bid depth, offer frequency, listing freshness |
| Scoring | Grail score, deal score, market health indicators |

## Architecture

Vaultopolis Analytics is built on Flow mainnet and interacts with the following on-chain contracts:

### Core Contracts

| Contract | Address | Purpose |
|---|---|---|
| TSHOT | `0x05b67ba314000b2d` | Liquidity token for NFT swaps |
| TSHOTExchange | `0x05b67ba314000b2d` | NFT-to-TSHOT swap protocol |
| TopShot | `0x0b2a3299cc857e29` | NBA Top Shot NFTs |
| AllDay | `0xe4cf4bdc1751c65d` | NFL All Day NFTs |
| Pinnacle | `0xedf9df96c92f4595` | Disney Pinnacle NFTs |

### Supporting Contracts

| Contract | Address | Purpose |
|---|---|---|
| TopShotTiers | `0xb1788d64d512026d` | Edition tier classification |
| TopShotFloors | `0xb1788d64d512026d` | Floor price data |
| TopShotLocking | `0x0b2a3299cc857e29` | NFT lock status |
| TopShotShardedCollectionV2 | `0xb1788d64d512026d` | Sharded vault storage |
| HybridCustody | `0xd8a7e05a7ac670c0` | Parent/child account management |
| SwapFactory (IncrementFi) | `0xb063c16cac85dbd1` | TSHOT/FLOW DEX pricing |
| PublicPriceOracle | `0xec67451f8a58216a` | FLOW/USD price feed |
| FlowEVMBridge | `0x1e4aa0b87d10b141` | Cadence-to-EVM bridging |

## Cadence Scripts & Transactions

This repository contains all the Cadence scripts and transactions used by Vaultopolis to interact with the Flow blockchain. These are provided as a public good for the Flow developer community.

### Scripts (Read-Only Queries)

| Script | Description |
|---|---|
| `get_topshot_collection.cdc` | Get all TopShot NFTs with tier and lock status |
| `get_topshot_batched.cdc` | Get TopShot NFTs by ID with tier, series, subedition |
| `get_topshot_collection_batched.cdc` | Lightweight batched TopShot NFT query |
| `get_topshot_collection_ids.cdc` | Get all TopShot NFT IDs for an account |
| `get_topshot_collection_length.cdc` | Get TopShot collection size |
| `get_allday_collection_batched.cdc` | Get AllDay NFTs by ID with edition data |
| `get_allday_collection_ids.cdc` | Get all AllDay NFT IDs for an account |
| `get_allday_collection_count.cdc` | Get AllDay collection size |
| `get_allday_collection_ids_batched.cdc` | Paginated AllDay ID retrieval |
| `get_pinnacle_collection_batched.cdc` | Get Pinnacle NFTs with full edition metadata |
| `get_pinnacle_collection_ids.cdc` | Get all Pinnacle NFT IDs for an account |
| `get_tshot_balance.cdc` | Get TSHOT token balance |
| `get_tshot_supply.cdc` | Get total TSHOT supply |
| `get_tshot_price.cdc` | Get TSHOT/FLOW price from IncrementFi |
| `get_flow_balance.cdc` | Get FLOW token balance |
| `get_flow_price.cdc` | Get FLOW/USD price from oracle |
| `get_flow_price_per_nft.cdc` | Get FLOW price per NFT from TopShotFloors |
| `get_tier.cdc` | Get tier of a specific TopShot moment |
| `get_vault_collection.cdc` | Get TSHOT vault NFT count |
| `get_children.cdc` | Get HybridCustody child addresses |
| `has_children.cdc` | Check if account has child accounts |
| `get_coa.cdc` | Get EVM address for a COA |
| `get_receipt_details.cdc` | Get TSHOT swap receipt details |
| `is_locked.cdc` | Check if a TopShot moment is locked |
| `verify_tshot_vault.cdc` | Check if TSHOT vault is set up |
| `verify_receipt.cdc` | Check if swap receipt exists |
| `verify_topshot_collection.cdc` | Check if TopShot collection exists |

### Transactions (State-Changing)

| Transaction | Description |
|---|---|
| `exchange_nft_for_tshot.cdc` | Swap TopShot NFTs for TSHOT tokens (up to 200) |
| `exchange_nft_for_flow.cdc` | Swap TopShot NFTs for FLOW via TopShotFloors |
| `commit_swap.cdc` | Initiate TSHOT-to-NFT swap (commit phase) |
| `reveal_swap.cdc` | Complete TSHOT-to-NFT swap (reveal phase) |
| `batch_transfer.cdc` | Transfer multiple TopShot NFTs |
| `setup_topshot_collection.cdc` | Create a TopShot collection |
| `destroy_receipt.cdc` | Destroy a swap receipt |

## Tech Stack

- **Blockchain**: Flow Mainnet (Cadence + EVM)
- **Wallet Integration**: FCL (Flow Client Library) with WalletConnect
- **Frontend**: React 18, Tailwind CSS, Recharts
- **Real-time Data**: Flow Event Subscription for live marketplace monitoring
- **Data Pipeline**: Custom analytics API serving 65+ metrics per edition

## Links

- **Website**: [vaultopolis.com](https://vaultopolis.com)
- **Twitter/X**: [@vaultopolis](https://x.com/vaultopolis)
- **Discord**: [Join our server](https://discord.gg/nJdwqYfenh)
- **Builder**: [@Libruary_NFT](https://x.com/Libruary_NFT)

## License

MIT
