/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

import ohos.state_manage.*
import ohos.state_macro_manage.*

@Observed
public class CapsuleFixTabsModel {
    private static let DEFAULT_WIDTH: Float64 = 300.0
    private static let DEFAULT_HEIGHT: Float64 = 50.0
    private static let DEFAULT_SELECTED_TEXT_SIZE: Float64 = 19.0
    private static let DEFAULT_UNSELECTED_TEXT_SIZE: Float64 = 17.0
    private static let DEFAULT_BORDER_WIDTH: Float64 = 2.0
    private static let DEFAULT_RADIUS: Float64 = 25.0

    @Publish
    protected var width: Float64 = DEFAULT_WIDTH // tab的宽度
    @Publish
    protected var height: Float64 = DEFAULT_HEIGHT // tab的高度
    @Publish
    protected var backgroundColor: Color = Color.WHITE
    @Publish
    private var selectedTextColor: Color = Color.WHITE // 选中后的颜色
    @Publish
    private var unselectedTextColor: Color = Color(0xff0000) // 未选中后的颜色
    @Publish
    private var selectedTextSize: Float64 = DEFAULT_SELECTED_TEXT_SIZE
    @Publish
    private var unselectedTextSize: Float64 = DEFAULT_UNSELECTED_TEXT_SIZE
    @Publish
    private var fillColor: Color = Color(0xff0000)
    @Publish
    private var borderWidth: Float64 = DEFAULT_BORDER_WIDTH
    @Publish
    private var clickCallback: (index: Int64) -> Unit = {index: Int64 =>}
    @Publish
    private var radius: Float64 = DEFAULT_RADIUS
    @Publish
    private var paddingX: Float64 = 0.0
    @Publish
    private var paddingY: Float64 = 0.0
    @Publish
    private var animation: Bool = true

    //--------------------------------------------------
    @Publish
    var tabsController: ?TabsController = Option<TabsController>.None
    @Publish
    var onPageTouch: (event: TouchEvent, currentIndicator: Int64) -> Unit = {
        event: TouchEvent, currentIndicator: Int64 =>
    }

    // 事件回调
    @Publish
    var changeListener: ?(index: Int64) -> Unit = Option<(index: Int64) -> Unit>.None
    //--------------------------------------------------------

    public func setController(controller: ?TabsController): CapsuleFixTabsModel {
        this.tabsController = controller
        return this
    }

    //--------------------
    public func setHeight(height: Float64): CapsuleFixTabsModel {
        this.height = height
        return this
    }

    public func getHeight(): Float64 {
        return this.height
    }

    public func setWidth(width: Float64): CapsuleFixTabsModel {
        this.width = width
        return this
    }

    public func getWidth(): Float64 {
        return this.width
    }

    public func setBackgroundColor(backgroundColor: Color): CapsuleFixTabsModel {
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

    public func setChangeListener(callback: (index: Int64) -> Unit): CapsuleFixTabsModel {
        this.changeListener = callback
        return this
    }

    public func getChangeListener(): ?(index: Int64) -> Unit {
        return this.changeListener
    }

    //--------------------------------------------------------

    public func setClickListener(clickCallback: (index: Int64) -> Unit): CapsuleFixTabsModel {
        this.clickCallback = clickCallback
        return this
    }

    public func getClickListener(): (index: Int64) -> Unit {
        return this.clickCallback
    }

    public func setSelectedTextColor(color: Color): CapsuleFixTabsModel {
        this.selectedTextColor = color
        return this
    }

    public func getSelectedTextColor(): Color {
        return this.selectedTextColor
    }

    public func setUnselectedTextColor(color: Color): CapsuleFixTabsModel {
        this.unselectedTextColor = color
        return this
    }

    public func getUnselectedTextColor(): Color {
        return this.unselectedTextColor
    }

    public func setFillColor(fillColor: Color): CapsuleFixTabsModel {
        this.fillColor = fillColor
        return this
    }

    public func getFillColor(): Color {
        return this.fillColor
    }

    public func setBorderWidth(borderWidth: Float64): CapsuleFixTabsModel {
        this.borderWidth = borderWidth
        return this
    }

    public func getBorderWidth(): Float64 {
        return this.borderWidth
    }

    public func setRadius(roundRadius: Float64): CapsuleFixTabsModel {
        this.radius = roundRadius
        return this
    }

    public func getRadius(): Float64 {
        return this.radius
    }

    public func setSelectedTextSize(size: Float64): CapsuleFixTabsModel {
        this.selectedTextSize = size
        return this
    }

    public func getSelectedTextSize(): Float64 {
        return this.selectedTextSize
    }

    public func setUnselectedTextSize(size: Float64): CapsuleFixTabsModel {
        this.unselectedTextSize = size
        return this
    }

    public func getUnselectedTextSize(): Float64 {
        return this.unselectedTextSize
    }

    public func setHorizontalPadding(horizontalPadding: Float64): CapsuleFixTabsModel {
        this.paddingX = horizontalPadding
        return this
    }

    public func getHorizontalPadding(): Float64 {
        return this.paddingX
    }

    public func setVerticalPadding(verticalPadding: Float64): CapsuleFixTabsModel {
        this.paddingY = verticalPadding
        return this
    }

    public func getVerticalPadding(): Float64 {
        return this.paddingY
    }

    public func setAnimation(animation: Bool): CapsuleFixTabsModel {
        this.animation = animation
        return this
    }

    public func isAnimation(): Bool {
        return this.animation
    }
}
