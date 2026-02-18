// Returns detailed Pinnacle NFT data for specific IDs with full edition metadata

import Pinnacle from 0xedf9df96c92f4595

access(all) struct NFTDetails {
    access(all) let id: UInt64
    access(all) let editionID: Int
    access(all) let serialNumber: UInt64?
    access(all) let renderID: String
    access(all) let setID: Int
    access(all) let shapeID: Int
    access(all) let seriesID: Int
    access(all) let editionTypeID: Int
    access(all) let variant: String?
    access(all) let isChaser: Bool
    access(all) let maxMintSize: UInt64?
    access(all) let numberMinted: UInt64
    access(all) let setName: String
    access(all) let shapeName: String
    access(all) let seriesName: String
    access(all) let editionTypeName: String

    init(
        id: UInt64,
        editionID: Int,
        serialNumber: UInt64?,
        renderID: String,
        setID: Int,
        shapeID: Int,
        seriesID: Int,
        editionTypeID: Int,
        variant: String?,
        isChaser: Bool,
        maxMintSize: UInt64?,
        numberMinted: UInt64,
        setName: String,
        shapeName: String,
        seriesName: String,
        editionTypeName: String
    ) {
        self.id = id
        self.editionID = editionID
        self.serialNumber = serialNumber
        self.renderID = renderID
        self.setID = setID
        self.shapeID = shapeID
        self.seriesID = seriesID
        self.editionTypeID = editionTypeID
        self.variant = variant
        self.isChaser = isChaser
        self.maxMintSize = maxMintSize
        self.numberMinted = numberMinted
        self.setName = setName
        self.shapeName = shapeName
        self.seriesName = seriesName
        self.editionTypeName = editionTypeName
    }
}

access(all) fun main(address: Address, targetIDs: [UInt64]): [NFTDetails] {
    let account = getAccount(address)

    let collectionRef = account
        .capabilities
        .borrow<&Pinnacle.Collection>(/public/PinnacleCollection)
        ?? panic("Could not borrow a reference to the Pinnacle collection")

    var results: [NFTDetails] = []

    for id in targetIDs {
        if let nftRef = collectionRef.borrowPinNFT(id: id) {
            let editionID = nftRef.editionID

            var renderID = ""
            var setID = 0
            var shapeID = 0
            var seriesID = 0
            var editionTypeID = 0
            var variant: String? = nil
            var isChaser = false
            var maxMintSize: UInt64? = nil
            var numberMinted: UInt64 = 0
            var setName = ""
            var shapeName = ""
            var seriesName = ""
            var editionTypeName = ""

            if let edition = Pinnacle.getEdition(id: editionID) {
                renderID = edition.renderID
                setID = edition.setID
                shapeID = edition.shapeID
                seriesID = edition.seriesID
                editionTypeID = edition.editionTypeID
                variant = edition.variant
                isChaser = edition.isChaser
                maxMintSize = edition.maxMintSize
                numberMinted = edition.numberMinted

                if let set = Pinnacle.getSet(id: edition.setID) {
                    setName = set.name
                }
                if let shape = Pinnacle.getShape(id: edition.shapeID) {
                    shapeName = shape.name
                }
                if let series = Pinnacle.getSeries(id: edition.seriesID) {
                    seriesName = series.name
                }
                if let edType = Pinnacle.getEditionType(id: edition.editionTypeID) {
                    editionTypeName = edType.name
                }
            }

            let details = NFTDetails(
                id: nftRef.id,
                editionID: editionID,
                serialNumber: nftRef.serialNumber,
                renderID: renderID,
                setID: setID,
                shapeID: shapeID,
                seriesID: seriesID,
                editionTypeID: editionTypeID,
                variant: variant,
                isChaser: isChaser,
                maxMintSize: maxMintSize,
                numberMinted: numberMinted,
                setName: setName,
                shapeName: shapeName,
                seriesName: seriesName,
                editionTypeName: editionTypeName
            )
            results.append(details)
        }
    }

    return results
}
