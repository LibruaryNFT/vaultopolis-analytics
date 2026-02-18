// Returns paginated batch of AllDay NFT IDs for large collections

import AllDay from 0xe4cf4bdc1751c65d

access(all) fun main(account: Address, startIndex: UInt64, batchSize: UInt64): [UInt64] {
    let account = getAccount(account)

    let collectionRef = account
        .capabilities
        .borrow<&AllDay.Collection>(/public/AllDayNFTCollection)!

    let allIds = collectionRef.getIDs()
    let totalCount = allIds.length

    let endIndex = startIndex + batchSize
    if (endIndex > totalCount) {
        endIndex = totalCount
    }

    var batch: [UInt64] = []
    var i = startIndex
    while i < endIndex {
        batch.append(allIds[i])
        i = i + 1
    }

    return batch
}
