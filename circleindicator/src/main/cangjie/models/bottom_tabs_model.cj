/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

public class BottomTabsModel {
    private static let DEFAULT_HEIGHT: Float64 = 65.0
    private static let DEFAULT_SELECT_TEXT_COLOR: Color = Color(0xff0000)
    private static let DEFAULT_UNSELECT_TEXT_COLOR: Color = Color(0x828282)
    private static let DEFAULT_SELECT_TEXT_SIZE: Float64 = 19.0
    private static let DEFAULT_UNSELECT_TEXT_SIZE: Float64 = 17.0
    private static let DEFAULT_CENTER_VIEW_WIDTH: Float64 = 50.0
    private static let DEFAULT_CENTER_VIEW_HEIGHT: Float64 = 50.0
    private static let DEFAULT_SELECT_ICON_SIZE: Float64 = 35.0
    private static let DEFAULT_UNSELECT_ICON_SIZE: Float64 = 28.0
    private static let DEFAULT_WIDTH: Float64 = 480.0

    private var width: Float64 = DEFAULT_WIDTH

    private var height: Float64 = DEFAULT_HEIGHT

    private var space: Float64 = 5.0

    private var textSelectColor: Color = DEFAULT_SELECT_TEXT_COLOR

    private var textNormalColor: Color = DEFAULT_UNSELECT_TEXT_COLOR

    private var textSelectSize: Float64 = DEFAULT_SELECT_TEXT_SIZE

    private var textNormalSize: Float64 = DEFAULT_UNSELECT_TEXT_SIZE

    private var centerView: ?AppResource  = Option<AppResource>.None

    private var centerViewWidth: Float64 = DEFAULT_CENTER_VIEW_WIDTH

    private var centerViewHeight: Float64 = DEFAULT_CENTER_VIEW_HEIGHT

    private var iconSelectSize: Float64 = DEFAULT_SELECT_ICON_SIZE

    private var iconNormalSize: Float64 = DEFAULT_UNSELECT_ICON_SIZE

    private var onCenterClick: () -> Unit = { => }

    private var clickCallback: (index: Int64) -> Unit = {index: Int64 => }

    private var iconsScale = true

    //--------------------------------------------------
    private var tabsController: ?TabsController = Option<TabsController>.None

    private var backgroundColor: Color = Color.WHITE

    private var onPageTouch: (event: TouchEvent, currentIndicator: Int64) -> Unit = {
        event: TouchEvent, currentIndicator: Int64 =>
    }

    // 事件回调
    private var changeListener: ?(index: Int64) -> Unit = None
    //--------------------------------------------------------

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
    public func setHeight(height: Float64): BottomTabsModel {
        if(height <= 0.0 || height >= 100.0) {
            this.height = 100.0
        } else {
            this.height = height
        }

        return this
    }

    public func getHeight(): Float64 {
        return this.height
    }

    public func setWidth(width: Float64): BottomTabsModel {
        let displayClass: Display = getDefaultDisplaySync()
        let w: Float64 = px2vp(LengthType.px(Float64(displayClass.width))).getOrThrow().value
        if(width <= 0.0 || width > w) {
            this.width = w
        } else {
            this.width = width
        }

        return this
    }

    public func getWidth(): Float64 {
        return this.width
    }

    public func setSpace(space: Float64): BottomTabsModel {
        if(space < 0.0 || space > 10.0) {
            this.space = 10.0
        } else {
            this.space = space
        }

        return this
    }

    public func getSpace(): Float64 {
        return this.space
    }

    public func setBackgroundColor(backgroundColor: Color): BottomTabsModel {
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

    public func setChangeListener(callback: (index: Int64) -> Unit): BottomTabsModel {
        this.changeListener = callback
        return this
    }

    public func getChangeListener(): ?(index: Int64) -> Unit {
        return this.changeListener
    }

    //--------------------------------------------------------


    public func setClickListener(clickCallback: (index: Int64) -> Unit): BottomTabsModel {
        this.clickCallback = clickCallback
        return this
    }

    public func getClickListener(): (index: Int64) -> Unit {
        return this.clickCallback
    }

    public func setCenterImage(url: AppResource, width: Float64, height: Float64): BottomTabsModel {
        this.centerView = url
        this.centerViewWidth = width
        this.centerViewHeight = height
        return this
    }

    public func getCenterImage(): ?AppResource {
        return this.centerView
    }

    public func getCenterViewWidth(): Float64 {
        return this.centerViewWidth
    }

    public func getCenterViewHeight(): Float64 {
        return this.centerViewHeight
    }

    public func removeCenterImage(): BottomTabsModel {
        this.centerView = None
        return this
    }

    public func setCenterClickListener(listener: () -> Unit): BottomTabsModel {
        this.onCenterClick = listener
        return this
    }

    public func getCenterClickListener(): () -> Unit {
        return this.onCenterClick
    }

    public func setSelectedTextColor(color: Color): BottomTabsModel {
        this.textSelectColor = color
        return this
    }

    public func getSelectedTextColor(): Color {
        return this.textSelectColor
    }

    public func setUnselectedTextColor(color: Color): BottomTabsModel {
        this.textNormalColor = color
        return this
    }

    public func getUnselectedTextColor(): Color {
        return this.textNormalColor
    }

    public func setSelectedTextSize(size: Float64): BottomTabsModel {
        if(size <= 0.0 || size >= DEFAULT_SELECT_TEXT_SIZE) {
            this.textSelectSize = DEFAULT_SELECT_TEXT_SIZE
        } else {
            this.textSelectSize = size
        }

        return this
    }

    public func getSelectedTextSize(): Float64 {
        return this.textSelectSize
    }

    public func setUnselectedTextSize(size: Float64): BottomTabsModel {
        if(size <= 0.0 || size >= DEFAULT_UNSELECT_TEXT_SIZE) {
            this.textNormalSize = DEFAULT_UNSELECT_TEXT_SIZE
        } else {
            this.textNormalSize = size
        }

        return this
    }

    public func getUnselectedTextSize(): Float64 {
        return this.textNormalSize
    }

    public func setIconsScale(scale: Bool): BottomTabsModel {
        this.iconsScale = scale
        return this
    }

    public func isIconsScale(): Bool {
        return this.iconsScale
    }

    public func setSelectedIconSize(size: Float64): BottomTabsModel {
        this.iconSelectSize = size
        return this
    }

    public func getSelectedIconSize(): Float64 {
        return this.iconSelectSize
    }

    public func setUnselectedIconSize(size: Float64): BottomTabsModel {
        this.iconNormalSize = size
        return this
    }

    public func getUnselectedIconSize(): Float64 {
        return this.iconNormalSize
    }
}
