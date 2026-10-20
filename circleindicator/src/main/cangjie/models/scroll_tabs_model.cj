/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

import ohos.state_manage.*
import ohos.state_macro_manage.*

@Observed
public class ScrollTabsModel  {

    private static let DEFAULT_HEIGHT: Float64 = 53.0

    private static let DEFAULT_CURSOR_HEIGHT: Float64 = 6.0

    private static let DEFAULT_TEXT_HEIGHT: Float64 = 45.0

    private static let DEFAULT_DIVIDER_HEIGHT: Float64 = 2.0

    private static let DEFAULT_CURSOR_WIDTH: Float64 = 80.0

    private static let DEFAULT_TEXT_WIDTH: Float64 = 80.0

    private static let DEFAULT_SELECTED_TEXT_SIZE: Float64 = 18.0

    private static let DEFAULT_ICON_SIZE: Float64 = 25.0

    private static let DEFAULT_UNSELECTED_TEXT_SIZE: Float64 = 18.0

    private static let DEFAULT_WIDTH: Float64 = 480.0

    @Publish
    var height: Float64 = DEFAULT_HEIGHT
    @Publish
    var width: Float64 = DEFAULT_WIDTH
    @Publish
    var backgroundColor: Color = Color(0xf1f5f3)
    @Publish
    var snap = true
    @Publish
    var icons: Array<IconItem> = []
    @Publish
    var color: Color = Color(0xbc260a)
    @Publish
    var fontColor: Color = Color(0x4e4646)
    @Publish
    var showdivider: Bool = false
    @Publish
    var mHasIcon: Bool = false
    @Publish
    var cursorHeight: Float64 = DEFAULT_CURSOR_HEIGHT
    @Publish
    var textHeight: Float64 = DEFAULT_TEXT_HEIGHT
    @Publish
    var dividerHeight: Float64 = DEFAULT_DIVIDER_HEIGHT
    @Publish
    var cursorWidth: Float64 = DEFAULT_CURSOR_WIDTH
    @Publish
    var textWidth: Float64 = DEFAULT_TEXT_WIDTH
    @Publish
    var dividerColor: Color = Color(0xcb798d)
    @Publish
    var selectedTextSize: Float64 = DEFAULT_SELECTED_TEXT_SIZE
    @Publish
    var iconSize: Float64 = DEFAULT_ICON_SIZE
    @Publish
    var UnselectedTextColor: Color = Color(0x2d2b2b)
    @Publish
    var UnselectedTextSize: Float64 = DEFAULT_UNSELECTED_TEXT_SIZE
    @Publish
    var cursorUp: Bool = false

    private var clickListener: (index: Int64)-> Unit = {index: Int64 => }

    //--------------------------------------------------
    @Publish
    var tabsController: ?TabsController = Option<TabsController>.None

    private var onPageTouch: (event: TouchEvent, currentIndicator: Int64) -> Unit = {
        event: TouchEvent, currentIndicator: Int64 =>
    }

    // 事件回调
    private var changeListener: ?(index: Int64) -> Unit = None

    public func setController(tabsController: ?TabsController): ScrollTabsModel {
        this.tabsController = tabsController
        try {
            let displayClass: Display = getDefaultDisplaySync()
            this.width = px2vp(LengthType.px(Float64(displayClass.width))).getOrThrow().value
        } catch (exception: Exception) {
            Hilog.error(0, "circleIndicator4cj",
                "Failed to obtain the default display object. Code: ${exception.toString()}")
        }
        return this
    }

    //--------------------
    public func setHeight(height: Float64): ScrollTabsModel {
        this.height = height
        return this
    }

    public func getHeight(): Float64 {
        return this.height
    }

    public func setWidth(width: Float64): ScrollTabsModel {
        this.width = width
        return this
    }

    public func getWidth(): Float64 {
        return this.width
    }

    public func setBackgroundColor(backgroundColor: Color): ScrollTabsModel {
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

    public func setChangeListener(callback: (index: Int64) -> Unit): ScrollTabsModel {
        this.changeListener = callback
        return this
    }

    public func getChangeListener(): ?(index: Int64) -> Unit {
        return this.changeListener
    }

    //--------------------------------------------------------


    public func setCursorUp(cursorUp: Bool): ScrollTabsModel {
        this.cursorUp = cursorUp
        return this
    }

    public func isCursorUp(): Bool {
        return this.cursorUp
    }

    public func setUnselectedTextSize(UnselectedTextSize: Float64): ScrollTabsModel {
        this.UnselectedTextSize = UnselectedTextSize
        return this
    }

    public func getUnselectedTextSize(): Float64 {
        return this.UnselectedTextSize
    }

    public func setUnselectedTextColor(UnselectedTextColor: Color): ScrollTabsModel {
        this.UnselectedTextColor = UnselectedTextColor
        return this
    }

    public func getUnselectedTextColor(): Color {
        return this.UnselectedTextColor
    }

    public func setIcons(icons: Array<IconItem>): ScrollTabsModel {
        this.icons = icons
        this.mHasIcon = true
        return this
    }

    public func getIcons(): Array<IconItem> {
        return this.icons
    }

    public func hasIcon(): Bool {
        return this.mHasIcon
    }

    public func setIconSize(iconSize: Float64): ScrollTabsModel {
        this.iconSize = iconSize
        return this
    }

    public func getIconSize(): Float64 {
        return this.iconSize
    }

    public func setSelectedTextSize(selectedTextSize: Float64): ScrollTabsModel {
        this.selectedTextSize = selectedTextSize
        return this
    }

    public func getSelectedTextSize(): Float64 {
        return this.selectedTextSize
    }

    public func setDividerColor(dividerColor: Color): ScrollTabsModel {
        this.dividerColor = dividerColor
        return this
    }

    public func getDividerColor(): Color {
        return this.dividerColor
    }

    public func setCursorWidth(cursorWidth: Float64): ScrollTabsModel {
        this.cursorWidth = cursorWidth
        return this
    }

    public func getCursorWidth(): Float64 {
        return this.cursorWidth
    }

    public func setTextWidth(textWidth: Float64): ScrollTabsModel {
        this.textWidth = textWidth
        return this
    }

    public func getTextWidth(): Float64 {
        return this.textWidth
    }

    public func setDividerHeight(dividerHeight: Float64): ScrollTabsModel {
        this.dividerHeight = dividerHeight
        return this
    }

    public func getDividerHeight(): Float64 {
        return this.dividerHeight
    }

    public func setCursorHeight(cursorHeight: Float64): ScrollTabsModel {
        this.cursorHeight = cursorHeight
        return this
    }

    public func getCursorHeight(): Float64 {
        return this.cursorHeight
    }

    public func setTextHeight(textHeight: Float64): ScrollTabsModel {
        this.textHeight = textHeight
        return this
    }

    public func getTextHeight(): Float64 {
        return this.textHeight
    }

    public func setShowDivider(showdivider: Bool): ScrollTabsModel {
        this.showdivider = showdivider
        return this
    }

    public func isShowDivider(): Bool {
        return this.showdivider
    }

    public func setSelectedTextColor(fontColor: Color): ScrollTabsModel {
        this.fontColor = fontColor
        return this
    }

    public func getSelectedTextColor(): Color {
        return this.fontColor
    }

    public func setCursorColor(color: Color): ScrollTabsModel {
        this.color = color
        return this
    }

    public func getCursorColor(): Color {
        return this.color
    }

    public func setSnap(snap: Bool): ScrollTabsModel {
        this.snap = snap
        return this
    }

    public func isSnap(): Bool {
        return this.snap
    }

    public func setClickListener(callback: (index: Int64)-> Unit): ScrollTabsModel {
        this.clickListener = callback
        return this
    }

    public func getClickListener(): (index: Int64)-> Unit {
        return this.clickListener
    }

}


