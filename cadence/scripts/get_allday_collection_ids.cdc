// Returns all AllDay NFT IDs owned by an account

import AllDay from 0xe4cf4bdc1751c65d

access(all) fun main(account: Address): [UInt64] {
    let account = getAccount(account)

    let collectionRef = account
        .capabilities
        .borrow<&AllDay.Collection>(AllDay.CollectionPublicPath)!

    return collectionRef.getIDs()
}
