// Returns the EVM address of a CadenceOwnedAccount (COA)

import EVM from 0xe467b9dd11fa00df

access(all)
fun main(address: Address): EVM.EVMAddress {
    let account = getAuthAccount<auth(Storage) &Account>(address)

    let coa = account.storage.borrow<&EVM.CadenceOwnedAccount>(
        from: /storage/evm
    ) ?? panic("Could not borrow reference to the COA")

    return coa.address()
}
