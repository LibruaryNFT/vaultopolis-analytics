// Returns all Pinnacle NFT IDs owned by an account

import Pinnacle from 0xedf9df96c92f4595

access(all) fun main(account: Address): [UInt64] {
    let account = getAccount(account)

    let collectionRef = account
        .capabilities
        .borrow<&Pinnacle.Collection>(/public/PinnacleCollection)
        ?? panic("Could not borrow a reference to the Pinnacle collection")

    return collectionRef.getIDs()
}
