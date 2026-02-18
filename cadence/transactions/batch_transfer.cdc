// Transfers multiple TopShot NFTs to a recipient

import NonFungibleToken from 0x1d7e57aa55817448
import TopShot from 0x0b2a3299cc857e29

transaction(recipient: Address, momentIDs: [UInt64]) {

    let transferTokens: @{NonFungibleToken.Collection}

    prepare(acct: auth(BorrowValue) &Account) {
        let collectionRef = acct.storage.borrow<auth(NonFungibleToken.Withdraw) &TopShot.Collection>(from: /storage/MomentCollection)
            ?? panic("Could not borrow a reference to the stored Moment collection")

        self.transferTokens <- collectionRef.batchWithdraw(ids: momentIDs)
    }

    execute {
        let recipient = getAccount(recipient)

        let receiverRef = recipient.capabilities.borrow<&TopShot.Collection>(/public/MomentCollection)
            ?? panic("Cannot borrow a reference to the recipient's collection")

        receiverRef.batchDeposit(tokens: <-self.transferTokens)
    }
}
