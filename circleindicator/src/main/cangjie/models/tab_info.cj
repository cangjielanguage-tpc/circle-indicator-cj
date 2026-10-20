/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

public class  TabInfo {
    public var index: Int64
    public var text: String
    public var tab: ?TabIcon
    public var fontSize: Float64
    public var fontColor: Color
    public var iconSize: Float64
    public var isCenterView: Bool
    public var src: ?AppResource

    public init(
        index!: Int64 = 0,
        text!: String = "",
        tab!: ?TabIcon = Option<TabIcon>.None,
        fontSize!: Float64 = 0.0,
        fontColor!: Color = Color.WHITE,
        iconSize!: Float64 = 0.0,
        isCenterView!: Bool = false,
        src!: ?AppResource = None) {
            this.index = index
            this.text = text
            this.tab = tab
            this.fontSize = fontSize
            this.fontColor = fontColor
            this.iconSize = iconSize
            this.isCenterView = isCenterView
            this.src = src
    }
}