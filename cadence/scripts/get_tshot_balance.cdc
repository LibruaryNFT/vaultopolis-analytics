// Returns an account's TSHOT token balance

import TSHOT from 0x05b67ba314000b2d
import FungibleToken from 0xf233dcee88fe0abe

access(all) fun main(address: Address): UFix64 {
    let account = getAccount(address)

    let receiverCap = account.capabilities.borrow<&{FungibleToken.Receiver}>(TSHOT.tokenReceiverPath)
    if receiverCap == nil {
        return 0.0
    }

    let balanceCap = account.capabilities.borrow<&{FungibleToken.Balance}>(TSHOT.tokenBalancePath)
    if balanceCap == nil {
        return 0.0
    }

    return balanceCap?.balance ?? 0.0
}
