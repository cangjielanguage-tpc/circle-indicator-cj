/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.utils

import std.math.*
import ohos.base.*
import ohos.ability.*


extend Float64 {
    operator func %(x: Float64): Float64 {
        return this - trunc(this / x) * x
    }
}



public func evaluateTextHeight(fontSize: Float64): Float64 {
    if (fontSize.isNaN() || fontSize < 0.0) {
        return 0.0
    }
    if (fontSize == 0.0) {
        return 1.0 / 3.0
    }
    let modBy13 = (fontSize - 1.0) % 13.0
    let divBy13 = floor((fontSize - 1.0) / 13.0)
    var threeTimesOfResult = 4.0 * fontSize
    threeTimesOfResult += divBy13 * 3.0
    if (modBy13 >= 10.0) {
        threeTimesOfResult += 3.0
    } else {
        if (modBy13 >= 6.0) {
            threeTimesOfResult += 2.0
        } else {
            if (modBy13 >= 2.0) {
                threeTimesOfResult += 1.0
            }
        }
    }
    return threeTimesOfResult / 3.0
}