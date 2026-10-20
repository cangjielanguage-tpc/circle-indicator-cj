/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

import ohos.state_manage.*
import ohos.state_macro_manage.*
import ohos.base.*

@Observed
public class FixTabsModel {
    private static let DEFAULT_LINE_HEIGHT: Float64 = 3.0
    private static let DEFAULT_TEXT_SELECT_SIZE: Float64 = 22.0
    private static let DEFAULT_TEXT_NORMAL_SIZE: Float64 = 18.0
    private static let DEFAULT_BORDER_RADIUS: Float64 = 0.0
    private static let DEFAULT_WIDTH: Float64 = 360.0
    private static let DEFAULT_BG_HEIGHT_PERCENT: Length = 100.percent
    private static let DEFAULT_BG_IMAGE_TEXT: String = " "
    private static let DEFAULT_TEXT_NORMAL_COLOR: Color = Color.BLACK
    private static let DEFAULT_TEXT_SELECT_COLOR: Color = Color(0x848484)
    private static let DEFAULT_HEIGHT: Float64 = 50.0
    @Publish
    private var amin = true
    @Publish
    private var lineHeight: Float64 = DEFAULT_LINE_HEIGHT
    @Publish
    private var lineColor: Color = Color(0xff0000)
    @Publish
    private var textSelectColor: Color = DEFAULT_TEXT_NORMAL_COLOR
    @Publish
    private var textNormalColor: Color = DEFAULT_TEXT_SELECT_COLOR
    @Publish
    private var textSelectSize: Float64 = DEFAULT_TEXT_SELECT_SIZE
    @Publish
    private var textNormalSize: Float64 = DEFAULT_TEXT_NORMAL_SIZE
    @Publish
    private var bgColor: Color = Color(0xff0000)
    @Publish
    private var bgHeightPercent: Length = DEFAULT_BG_HEIGHT_PERCENT
    @Publish
    private var borderRadius: Float64 = DEFAULT_BORDER_RADIUS // 滑块的背景色的圆角度数
    @Publish
    private var bgImageText: String = DEFAULT_BG_IMAGE_TEXT
    @Publish
    private var bgImage: ?AppResource = Option<AppResource>.None
    @Publish
    private var clickCallback: (index: Int64) -> Unit = {index: Int64 =>}
    @Publish
    private var cursorType: CursorType = CursorType.Underline
    @Publish
    private var width: Float64 = DEFAULT_WIDTH
    @Publish
    protected var height: Float64 = DEFAULT_HEIGHT

    //--------------------------------------------------
    @Publish
    private var tabsController: ?TabsController = Option<TabsController>.None
    @Publish
    private var backgroundColor: Color = Color.WHITE

    private var onPageTouch: (event: TouchEvent, currentIndicator: Int64) -> Unit = {
        event: TouchEvent, currentIndicator: Int64 =>
    }

    // 事件回调
    private var changeListener: ?(index: Int64) -> Unit = None

    public func setController(controller: TabsController): FixTabsModel {
        this.tabsController = controller
        return this
    }

    //--------------------
    public func setHeight(height: Float64): FixTabsModel {
        this.height = height
        return this
    }

    public func getHeight(): Float64 {
        return this.height
    }

    public func setWidth(width: Float64): FixTabsModel {
        this.width = width
        return this
    }

    public func getWidth(): Float64 {
        return this.width
    }

    public func setBackgroundColor(backgroundColor: Color): FixTabsModel {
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

    public func setChangeListener(callback: (index: Int64) -> Unit): FixTabsModel {
        this.changeListener = callback
        return this
    }

    public func getChangeListener(): ?(index: Int64) -> Unit {
        return this.changeListener
    }

    //--------------------------------------------------------

    public func setBgHeightPercent(bgHeightPercent: Length): FixTabsModel {
        this.bgHeightPercent = bgHeightPercent
        return this
    }

    public func getBgHeightPercent(): Length {
        return bgHeightPercent
    }

    public func setSelectedTextColor(color: Color): FixTabsModel {
        this.textSelectColor = color
        return this
    }

    public func getSelectedTextColor(): Color {
        return textSelectColor
    }

    public func setUnselectedTextColor(color: Color): FixTabsModel {
        this.textNormalColor = color
        return this
    }

    public func getUnselectedTextColor(): Color {
        return textNormalColor
    }

    public func setSelectedTextSize(size: Float64): FixTabsModel {
        this.textSelectSize = size
        return this
    }

    public func getSelectedTextSize(): Float64 {
        return textSelectSize
    }

    public func setUnselectedTextSize(size: Float64): FixTabsModel {
        this.textNormalSize = size
        return this
    }

    public func getUnselectedTextSize(): Float64 {
        return textNormalSize
    }

    public func setLineHeight(lineHeight: Float64): FixTabsModel {
        this.lineHeight = lineHeight
        return this
    }

    public func getLineHeight(): Float64 {
        return lineHeight
    }

    public func setLineColor(lineColor: Color): FixTabsModel {
        this.lineColor = lineColor
        return this
    }

    public func getLineColor(): Color {
        return lineColor
    }

    public func setAnimation(amin: Bool): FixTabsModel {
        this.amin = amin
        return this
    }

    public func isAnimation(): Bool {
        return amin
    }

    public func setCursorType(cursorType: CursorType): FixTabsModel {
        this.cursorType = cursorType
        return this
    }

    public func getCursorType(): CursorType {
        return cursorType
    }

    public func setCursorColor(color: Color): FixTabsModel {
        this.bgColor = color
        return this
    }

    public func getCursorColor(): Color {
        return bgColor
    }

    public func setCursorImage(url: AppResource): FixTabsModel {
        this.bgImage = url
        return this
    }

    public func getCursorImage(): ?AppResource {
        return bgImage
    }

    public func setCursorRadius(radius: Float64): FixTabsModel {
        this.borderRadius = radius
        return this
    }

    public func getCursorRadius(): Float64 {
        return borderRadius
    }

    public func setCursorText(text: String): FixTabsModel {
        this.bgImageText = text
        return this
    }

    public func getCursorText(): String {
        return bgImageText
    }

    public func setClickListener(listener: (num: Int64) -> Unit): FixTabsModel {
        this.clickCallback = listener
        return this
    }

    public func getClickListener(): (num: Int64) -> Unit {
        return clickCallback
    }

    private static func getContext(): Object {
        return Object()
    }
}

public enum CursorType {
    | Overline
    | Underline
    | Block

    public operator func ==(b: CursorType): Bool {
        match ((this, b)) {
            case (Overline, Overline) => true
            case (Underline, Underline) => true
            case (Block, Block) => true
            case _ => false
        }
    }

    public operator func !=(b: CursorType): Bool {
        return !(this == b)
    }
}
