// Checks if an account has a pending TSHOT swap receipt

import TSHOTExchange from 0x05b67ba314000b2d

access(all) fun main(userAddress: Address): Bool {
    let userAccount = getAccount(userAddress)

    let receiptRef = userAccount
        .capabilities
        .borrow<&TSHOTExchange.Receipt>(/public/TSHOTReceipt)

    return receiptRef != nil
}
