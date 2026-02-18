// Returns the total count of AllDay NFTs owned by an account

import AllDay from 0xe4cf4bdc1751c65d

access(all) fun main(account: Address): UInt64 {
    let account = getAccount(account)

    let collectionRef = account
        .capabilities
        .borrow<&AllDay.Collection>(/public/AllDayNFTCollection)!

    let ids = collectionRef.getIDs()
    return ids.length
}
