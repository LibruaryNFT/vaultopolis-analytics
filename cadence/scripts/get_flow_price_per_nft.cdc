// Returns the current FLOW price per NFT from TopShotFloors contract

import TopShotFloors from 0xb1788d64d512026d

access(all) fun main(): UFix64 {
    return TopShotFloors.getFlowPerNFT()
}
