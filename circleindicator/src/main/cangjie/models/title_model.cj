/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

import ohos.state_macro_manage.*
import ohos.state_manage.*

@Observed
public class TitleModel {
    private static let DEFAULT_TOP_PADDING: Float64 = 7.0
    private static let DEFAULT_TEXT_SIZE: Float64 = 15.0
    private static let DEFAULT_FOOTER_INDICATOR_PADDING: Float64 = 7.0
    private static let DEFAULT_FOOTER_INDICATOR_HEIGHT: Float64 = 4.0
    private static let DEFAULT_FOOTER_LINE_HEIGHT: Float64 = 2.0
    private static let DEFAULT_TITLE_PADDING: Float64 = 5.0
    private static let DEFAULT_CLIP_PADDING: Float64 = 4.0
    private static let DEFAULT_FOOTER_INDICATOR_UNDERLINE_PADDING: Float64 = 20.0

    @Publish
    var height: Float64 = 50.0
    @Publish
    var width: Float64 = 480.0

/// 纵向各区域尺寸
    @Publish
    var topPadding: Float64 = DEFAULT_TOP_PADDING
    @Publish
    var textSize: Float64 = DEFAULT_TEXT_SIZE
    @Publish
    var footerIndicatorPadding: Float64 = DEFAULT_FOOTER_INDICATOR_PADDING
    @Publish
    var footerIndicatorHeight: Float64 = DEFAULT_FOOTER_INDICATOR_HEIGHT
    @Publish
    var footerLineHeight: Float64 = DEFAULT_FOOTER_LINE_HEIGHT

    // 横向尺寸
    @Publish
    var titlePadding: Float64 = DEFAULT_TITLE_PADDING
    @Publish
    var clipPadding: Float64 = DEFAULT_CLIP_PADDING
    @Publish
    var footerIndicatorUnderlinePadding: Float64 = DEFAULT_FOOTER_INDICATOR_UNDERLINE_PADDING

     // 文字相关设置
    @Publish
    var textColor: Color = Color(0xbbffffff)
    @Publish
    var selectedColor: Color = Color(0xffffffff)
    @Publish
    var selectedBold: Bool = true
    @Publish
    var fontFamily: String = "sans-serif"

    // 游标相关设置
    @Publish
    var linePosition: LinePosition = LinePosition.BOTTOM
    @Publish
    var footerTitleIndicatorStyle: TitleIndicatorStyle = TitleIndicatorStyle.UNDERLINE
    @Publish
    var footerColor: Color = Color(0xFF33B5E5)

    //--------------------------------------------------
    @Publish
    var tabsController: ?TabsController = Option<TabsController>.None
    @Publish
    var backgroundColor: Color = Color.WHITE
    @Publish
    var onPageTouch: (event: TouchEvent, currentIndicator: Int64) -> Unit = {
        event: TouchEvent, currentIndicator: Int64 =>
    }

    // 事件回调
    @Publish
    var changeListener: ?(index: Int64) -> Unit = Option<(index: Int64) -> Unit>.None

    @Publish
    var centerItemClickListener: ?(position: Int64) -> Unit = Option<(position: Int64) -> Unit>.None

    public func setController(tabsController: ?TabsController): TitleModel {
        this.tabsController = tabsController
        return this
    }

    //--------------------
    public func setHeight(height: Float64): TitleModel {
        this.height = height
        return this
    }

    public func getHeight(): Float64 {
        return this.height
    }

    public func setWidth(width: Float64): TitleModel {
        this.width = width
        return this
    }

    public func getWidth(): Float64 {
        return this.width
    }

    public func setBackgroundColor(backgroundColor: Color): TitleModel {
        this.backgroundColor = backgroundColor
        return this
    }

    public func getBackgroundColor(): Color {
        return this.backgroundColor
    }

    public func getTabsController(): ?TabsController {
        return this.tabsController
    }

    public func setOnPageTouchListener(onPageTouch: (event: TouchEvent, currentIndex: Int64) -> Unit): Unit {
        this.onPageTouch = onPageTouch
    }

    public func notifyTouch(event: TouchEvent, currentIndex: Int64): Unit {
        this.onPageTouch(event, currentIndex)
    }

    public func setChangeListener(callback: (index: Int64) -> Unit): TitleModel {
        this.changeListener = callback
        return this
    }

    public func getChangeListener(): ?(index: Int64) -> Unit {
        return this.changeListener
    }

    //--------------------------------------------------------


    public func setOnCenterItemClickListener(listener: (position: Int64) -> Unit): TitleModel {
        this.centerItemClickListener = listener
        return this
    }
    public func getOnCenterItemClickListener(): ?(position: Int64) -> Unit {
        return this.centerItemClickListener
    }

    public func setFooterColor(footerColor: Color): TitleModel {
        this.footerColor = footerColor
        return this
    }

    public func getFooterColor(): Color {
        return this.footerColor
    }

    public func setFooterLineHeight(footerLineHeight: Float64): TitleModel {
        this.footerLineHeight = footerLineHeight
        return this
    }

    public func getFooterLineHeight(): Float64 {
        return this.footerLineHeight
    }

    public func setFooterIndicatorHeight(footerIndicatorHeight: Float64): TitleModel {
        this.footerIndicatorHeight = footerIndicatorHeight
        return this
    }

    public func getFooterIndicatorHeight(): Float64 {
        return this.footerIndicatorHeight
    }

    public func setFooterIndicatorPadding(footerIndicatorPadding: Float64): TitleModel {
        if(footerIndicatorPadding > this.height - this.footerLineHeight - this.footerIndicatorHeight) {
            this.footerIndicatorPadding = this.height - this.footerLineHeight - this.footerIndicatorHeight
        } else {
            this.footerIndicatorPadding = footerIndicatorPadding
        }

        return this
    }

    public func getFooterIndicatorPadding(): Float64 {
        return this.footerIndicatorPadding
    }

    public func setFooterIndicatorStyle(TitleIndicatorStyle: TitleIndicatorStyle): TitleModel {
        this.footerTitleIndicatorStyle = TitleIndicatorStyle
        return this
    }

    public func getFooterTitleIndicatorStyle(): TitleIndicatorStyle {
        return this.footerTitleIndicatorStyle
    }

    public func setLinePosition(linePosition: LinePosition): TitleModel {
        this.linePosition = linePosition
        return this
    }

    public func getLinePosition(): LinePosition {
        return this.linePosition
    }

    public func setSelectedColor(selectedColor: Color): TitleModel {
        this.selectedColor = selectedColor
        return this
    }

    public func getSelectedColor(): Color {
        return this.selectedColor
    }

    public func setSelectedBold(selectedBold: Bool): TitleModel {
        this.selectedBold = selectedBold
        return this
    }

    public func isSelectedBold(): Bool {
        return this.selectedBold
    }

    public func setTextColor(textColor: Color): TitleModel {
        this.textColor = textColor
        return this
    }

    public func getTextColor(): Color {
        return this.textColor
    }

    public func setTextSize(textSize: Float64): TitleModel {
        this.textSize = textSize
        return this
    }

    public func getTextSize(): Float64 {
        return this.textSize
    }

    public func setTitlePadding(titlePadding: Float64): TitleModel {
        this.titlePadding = titlePadding
        return this
    }

    public func getTitlePadding(): Float64 {
        return this.titlePadding
    }

    public func setTopPadding(topPadding: Float64): TitleModel {
        this.topPadding = topPadding
        return this
    }

    public func getTopPadding(): Float64 {
        return this.topPadding
    }

    public func setClipPadding(clipPadding: Float64): TitleModel {
        this.clipPadding = clipPadding
        return this
    }

    public func getClipPadding(): Float64 {
        return this.clipPadding
    }

    public func setFontFamily(fontFamily: String): TitleModel {
        this.fontFamily = fontFamily
        return this
    }

    public func getFontFamily(): String {
        return this.fontFamily
    }

    public func setFooterIndicatorUnderlinePadding(footerIndicatorUnderlinePadding: Float64): TitleModel {
        this.footerIndicatorUnderlinePadding = footerIndicatorUnderlinePadding
        return this
    }

    public func getFooterIndicatorUnderlinePadding(): Float64 {
        return this.footerIndicatorUnderlinePadding
    }
}

@Observed
public class Bounds {
    @Publish
    var left: Float64 = 0.0
    @Publish
    var top: Float64 = 0.0
    @Publish
    var right: Float64 = 0.0
    @Publish
    var bottom: Float64 = 0.0

    public func setBounds(left: Float64, top: Float64, right: Float64, bottom: Float64): Bounds {
        this.left = left
        this.top = top
        this.right = right
        this.bottom = bottom
        return this
    }
    public func getLeft(): Float64 {
        return this.left
    }
    public func getTop(): Float64 {
        return this.top
    }
    public func getRight(): Float64 {
        return this.right
    }
    public func getBottom(): Float64 {
        return this.bottom
    }
}

public enum TitleIndicatorStyle {
    | NONE
    | TRIANGLE
    | UNDERLINE

    public operator func ==(b: TitleIndicatorStyle): Bool {
        match ((this, b)) {
            case (NONE, NONE) => true
            case (TRIANGLE, TRIANGLE) => true
            case (UNDERLINE, UNDERLINE) => true
            case _ => false
        }
    }

    public operator func !=(b: TitleIndicatorStyle): Bool {
        return !(this == b)
    }

}

public enum LinePosition {
    | BOTTOM
    | TOP

    public operator func ==(b: LinePosition): Bool {
        match ((this, b)) {
            case (BOTTOM, BOTTOM) => true
            case (TOP, TOP) => true
            case _ => false
        }
    }

    public operator func !=(b: LinePosition): Bool {
        return !(this == b)
    }

}




