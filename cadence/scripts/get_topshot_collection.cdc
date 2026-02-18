// Returns all TopShot NFTs with metadata, tier, and lock status for an account

import TopShot from 0x0b2a3299cc857e29
import TopShotTiers from 0xb1788d64d512026d
import TopShotLocking from 0x0b2a3299cc857e29

access(all) struct NFTDetails {
    access(all) let id: UInt64
    access(all) let setID: UInt32
    access(all) let playID: UInt32
    access(all) let serialNumber: UInt32
    access(all) let tier: String
    access(all) let isLocked: Bool

    init(
        id: UInt64,
        setID: UInt32,
        playID: UInt32,
        serialNumber: UInt32,
        tier: String,
        isLocked: Bool,
    ) {
        self.id = id
        self.setID = setID
        self.playID = playID
        self.serialNumber = serialNumber
        self.tier = tier
        self.isLocked = isLocked
    }
}

access(all) fun main(address: Address): [NFTDetails] {
    let account = getAccount(address)

    let collectionRef = account
        .capabilities
        .borrow<&TopShot.Collection>(/public/MomentCollection)
        ?? panic("Could not borrow a reference to the collection")

    let nftIDs = collectionRef.getIDs()
    var nftDetailsList: [NFTDetails] = []

    for id in nftIDs {
        let nftRef = collectionRef.borrowMoment(id: id)
            ?? panic("Could not borrow the TopShot NFT")

        let data = nftRef.data
        let tier = TopShotTiers.getTier(nft: nftRef)
        let tierString = tier != nil ? TopShotTiers.tierToString(tier: tier!) : ""
        let isLocked = TopShotLocking.isLocked(nftRef: nftRef)

        let nftDetails = NFTDetails(
            id: nftRef.id,
            setID: data.setID,
            playID: data.playID,
            serialNumber: data.serialNumber,
            tier: tierString,
            isLocked: isLocked,
        )

        nftDetailsList.append(nftDetails)
    }

    return nftDetailsList
}
