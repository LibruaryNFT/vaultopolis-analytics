// Returns TSHOT swap receipt details for an account

import TSHOTExchange from 0x05b67ba314000b2d

access(all) fun main(userAddress: Address): {String: AnyStruct} {
    let userAccount = getAccount(userAddress)

    let receiptRef = userAccount
        .capabilities
        .borrow<&TSHOTExchange.Receipt>(/public/TSHOTReceipt)

    if let receipt = receiptRef {
        let betAmount = receipt.betAmount
        let requestBlock = receipt.getRequestBlock() ?? panic("No request block found in Receipt")
        let canFulfill = receipt.canFullfillRequest()
        let requestUUID = receipt.request?.uuid ?? panic("No UUID found for the randomness request.")
        let isFulfilled = receipt.request?.fulfilled ?? panic("Could not determine if the randomness request is fulfilled.")

        return {
            "betAmount": betAmount,
            "requestBlock": requestBlock,
            "canFulfill": canFulfill,
            "requestUUID": requestUUID,
            "isFulfilled": isFulfilled
        }
    } else {
        return {}
    }
}
