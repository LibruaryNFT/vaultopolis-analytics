// Returns the current TSHOT/FLOW exchange rate from IncrementFi DEX

import SwapFactory from 0xb063c16cac85dbd1

access(all) fun main(): UFix64 {
    let info = SwapFactory.getPairInfo(
        token0Key: "A.1654653399040a61.FlowToken",
        token1Key: "A.05b67ba314000b2d.TSHOT"
    )

    if info == nil {
        return 0.0
    }

    let arr = info! as! [AnyStruct]

    let token0Key = arr[0] as! String
    let token1Key = arr[1] as! String
    let token0Balance = arr[2] as! UFix64
    let token1Balance = arr[3] as! UFix64

    if token0Key == "A.05b67ba314000b2d.TSHOT"
       && token1Key == "A.1654653399040a61.FlowToken"
    {
        if token0Balance == 0.0 {
            return 0.0
        }
        return token1Balance / token0Balance

    } else if token0Key == "A.1654653399040a61.FlowToken"
              && token1Key == "A.05b67ba314000b2d.TSHOT"
    {
        if token1Balance == 0.0 {
            return 0.0
        }
        return token0Balance / token1Balance

    } else {
        return 0.0
    }
}
