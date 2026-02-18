// Checks if an account has a TSHOT vault set up

import TSHOT from 0x05b67ba314000b2d
import FungibleToken from 0xf233dcee88fe0abe

access(all) fun main(userAddress: Address): Bool {
    let userAccount = getAccount(userAddress)

    let receiverCap = userAccount
        .capabilities
        .borrow<&{FungibleToken.Receiver}>(/public/TSHOTTokenReceiver)

    let balanceCap = userAccount
        .capabilities
        .borrow<&{FungibleToken.Balance}>(/public/TSHOTTokenBalance)

    return receiverCap != nil && balanceCap != nil
}
