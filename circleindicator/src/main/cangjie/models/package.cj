/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

//internal import ohos.base.*
//internal import ohos.component.*
//internal import ohos.state_manage.*

internal import kit.UIKit.*

internal import ohos.measure.Size as MeasureSize
internal import ohos.measure.MeasureOptions
internal import ohos.measure.Measure
internal import kit.LocalizationKit.AppResource

internal import ohos.hilog.Hilog
internal import ohos.display.getDefaultDisplaySync
internal import ohos.display.Display
internal import std.collection.ArrayList

//internal import ohos.base.AppResource
internal import std.math.*
internal import circleindicator.utils.*



extend<T> Option<T> {
    operator func ()(): T {
        this.getOrThrow()
    }
}