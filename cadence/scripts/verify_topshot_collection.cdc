// Checks if an account has a TopShot collection set up

import TopShot from 0x0b2a3299cc857e29

access(all) fun main(address: Address): Bool {
    let account = getAccount(address)

    let collectionCap = account
        .capabilities
        .get<&TopShot.Collection>(/public/MomentCollection)
        .check()

    if !collectionCap {
        return false
    }

    let collectionRef = account
        .capabilities
        .get<&TopShot.Collection>(/public/MomentCollection)
        .borrow()

    if collectionRef == nil {
        return false
    }

    return true
}
