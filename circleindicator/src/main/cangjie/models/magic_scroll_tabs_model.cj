/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

import ohos.state_manage.*
import ohos.state_macro_manage.*

public enum TitleMode {
    | DEFAULT
    | COLOR_FLIP
    | COLOR_GRADIENT
    | CLIP
    public func toNum(): Int64 {
        match (this) {
        	case DEFAULT => 0
        	case COLOR_FLIP => 1
        	case COLOR_GRADIENT => 2
        	case CLIP => 3
        	case _ => -1

        }
    }
    public operator func ==(b: TitleMode): Bool {
        match ((this, b)) {
            case (DEFAULT, DEFAULT) => true
            case (COLOR_FLIP, COLOR_FLIP) => true
            case (COLOR_GRADIENT, COLOR_GRADIENT) => true
            case (CLIP, CLIP) => true
            case _ => false
        }
    }

    public operator func !=(b: TitleMode): Bool {
        return !(this == b)
    }
}

public enum TabCursorType {
    | NONE
    | LINE
    | BEZIER
    | WRAP
    | TRIANGLE
    public func toNum(): Int64 {
        match (this) {
        	case NONE => 0
        	case LINE => 1
        	case BEZIER => 2
        	case WRAP => 3
        	case TRIANGLE => 4
        	case _ => -1

        }
    }

    public operator func ==(b: TabCursorType): Bool {
        match ((this, b)) {
            case (NONE, NONE) => true
            case (LINE, LINE) => true
            case (BEZIER, BEZIER) => true
            case (WRAP, WRAP) => true
            case (TRIANGLE, TRIANGLE) => true
            case _ => false
        }
    }

    public operator func !=(b: TabCursorType): Bool {
        return !(this == b)
    }
}

public enum DividerWidthMode {
    | MODE_MATCH_EDGE
    | MODE_WRAP_CONTENT
    | MODE_EXACTLY

    public func toNum(): Int64 {
        match (this) {
        	case MODE_MATCH_EDGE => 0
        	case MODE_WRAP_CONTENT => 1
        	case MODE_EXACTLY => 2
        	case _ => -1
        }
    }

    public operator func ==(b: DividerWidthMode): Bool {
        match ((this, b)) {
            case (MODE_MATCH_EDGE, MODE_MATCH_EDGE) => true
            case (MODE_WRAP_CONTENT, MODE_WRAP_CONTENT) => true
            case (MODE_EXACTLY, MODE_EXACTLY) => true
            case _ => false
        }
    }

    public operator func !=(b: DividerWidthMode): Bool {
        return !(this == b)
    }

}

class Constants {
    public static let DEFAULT_HEIGHT: Float64 = 40.0
    public static let DEFAULT_TEXT_SIZE: Float64 = 16.0
    public static let DEFAULT_INTERVAL: Float64 = 10.0
    public static let DEFAULT_TEXT_HOR_PADDING: Float64 = 8.0
    public static let DEFAULT_TEXT_VER_PADDING: Float64 = 6.0
    public static let DEFAULT_ROUND_RADIUS: Float64 = 30.0
    public static let DEFAULT_DIVIDER_WIDTH: Float64 = 10.0
    public static let DEFAULT_TRIANGLE_HEIGHT: Float64 = 5.0
    public static let DEFAULT_TRIANGLE_WIDTH: Float64 = 10.0
    public static let DEFAULT_VIEW_WIDTH: Float64 = 480.0
    public static let DEFAULT_MAX_NUM: Int64 = 9999
    public static let DEFAULT_SCROLL_PIVOT_X: Float64 = 0.5
    public static let DEFAULT_Y_OFFSET: Float64 = 1.0
    public static let DEFAULT_MAX_CIRCLE_RADIUS: Float64 = 6.0
    public static let DEFAULT_MIN_CIRCLE_RADIUS: Float64 = 4.0
    public static let DEFAULT_STROKE_WIDTH: Float64 = 0.0
    public static let DEFAULT_LEFT_PADDING: Float64 = 0.0
    public static let DEFAULT_RIGHT_PADDING: Float64 = 0.0
    public static let DEFAULT_TEXT_COLOR: Color = Color(0xaaaaaa)
    public static let DEFAULT_SELECTED_TEXT_COLOR: Color = Color(0xff0000)
    public static let DEFAULT_INDICATOR_COLORS: Array<Color> = [Color(0xffffff)]
}

@Observed
public class MagicScrollTabsModel {
    @Publish
    var backgroundColor: Color = Color(0xfcfcfc)
    @Publish
    var width: Float64 = 300.0
    @Publish
    var height: Float64 = 40.0
    @Publish
    var titles: Array<String> = []
    @Publish
    var textSize: Float64 = Constants.DEFAULT_TEXT_SIZE
    @Publish
    var textColor: Color = Constants.DEFAULT_TEXT_COLOR
    @Publish
    var selectedTextColor: Color  = Constants.DEFAULT_SELECTED_TEXT_COLOR

     // 元素间隔
    @Publish
    var interval: Float64 = Constants.DEFAULT_INTERVAL

    // 指示对应tabs宽度
    @Publish
    var viewWidth: Float64 = Constants.DEFAULT_VIEW_WIDTH

     // 文字边距
    @Publish
    var textHorPadding: Float64 = Constants.DEFAULT_TEXT_HOR_PADDING
    @Publish
    var textVerPadding: Float64 = Constants.DEFAULT_TEXT_VER_PADDING
    @Publish
    var clickListener: (index: Int64) -> Unit = { index: Int64 => }

    // 动画掠过
    @Publish
    var skimOver: Bool = true
    @Publish
    var clickChange: Bool = false

    // 滑动偏移
    @Publish
    var leftPadding: Float64 = Constants.DEFAULT_LEFT_PADDING
    @Publish
    var rightPadding: Float64 = Constants.DEFAULT_RIGHT_PADDING
    @Publish
    var scrollPivotX: Float64 = Constants.DEFAULT_SCROLL_PIVOT_X

    // 自动布局与首行固定
    @Publish
    var adjustMode: Bool = false
    @Publish
    var pinnedTabView: Bool = false
    @Publish
    var pinnedTabBgColor: Color = Color(0xff0000)
    @Publish
    var num: Int64 = Constants.DEFAULT_MAX_NUM

    // 选中背景修改
    @Publish
    var fillColor: Color = Color.WHITE
    @Publish
    var roundRadius: Float64 = Constants.DEFAULT_ROUND_RADIUS

    // 选中字体大小修改
    @Publish
    var selectedTextSize: Float64 = 0.0

    // 指示器是否处于上层
    @Publish
    var indicatorOnTop: Bool = false

    // 线条指示器设置
    // 线条高度
    @Publish
    var strokeWidth: Float64 = Constants.DEFAULT_STROKE_WIDTH
    @Publish
    var strokeColor: Color= Color.WHITE
    @Publish
    var lineRound: Bool = true

    // 线条宽度
    @Publish
    var dividerWidth: Float64 = Constants.DEFAULT_DIVIDER_WIDTH
    @Publish
    var dividerWidthMode: DividerWidthMode = DividerWidthMode.MODE_MATCH_EDGE
    // 线条指示器位置偏移，正数为下方，负数为上方，值为偏移比例
    @Publish
    var yOffset: Float64 = Constants.DEFAULT_Y_OFFSET
    // 适应布局
    @Publish
    var textModel: TextModel = TextModel()

    // 字体动画
    @Publish
    var titleMode: TitleMode = TitleMode.DEFAULT

    // 指示器类型
    @Publish
    var cursorType: TabCursorType = TabCursorType.NONE

    // 贝塞尔指示器
    @Publish
    var maxCircleRadius: Float64 = Constants.DEFAULT_MAX_CIRCLE_RADIUS
    @Publish
    var minCircleRadius: Float64 = Constants.DEFAULT_MIN_CIRCLE_RADIUS
    @Publish
    var indicatorColors: Array<Color> = Constants.DEFAULT_INDICATOR_COLORS

    // 三角指示器
    @Publish
    var triangleHeight: Float64 = Constants.DEFAULT_TRIANGLE_HEIGHT
    @Publish
    var triangleWidth: Float64 = Constants.DEFAULT_TRIANGLE_WIDTH
    // 三角指示器反向
    @Publish
    var reverse: Bool = false
    // 指示器宽度动画
    @Publish
    var leftCurve: ?Curve = Option<Curve>.None
    @Publish
    var rightCurve: ?Curve = Option<Curve>.None
    @Publish
    var followTouch: Bool = true
    @Publish
    var enablePivotScroll: Bool = true
    @Publish
    var smoothScroll: Bool = true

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

    public func setController(controller: TabsController): MagicScrollTabsModel {
        this.tabsController = controller
        return this
    }

    public func setFollowTouch(followTouch: Bool): MagicScrollTabsModel {
        this.followTouch = followTouch
        return this
    }

    public func isFollowTouch(): Bool {
        return followTouch
    }

    public func setSmoothScroll(smoothScroll: Bool): MagicScrollTabsModel {
        this.smoothScroll = smoothScroll
        return this
    }

    public func isSmoothScroll(): Bool {
        return smoothScroll
    }

    public func setEnablePivotScroll(enablePivotScroll: Bool): MagicScrollTabsModel {
        this.enablePivotScroll = enablePivotScroll
        return this
    }

    public func isEnablePivotScroll(): Bool {
        return enablePivotScroll
    }

    public func setLeftCurve(leftCurve: Curve): MagicScrollTabsModel {
        this.leftCurve = leftCurve
        return this
    }

    public func getLeftCurve(): ?Curve {
        return leftCurve
    }

    public func setLeftPadding(leftPadding: Float64): MagicScrollTabsModel {
        this.leftPadding = leftPadding
        return this
    }

    public func getLeftPadding(): Float64 {
        return leftPadding
    }

    public func setRightPadding(rightPadding: Float64): MagicScrollTabsModel {
        this.rightPadding = rightPadding
        return this
    }

    public func getRightPadding(): Float64 {
        return rightPadding
    }

    public func setLineRound(lineRound: Bool): MagicScrollTabsModel {
        this.lineRound = lineRound
        return this
    }

    public func isLineRound(): Bool {
        return lineRound
    }

    public func setRightCurve(rightCurve: Curve): MagicScrollTabsModel {
        this.rightCurve = rightCurve
        return this
    }

    public func getRightCurve(): ?Curve {
        return rightCurve
    }

    public func setRoundRadius(roundRadius: Float64): MagicScrollTabsModel {
        this.roundRadius = roundRadius
        return this
    }

    public func getRoundRadius(): Float64 {
        return roundRadius
    }

    public func setTriangleHeight(triangleHeight: Float64): MagicScrollTabsModel {
        this.triangleHeight = triangleHeight
        return this
    }

    public func getTriangleHeight(): Float64 {
        return triangleHeight
    }

    public func setTriangleWidth(triangleWidth: Float64): MagicScrollTabsModel {
        this.triangleWidth = triangleWidth
        return this
    }

    public func getTriangleWidth(): Float64 {
        return triangleWidth
    }

    public func setCursorType(cursorType: TabCursorType): MagicScrollTabsModel {
        this.cursorType = cursorType
        return this
    }

    public func getCursorType(): TabCursorType {
        return cursorType
    }

    public func setIndicatorColors(indicatorColors: Array<Color>): MagicScrollTabsModel {
        this.indicatorColors = indicatorColors
        return this
    }

    public func getIndicatorColors(): Array<Color> {
        return indicatorColors
    }

    public func setIndicatorOnTop(indicatorOnTop: Bool): MagicScrollTabsModel {
        this.indicatorOnTop = indicatorOnTop
        return this
    }

    public func isIndicatorOnTop(): Bool {
        return indicatorOnTop
    }

    public func setReverse(reverse: Bool): MagicScrollTabsModel {
        this.reverse = reverse
        return this
    }

    public func isReverse(): Bool {
        return reverse
    }

    public func setClickChange(clickChange: Bool): MagicScrollTabsModel {
        this.clickChange = clickChange
        return this
    }

    public func isClickChange(): Bool {
        return clickChange
    }

    public func setHorizontalPadding(textHorPadding: Float64): MagicScrollTabsModel {
        this.textHorPadding = textHorPadding
        return this
    }

    public func getHorizontalPadding(): Float64 {
        return textHorPadding
    }

    public func setVerticalPadding(textVerPadding: Float64): MagicScrollTabsModel {
        this.textVerPadding = textVerPadding
        return this
    }

    public func getVerticalPadding(): Float64 {
        return textVerPadding
    }

    public func setMaxCircleRadius(maxCircleRadius: Float64): MagicScrollTabsModel {
        this.maxCircleRadius = maxCircleRadius
        setDividerWidth(maxCircleRadius).setDividerWidthMode(DividerWidthMode.MODE_EXACTLY)
        return this
    }

    public func getMaxCircleRadius(): Float64 {
        return maxCircleRadius
    }

    public func setMinCircleRadius(minCircleRadius: Float64): MagicScrollTabsModel {
        this.minCircleRadius = minCircleRadius
        return this
    }

    public func getMinCircleRadius(): Float64 {
        return minCircleRadius
    }

    public func setSkimOver(skimOver: Bool): MagicScrollTabsModel {
        this.skimOver = skimOver
        return this
    }

    public func isSkimOver(): Bool {
        return skimOver
    }

    public func setClickListener(clickListener: (index: Int64) -> Unit): MagicScrollTabsModel {
        this.clickListener = clickListener
        return this
    }

    public func getClickListener(): (index: Int64) -> Unit {
        return clickListener
    }

    public func setTitleMode(titleMode: TitleMode): MagicScrollTabsModel {
        this.titleMode = titleMode
        return this
    }

    public func getTitleMode(): TitleMode {
        return titleMode
    }

    public func setAdjustMode(adjustMode: Bool): MagicScrollTabsModel {
        this.adjustMode = adjustMode
        return this
    }

    public func isAdjustMode(): Bool {
        return adjustMode
    }

    public func setViewWidth(viewWidth: Float64): MagicScrollTabsModel {
        if(viewWidth == 0.0) {
            this.viewWidth = Constants.DEFAULT_VIEW_WIDTH
        } else {
            this.viewWidth = viewWidth
        }
        return this
    }

    public func getViewWidth(): Float64 {
        return viewWidth
    }

    public func setScrollPivotX(scrollPivotX: Float64): MagicScrollTabsModel {
        this.scrollPivotX = scrollPivotX
        return this
    }

    public func getScrollPivotX(): Float64 {
        return scrollPivotX
    }

    public func setInterval(interval: Float64): MagicScrollTabsModel {
        this.interval = interval
        return this
    }

    public func getInterval(): Float64 {
        return interval
    }

    public func setUnselectedTextSize(textSize: Float64): MagicScrollTabsModel {
        this.textSize = textSize
        return this
    }

    public func getUnselectedTextSize(): Float64 {
        return textSize
    }

    public func setSelectedTextSize(selectedTextSize: Float64): MagicScrollTabsModel {
        this.selectedTextSize = selectedTextSize
        return this
    }

    public func getSelectedTextSize(): Float64 {
        return selectedTextSize
    }

    public func setFillColor(fillColor: Color): MagicScrollTabsModel {
        this.fillColor = fillColor
        return this
    }

    public func getFillColor(): Color {
        return fillColor
    }

    public func setUnselectedTextColor(textColor: Color): MagicScrollTabsModel {
        this.textColor = textColor
        return this
    }

    public func getUnselectedTextColor(): Color {
        return textColor
    }

    public func setSelectedTextColor(selectedTextColor: Color): MagicScrollTabsModel {
        this.selectedTextColor = selectedTextColor
        return this
    }

    public func getSelectedTextColor(): Color {
        return selectedTextColor
    }

    public func setPinnedTabBgColor(pinnedTabBgColor: Color): MagicScrollTabsModel {
        this.pinnedTabBgColor = pinnedTabBgColor
        return this
    }

    public func getPinnedTabBgColor(): Color {
        return pinnedTabBgColor
    }

    public func setPinnedTabView(pinnedTabView: Bool): MagicScrollTabsModel {
        this.pinnedTabView = pinnedTabView
        return this
    }

    public func isPinnedTabView(): Bool {
        return pinnedTabView
    }

    public func setStrokeWidth(strokeWidth: Float64): MagicScrollTabsModel {
        this.strokeWidth = strokeWidth
        return this
    }

    public func getStrokeWidth(): Float64 {
        return strokeWidth
    }

    public func setStrokeColor(strokeColor: Color): MagicScrollTabsModel {
        this.strokeColor = strokeColor
        return this
    }

    public func getStrokeColor(): Color {
        return strokeColor
    }

    public func setYOffset(yOffset: Float64): MagicScrollTabsModel {
        this.yOffset = yOffset
        return this
    }

    public func getYOffset(): Float64 {
        return yOffset
    }

    public func setDividerWidth(dividerWidth: Float64): MagicScrollTabsModel {
        this.dividerWidth = dividerWidth
        return this
    }

    public func getDividerWidth(): Float64 {
        return dividerWidth
    }

    public func setDividerWidthMode(dividerWidthMode: DividerWidthMode): MagicScrollTabsModel {
        this.dividerWidthMode = dividerWidthMode
        return this
    }

    public func getDividerWidthMode(): DividerWidthMode {
        return dividerWidthMode
    }

    public func setMaxNum(num: Int64): MagicScrollTabsModel {
        this.num = num
        return this
    }

    public func getMaxNum(): Int64 {
        return num
    }

    public func setTitles(titles: Array<String>): MagicScrollTabsModel {
        this.titles = titles
        return this
    }

    public func getTitles(): Array<String> {
        return titles
    }

    public func getTextModel(): TextModel {
        return this.textModel
    }


    //--------------------
    public func setHeight(height: Float64): MagicScrollTabsModel {
        this.height = height
        return this
    }

    public func getHeight(): Float64 {
        return this.height
    }

    public func setWidth(width: Float64): MagicScrollTabsModel {
        this.width = width
        return this
    }

    public func getWidth(): Float64 {
        return this.width
    }

    public func setBackgroundColor(backgroundColor: Color): MagicScrollTabsModel {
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

    public func setChangeListener(callback: (index: Int64) -> Unit): MagicScrollTabsModel {
        this.changeListener = callback
        return this
    }

    public func getChangeListener(): ?(index: Int64) -> Unit {
        return this.changeListener
    }

    //--------------------------------------------------------

}

