// Redeems a TSHOT swap Receipt to receive random NFTs from the vault

import TSHOT from 0x05b67ba314000b2d
import TSHOTExchange from 0x05b67ba314000b2d

transaction(recipient: Address) {

    prepare(signer: auth(Storage, BorrowValue, LoadValue) &Account) {

        let receipt <- signer.storage.load<@TSHOTExchange.Receipt>(
            from: TSHOTExchange.ReceiptStoragePath
        ) ?? panic(
            "No Receipt found at ".concat(TSHOTExchange.ReceiptStoragePath.toString())
        )

        TSHOTExchange.swapTSHOTForNFTs(
            payer:      signer.address,
            recipient:  recipient,
            receipt:    <-receipt
        )
    }

    execute {
        log("Receipt redeemed; NFTs deposited to recipient.")
    }
}
