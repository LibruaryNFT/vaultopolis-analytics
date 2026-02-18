// Fetches current FLOW/USD price from Flow's decentralized price oracle

import PublicPriceOracle from 0xec67451f8a58216a

access(all) fun main(): UFix64? {
    let flowOracleAddress: Address = 0xe385412159992e11

    let price = PublicPriceOracle.getLatestPrice(oracleAddr: flowOracleAddress)
    return price
}
