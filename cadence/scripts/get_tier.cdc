// Returns the tier classification of a specific TopShot NFT

import TopShotTiers from 0xb1788d64d512026d
import TopShot from 0x0b2a3299cc857e29

access(all) fun main(account: Address, momentID: UInt64): String {
    let collectionRef = getAccount(account)
        .capabilities.get<&{TopShot.MomentCollectionPublic}>(/public/MomentCollection)
        .borrow()
        ?? panic("Could not borrow capability from public collection")

    let momentRef = collectionRef.borrowMoment(id: momentID)
        ?? panic("Could not borrow the TopShot NFT")

    let tier = TopShotTiers.getTier(nft: momentRef)

    return tier != nil ? TopShotTiers.tierToString(tier: tier!) : ""
}
