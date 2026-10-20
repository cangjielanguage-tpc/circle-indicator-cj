/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

public class BadgeFixTabsModel {
    private static let DEFAULT_SELECTED_COLOR: Color = Color.WHITE
    private static let DEFAULT_UNSELECTED_COLOR: Color = Color(0xcccccc)
    private static let DEFAULT_HEIGHT: Float64 = 50.0
    private static let DEFAULT_WIDTH: Float64 = 480.0
    private static let DEFAULT_INDICATOR_HEIGHT: Float64 = 3.0
    private static let DEFAULT_UNSELECTED_TEXT_SIZE: Float64 = 13.0
    private static let DEFAULT_SELECTED_TEXT_SIZE: Float64 = 17.0

    protected var height: Float64 = DEFAULT_HEIGHT

    protected var width: Float64 = DEFAULT_WIDTH

    public var mBadgeTypes: Array<BadgeType> =[BadgeType.NONE]

    private var mBadgeText: Array<String> = []

    private var mBadgeRuleX: Array<BadgeRule> = []

    private var mBadgeRuleY: Array<BadgeRule> = []

    private var mAutoCancelBadge: Bool = false

    private var mItemWidths: Array<Float64> = []

    private var mIndicatorHeight: Float64 = DEFAULT_INDICATOR_HEIGHT

    private var mIndicatorColor: Color = Color.BLUE

    private var mIndicatorYOffset: Float64 = 0.0

    private var mUnselectedTextColor: Color = DEFAULT_SELECTED_COLOR

    private var mSelectedTextColor: Color = DEFAULT_UNSELECTED_COLOR

    private var mUnselectedTextSize: Float64 = DEFAULT_UNSELECTED_TEXT_SIZE

    private var mSelectedTextSize: Float64 = DEFAULT_SELECTED_TEXT_SIZE

    private var mChangeTextSize: Bool = false

    private var mSplit: Bool = false

    private var mIndicatorAnimation: Bool = false

    private var clickListener: (itemIndex: Int64) -> Unit = {itemIndex: Int64 => }

    //--------------------------------------------------
    private var tabsController: ?TabsController = Option<TabsController>.None

    private var backgroundColor: Color = Color.WHITE

    private var onPageTouch: (event: TouchEvent, currentIndicator: Int64) -> Unit = {
        event: TouchEvent, currentIndicator: Int64 =>
    }

    // 事件回调
    private var changeListener: ?(index: Int64) -> Unit = None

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
    public func setHeight(height: Float64): BadgeFixTabsModel {
        this.height = height
        return this
    }

    public func getHeight(): Float64 {
        return this.height
    }

    public func setWidth(width: Float64): BadgeFixTabsModel {
        this.width = width
        return this
    }

    public func getWidth(): Float64 {
        return this.width
    }

    public func setBackgroundColor(backgroundColor: Color): BadgeFixTabsModel {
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

    public func setChangeListener(callback: (index: Int64) -> Unit): BadgeFixTabsModel {
        this.changeListener = callback
        return this
    }

    public func getChangeListener(): ?(index: Int64) -> Unit {
        return this.changeListener
    }

    //--------------------------------------------------------

    public func getBadgeTypes(): Array<BadgeType> {
        return mBadgeTypes
    }

    public func setBadgeTypes(badgeTypes: Array<BadgeType>): BadgeFixTabsModel {
        this.mBadgeTypes = badgeTypes
        return this
    }

    public func getBadgeTexts(): Array<String> {
        return mBadgeText
    }

    public func getBadgeTextsWH(): (Array<Float64>, Array<Float64>) {
        let size: Int64 = this.getBadgeTexts().size
        var resultW: Array<Float64> = Array<Float64>(size, repeat: 0.0)
        var resultH: Array<Float64> = Array<Float64>(size, repeat: 0.0)
        for(i in 0..size) {
            let context: MeasureOptions = MeasureOptions(textContent: this.getBadgeTexts()[i])
            var textSize: MeasureSize = Measure.MeasureTextSize(context)
            resultW[i] = textSize.width / 3.0
            resultH[i] = textSize.height / 3.0
        }

        return (resultW, resultH)

    }

    public func setBadgeTexts(badgeText: Array<String>): BadgeFixTabsModel {
        this.mBadgeText = badgeText
        return this
    }

    public func getXBadgeRules(): Array<BadgeRule> {
        return mBadgeRuleX
    }

    public func setXBadgeRules(badgeRuleX: Array<BadgeRule>): BadgeFixTabsModel {
        for (rule in badgeRuleX) {
            let anchor = rule.getAnchor()
            if (anchor != BadgeAnchor.LEFT && anchor != BadgeAnchor.RIGHT && anchor != BadgeAnchor.CENTER_X) {
                throw IllegalArgumentException("x badge rule is wrong.")
            }
        }
        this.mBadgeRuleX = badgeRuleX
        return this
    }

    public func getYBadgeRules(): Array<BadgeRule> {
        return mBadgeRuleY
    }

    public func setYBadgeRules(badgeRuleY: Array<BadgeRule>): BadgeFixTabsModel {
        for (rule in badgeRuleY) {
            let anchor = rule.getAnchor()
            if (anchor != BadgeAnchor.TOP && anchor != BadgeAnchor.BOTTOM && anchor != BadgeAnchor.CENTER_Y) {
                throw IllegalArgumentException("y badge rule is wrong.")
            }
        }
        this.mBadgeRuleY = badgeRuleY
        return this
    }

    public func isAutoCancelBadge(): Bool {
        return mAutoCancelBadge
    }

    public func setAutoCancelBadge(autoCancelBadge: Bool): BadgeFixTabsModel {
        this.mAutoCancelBadge = autoCancelBadge
        return this
    }

    public func getItemWidths(): Array<Float64> {
        return this.mItemWidths
    }

    public func setItemWidths(itemWidths: Array<Float64>): BadgeFixTabsModel {
        this.mItemWidths = itemWidths
        return this
    }

    public func getIndicatorHeight(): Float64 {
        return mIndicatorHeight
    }

    public func setIndicatorHeight(indicatorHeight: Float64): BadgeFixTabsModel {
        this.mIndicatorHeight = indicatorHeight
        return this
    }

    public func getIndicatorColor(): Color {
        return mIndicatorColor
    }

    public func setIndicatorColor(indicatorColor: Color): BadgeFixTabsModel {
        this.mIndicatorColor = indicatorColor
        return  this
    }

    public func getUnselectedTextColor(): Color {
        return mUnselectedTextColor
    }

    public func setUnselectedTextColor(color: Color): BadgeFixTabsModel {
        this.mUnselectedTextColor = color
        return this
    }

    public func getSelectedTextColor(): Color {
        return mSelectedTextColor
    }

    public func setSelectedTextColor(color: Color): BadgeFixTabsModel {
        this.mSelectedTextColor = color
        return this
    }

    public func getUnselectedTextSize(): Float64 {
        return mUnselectedTextSize
    }

    public func setUnselectedTextSize(size: Float64): BadgeFixTabsModel {
        this.mUnselectedTextSize = size
        return this
    }

    public func getSelectedTextSize(): Float64 {
        return mSelectedTextSize
    }

    public func setSelectedTextSize(size: Float64): BadgeFixTabsModel {
        this.mSelectedTextSize = size
        return this
    }

    public func getIndicatorYOffset(): Float64 {
        return mIndicatorYOffset
    }

    public func setIndicatorYOffset(yOffset: Float64): BadgeFixTabsModel {
        let offset = (this.height - this.mIndicatorHeight) / 2.0
        if(yOffset <= -offset) {
            this.mIndicatorYOffset = -offset
        } else if(yOffset >= offset){
            this.mIndicatorYOffset = offset
        } else {
            this.mIndicatorYOffset = yOffset
        }

        return this
    }

    public func isIndicatorAnimation(): Bool {
        return mIndicatorAnimation
    }

    public func setIndicatorAnimation(indicatorAnimation: Bool): BadgeFixTabsModel {
        this.mIndicatorAnimation = indicatorAnimation
        return this
    }

    public func isChangeTextSize(): Bool {
        return mChangeTextSize
    }

    public func setChangeTextSize(changeTextSize: Bool): BadgeFixTabsModel {
        this.mChangeTextSize = changeTextSize
        return this
    }

    public func isSplit(): Bool {
        return mSplit
    }

    public func setSplit(split: Bool): BadgeFixTabsModel {
        this.mSplit = split
        return this
    }

    public func setClickListener(listener: (num: Int64) -> Unit): BadgeFixTabsModel {
        this.clickListener = listener
        return this
    }

    public func getClickListener(): (num: Int64) -> Unit {
        return clickListener
    }
}

public class BadgeRule {
    private var mAnchor: BadgeAnchor

    private var mOffset: Float64

    public init(anchor: BadgeAnchor, offset: Float64) {
        this.mAnchor = anchor
        this.mOffset = offset
    }

    public func getAnchor(): BadgeAnchor {
        return mAnchor
    }

    public func setAnchor(anchor: BadgeAnchor): BadgeRule {
        this.mAnchor = anchor
        return this
    }

    public func getOffset(): Float64 {
        return mOffset
    }

    public func setOffset(offset: Float64): BadgeRule {
        this.mOffset = offset
        return this
    }
}

public enum BadgeType <: ToString{
    | NONE
    | COUNT
    | DOT
    public operator func ==(b: BadgeType): Bool {
        match ((this, b)) {
            case (NONE, NONE) => true
            case (COUNT, COUNT) => true
            case (DOT, DOT) => true
            case _ => false
        }
    }

    public operator func !=(b: BadgeType): Bool {
        return !(this == b)
    }

    public func toString(): String {
        match (this) {
            case NONE => "none"
            case COUNT => "count"
            case DOT => "dot"
            case _ => ""
        }
    }
}


public enum BadgeAnchor {
    | LEFT
    | TOP
    | RIGHT
    | BOTTOM
    | CENTER_X
    | CENTER_Y
    public operator func ==(b: BadgeAnchor): Bool {
        match ((this, b)) {
            case (LEFT, LEFT) => true
            case (TOP, TOP) => true
            case (RIGHT, RIGHT) => true
            case (BOTTOM, BOTTOM) => true
            case (CENTER_X, CENTER_X) => true
            case (CENTER_Y, CENTER_Y) => true
            case _ => false
        }
    }

    public operator func !=(b: BadgeAnchor): Bool {
        return !(this == b)
    }
}
