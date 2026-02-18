// Returns the total number of TopShot NFTs in the TSHOT sharded collection vault

import TopShotShardedCollectionV2 from 0xb1788d64d512026d

access(all) fun main(account: Address): Int {
    let acct = getAccount(account)

    let shardedCollectionRef = acct
        .capabilities
        .get<&TopShotShardedCollectionV2.ShardedCollection>(/public/MomentCollection)
        .borrow()
        ?? panic("Could not borrow the ShardedCollection reference")

    let totalMoments = shardedCollectionRef.getLength()

    return totalMoments
}
