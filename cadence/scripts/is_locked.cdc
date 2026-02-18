// Returns whether a TopShot moment is locked

import TopShot from 0x0b2a3299cc857e29
import TopShotLocking from 0x0b2a3299cc857e29

access(all) fun main(account: Address, id: UInt64): Bool {
    let collectionRef = getAccount(account).capabilities.borrow<&{TopShot.MomentCollectionPublic}>(/public/MomentCollection)
        ?? panic("Could not get public moment collection reference")

    let nftRef = collectionRef.borrowNFT(id)!

    return TopShotLocking.isLocked(nftRef: nftRef)
}
