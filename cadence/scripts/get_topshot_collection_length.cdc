// Returns the count of TopShot NFTs owned by an account

import TopShot from 0x0b2a3299cc857e29

access(all) fun main(account: Address): Int {
    let account = getAccount(account)

    let collectionRef = account
        .capabilities
        .borrow<&TopShot.Collection>(/public/MomentCollection)!

    return collectionRef.getLength()
}
