/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models
import ohos.state_manage.*
import ohos.state_macro_manage.*

@Observed
public class SpringScrollTabsModel{

    private static let DEFAULT_MAX_RADIUS_PERCENT: Float64 = 0.7

    private static let DEFAULT_MIN_RADIUS_PERCENT: Float64 = 0.2

    private static let DEFAULT_VIEW_WIDTH: Length = 1260.px

    private static let DEFAULT_TEXT_SIZE: Float64 = 12.0

    private static let DEFAULT_TEXT_COLOR: Color = Color(0x000000)

    private static let DEFAULT_SELECTED_TEXT_COLOR: Color = Color(0xff0000)

    @Publish
    private var width: Float64 = 480.0
    @Publish
    var height: Float64 = 50.0
    @Publish
    private var backgroundColor: Color = Color.WHITE
    @Publish
    private var maxRadiusPercent: Float64 = DEFAULT_MAX_RADIUS_PERCENT
    @Publish
    private var minRadiusPercent: Float64 = DEFAULT_MIN_RADIUS_PERCENT
    @Publish
    private var mSpringColor: Color = Color(0xaaaaaa)
    @Publish
    private var viewWidth: Length = DEFAULT_VIEW_WIDTH
    @Publish
    private var textSize: Float64 = DEFAULT_TEXT_SIZE
    @Publish
    private var textColor: Color = DEFAULT_TEXT_COLOR
    @Publish
    private var selectedTextColor: Color = DEFAULT_SELECTED_TEXT_COLOR
    @Publish
    private var isClickChange: Bool = false
    @Publish
    private var selectedTextSize: Float64 = DEFAULT_TEXT_SIZE

    //--------------------------------------------------
    @Publish
    var tabsController: ?TabsController = Option<TabsController>.None

    var onPageTouch: (event: TouchEvent, currentIndicator: Int64) -> Unit = {
        event: TouchEvent, currentIndicator: Int64 =>
    }

    // 事件回调

    var changeListener: ?(index: Int64) -> Unit = Option<(index: Int64) -> Unit>.None
    //--------------------------------------------------------

    public func setController(controller: TabsController): SpringScrollTabsModel {
        this.tabsController = controller
        this.viewWidth = 1260.px
        return this
    }


    //--------------------
    public func setHeight(height: Float64): SpringScrollTabsModel {
        this.height = height
        return this
    }

    public func getHeight(): Float64 {
        return this.height
    }

    public func setWidth(width: Float64): SpringScrollTabsModel {
        this.width = width
        return this
    }

    public func getWidth(): Float64 {
        return this.width
    }

    public func setBackgroundColor(backgroundColor: Color): SpringScrollTabsModel {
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

    public func notifyTouch(event: TouchEvent, currentIndex: Int64): Unit  {
        this.onPageTouch(event, currentIndex)
    }

    public func setChangeListener(callback: (index: Int64) -> Unit): SpringScrollTabsModel {
        this.changeListener = callback
        return this
    }

    public func getChangeListener(): ?(index: Int64) -> Unit {
        return this.changeListener
    }

    //--------------------------------------------------------


    public func setClickChange(isClickChange: Bool): SpringScrollTabsModel {
        this.isClickChange = isClickChange
        return this
    }

    public func setViewWidth(viewWidth: Length): SpringScrollTabsModel {
        this.viewWidth = viewWidth
        return this
    }

    public func getViewWidth(): Length {
        return this.viewWidth
    }

    public func setMaxRadiusPercent(maxRadiusPercent: Float64): SpringScrollTabsModel {
        if (maxRadiusPercent > 1.0) {
            this.maxRadiusPercent = 1.0
        } else if(maxRadiusPercent < 0.0){
            this.maxRadiusPercent = 0.0
        } else {
            this.maxRadiusPercent = maxRadiusPercent
        }

        return this
    }

    public func getMaxRadiusPercent(): Float64 {
        return this.maxRadiusPercent
    }

    public func setMinRadiusPercent(minRadiusPercent: Float64): SpringScrollTabsModel {
        if (minRadiusPercent > 1.0) {
            this.minRadiusPercent = 1.0
        } else if(minRadiusPercent < 0.0){
            this.minRadiusPercent = 0.0
        } else {
            this.minRadiusPercent = minRadiusPercent
        }

        return this
    }

    public func getMinRadiusPercent(): Float64 {
        return this.minRadiusPercent
    }

    public func setUnselectTextSize(textSize: Float64): SpringScrollTabsModel {
        this.textSize = textSize
        return this
    }

    public func getUnselectTextSize(): Float64 {
        return this.textSize
    }

    public func setSelectedTextSize(selectedTextSize: Float64): SpringScrollTabsModel {
        this.selectedTextSize = selectedTextSize
        return this
    }

    public func getSelectedTextSize(): Float64 {
        return this.selectedTextSize
    }

    public func setUnselectTextColor(textColor: Color): SpringScrollTabsModel {
        this.textColor = textColor
        return this
    }

    public func getUnselectTextColor(): Color {
        return this.textColor
    }

    public func setSelectedTextColor(selectedTextColor: Color): SpringScrollTabsModel {
        this.selectedTextColor = selectedTextColor
        return this
    }

    public func getSelectedTextColor(): Color {
        return this.selectedTextColor
    }

    public func setSpringColor(mSpringColor: Color): SpringScrollTabsModel {
        this.mSpringColor = mSpringColor
        return this
    }

    public func getSpringColor(): Color {
        return this.mSpringColor
    }
}