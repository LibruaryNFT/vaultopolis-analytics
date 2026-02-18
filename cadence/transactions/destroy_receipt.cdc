// Destroys a TSHOT swap Receipt and unpublishes its capability

import TSHOTExchange from 0x05b67ba314000b2d

transaction {

    prepare(signer: auth(Storage, LoadValue, BorrowValue, SaveValue, Capabilities) &Account) {
        let receiptPath = TSHOTExchange.ReceiptStoragePath
        let publicPath = /public/TSHOTReceipt

        if signer.storage.type(at: receiptPath) == nil {
            panic("No receipt found at path: ".concat(receiptPath.toString()))
        }

        let receipt <- signer.storage.load<@TSHOTExchange.Receipt>(from: receiptPath)
        destroy receipt

        if signer.capabilities.borrow<&TSHOTExchange.Receipt>(publicPath) != nil {
            signer.capabilities.unpublish(publicPath)
        }
    }

    execute {
        log("TSHOT receipt destroyed and public capability unpublished.")
    }
}
