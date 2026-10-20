/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.indicators

//internal import ohos.base.*
//internal import ohos.component.*
//internal import ohos.state_manage.*
internal import ohos.display.getDefaultDisplaySync
internal import ohos.display.Display

internal import kit.UIKit.*

internal import circleindicator.models.*
internal import std.math.*
internal import std.collection.ArrayList
internal import std.sync.{Timer}
internal import std.time.*
internal import ohos.hilog.Hilog
internal import std.convert.Formattable
internal import std.convert.Parsable
internal import circleindicator.utils.*

extend Float64 {
   static func sign(x: Float64): Int32 {
        if (x > 0.0) {
            return 1
        } else if (x < 0.0) {
            return -1
        } else {
            0
        }
    }
}

extend<T> Option<T> {
    operator func ()(): T {
        this.getOrThrow()
    }
}
