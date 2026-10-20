/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

public class LineModel {
    private static let DEFAULT_HEIGHT: Float64 = 10.0

    private static let DEFAULT_WIDTH = 360.0

    private static let DEFAULT_LINE_WIDTH = 40.0

    private static let DEFAULT_LINE_HEIGHT = 3.0

    private static let DEFAULT_MARGIN = 10.0

    private var height: Float64 = DEFAULT_HEIGHT

    private var width: Float64 = DEFAULT_WIDTH

    private var backgroundColor: Color = Color.WHITE

    private var tabWidth: Float64 = DEFAULT_LINE_WIDTH

    private var tabHeight: Float64 = DEFAULT_LINE_HEIGHT

    private var tabsController: ?TabsController = Option<TabsController>.None

    private var color: Color = Color(0x78bbda)

    private var bgColor: Color = Color(0xc0c0c0)

    private var margin: Float64 = DEFAULT_MARGIN

    private var centered: Bool = true

    private var animation: Bool = true

    private var onPageTouch: (event: TouchEvent, currentIndicator: Int32) -> Unit = {
        event: TouchEvent, currentIndicator: Int32 =>
    }

    // 事件回调
    private var changeListener: (index: Int32) -> Unit = {index: Int32 => }

    public init(tabsController: ?TabsController) {
        this.tabsController = tabsController
        try {
            let displayClass: Display = getDefaultDisplaySync()
            this.width = px2vp(LengthType.px(Float64(displayClass.width))).getOrThrow().value
        } catch (exception: Exception) {
            Hilog.error(0, "circleIndicator4cj",
                "Failed to obtain the default display object. Code: ${exception.toString()}")
        }
    }
    //--------------------
    public func setHeight(height: Float64): LineModel {
        this.height = height
        return this
    }

    public func getHeight(): Float64 {
        return this.height
    }

    private func getMaxWidth(): Float64 {
        let displayClass: Display = getDefaultDisplaySync()
        let maxWidth: Float64 = px2vp(LengthType.px(Float64(displayClass.width))).getOrThrow().value
        return maxWidth
    }

    public func setWidth(width: Float64): LineModel {
        if(width <= DEFAULT_WIDTH || width > this.getMaxWidth()) {
            this.width = this.getMaxWidth()
        } else {
            this.width = width
        }

        return this
    }

    public func getWidth(): Float64 {
        return this.width
    }

    public func setBackgroundColor(backgroundColor: Color): LineModel {
        this.backgroundColor = backgroundColor
        return this
    }

    public func getBackgroundColor(): Color {
        return this.backgroundColor
    }

    public func getTabsController(): ?TabsController {
        return this.tabsController
    }

    public func setOnPageTouchListener(onPageTouch: (event: TouchEvent, currentIndex: Int32) -> Unit): Unit {
        this.onPageTouch = onPageTouch
    }

    public func notifyTouch(event: TouchEvent, currentIndex: Int32): Unit {
        this.onPageTouch(event, currentIndex)
    }

    public func setChangeListener(callback: (index: Int32) -> Unit): LineModel {
        this.changeListener = callback
        return this
    }

    public func getChangeListener(): (index: Int32) -> Unit {
        return this.changeListener
    }

    //--------------------------------------------------------

    public func setSelectedColor(color: Color): LineModel {
        this.color = color
        return this
    }

    public func getSelectedColor(): Color {
        return this.color
    }

    public func setUnselectedColor(color: Color): LineModel {
        this.bgColor = color
        return this
    }

    public func getUnselectedColor(): Color {
        return this.bgColor
    }

    public func setMargin(margin: Float64): LineModel {
        if(margin <= 0.0) {
            this.margin = DEFAULT_MARGIN
        } else {
            this.margin = margin
        }

        return this
    }

    public func getMargin(): Float64 {
        return this.margin
    }

    public func setCentered(centered: Bool): LineModel {
        this.centered = centered
        return this
    }

    public func isCentered(): Bool {
        return this.centered
    }

    public func setLineWidth(lineWidth: Float64): LineModel {
        if(lineWidth <= 0.0 || lineWidth > DEFAULT_LINE_WIDTH) {
            this.tabWidth = DEFAULT_LINE_WIDTH
        } else {
            this.tabWidth = lineWidth
        }

        return this
    }

    public func getLineWidth(): Float64 {
        return this.tabWidth
    }

    public func setStrokeWidth(lineHeight: Float64): LineModel {
        this.tabHeight = lineHeight
        return this
    }

    public func getStrokeWidth(): Float64 {
        return this.tabHeight
    }

    public func setAnimation(animation: Bool): LineModel {
        this.animation = animation
        return this;
    }

    public func isAnimation(): Bool {
        return this.animation
    }
}
