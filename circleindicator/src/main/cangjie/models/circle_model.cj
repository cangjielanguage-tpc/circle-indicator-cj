/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

import ohos.state_manage.*
import ohos.state_macro_manage.*

@Observed
public class CircleModel {

    static let DEFAULT_WIDTH: Float64 = 230.0

    static let DEFAULT_HEIGHT: Float64 = 50.0

    static let DEFAULT_STROKE_WIDTH: Float64 = 9.0

    static let DEFAULT_RADIUS: Float64 = 10.0

    static let DEFAULT_ITEM_WIDTH: Float64 = 15.0

    static let DEFAULT_ITEM_HEIGHT: Float64 = 10.0

    static let DEFAULT_MARGIN: Float64 = 5.0

    static let DEFAULT_RECTANGLE_RADIUS: Float64 = 20.0
    @Publish
    var width: Float64 = DEFAULT_WIDTH
    @Publish
    var height: Float64 = DEFAULT_HEIGHT
    @Publish
    var backgroundColor: Color = Color(0x888888)
    @Publish
    var snap: Bool = false
    @Publish
    var fillColor: Color = Color(0x666666)
    @Publish
    var rectangle: Bool = false
    @Publish
    var strokeWidth: Float64 = DEFAULT_STROKE_WIDTH
    @Publish
    var radius: Float64 = DEFAULT_RADIUS
    @Publish
    var itemWidth: Float64 = DEFAULT_ITEM_WIDTH
    @Publish
    var itemHeight: Float64 = DEFAULT_ITEM_HEIGHT
    @Publish
    var borderlines: Bool = false
    @Publish
    var backgroundGradient: Bool = false
    @Publish
    var scale: Bool = false
    @Publish
    var rotate: Bool = false

    @Publish
    var unselectedColor: Color = Color(0xeeeeee)
    @Publish
    var strokeColor: Color = Color(0x4c4a4c)
    @Publish
    var margin: Float64 = DEFAULT_MARGIN
    @Publish
    var orientation: Orientation = Orientation.HORIZONTAL
    @Publish
    var centered: Bool = true
    @Publish
    var rectangleRadius: Float64 = DEFAULT_RECTANGLE_RADIUS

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

    public func setController(controller: ?TabsController): CircleModel {
        this.tabsController = controller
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
    public func setHeight(height: Float64): CircleModel {
        this.height = height
        return this
    }

    public func getHeight(): Float64 {
        return this.height
    }

    public func setWidth(width: Float64): CircleModel {
        let displayClass: Display = getDefaultDisplaySync()
        let maxWidth = px2vp(LengthType.px(Float64(displayClass.width))).getOrThrow().value
        if(width <= 0.0 || width >= maxWidth) {
            this.width = maxWidth
        } else {
            this.width = width
        }

        return this
    }

    public func getWidth(): Float64 {
        return this.width
    }

    public func setBackgroundColor(backgroundColor: Color): CircleModel {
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

    public func setChangeListener(callback: (index: Int64) -> Unit): CircleModel {
        this.changeListener = callback
        return this
    }

    public func getChangeListener(): ?(index: Int64) -> Unit {
        return this.changeListener
    }

    //--------------------------------------------------------

    public func setRectangleRadius(rectangleRadius: Float64): CircleModel {
        this.rectangleRadius = rectangleRadius
        return this
    }

    public func getRectangleRadius(): Float64 {
        return rectangleRadius
    }

    public func setFillColor(fillColor: Color): CircleModel {
        this.fillColor = fillColor
        return this
    }

    public func getFillColor(): Color {
        return fillColor
    }

    public func setCentered(centered: Bool): CircleModel {
        this.centered = centered
        return this
    }

    public func isCentered(): Bool {
        return centered
    }

    public func setOrientation(orientation: Orientation): CircleModel {
        this.orientation = orientation
        return this
    }

    public func getOrientation(): Orientation {
        return orientation
    }

    public func setUnselectedColor(unselectedColor: Color): CircleModel {
        this.unselectedColor = unselectedColor
        return this
    }

    public func getUnselectedColor(): Color {
        return unselectedColor
    }

    public func setSnap(snap: Bool): CircleModel {
        this.snap = snap
        return this
    }

    public func isSnap(): Bool {
        return snap
    }

    public func setRadius(radius: Float64): CircleModel {
        let maxRadius: Float64 = 20.0
        if(radius <= 0.0) {
            this.radius = DEFAULT_RADIUS
        } else if(radius >= maxRadius) {
            this.radius = maxRadius
        }else {
           this.radius = radius
        }

        return this
    }

    public func getRadius(): Float64 {
        return radius
    }

    public func setStrokeWidth(strokeWidth: Float64): CircleModel {
        this.strokeWidth = strokeWidth
        return this
    }

    public func getStrokeWidth(): Float64 {
        return strokeWidth
    }

    public func setStrokeColor(strokeColor: Color): CircleModel {
        this.strokeColor = strokeColor
        return this
    }

    public func getStrokeColor(): Color {
        return strokeColor
    }

    public func setRotate(rotate: Bool): CircleModel {
        this.rotate = rotate
        return this
    }

    public func isRotate(): Bool {
        return rotate
    }

    public func setScale(scale: Bool): CircleModel {
        this.scale = scale
        return this
    }

    public func isScale(): Bool {
        return scale
    }

    public func setBackgroundGradient(backgroundGradient: Bool): CircleModel {
        this.backgroundGradient = backgroundGradient
        return this
    }

    public func isBackgroundGradient(): Bool {
        return this.backgroundGradient
    }

    public func setBorderLines(borderlines: Bool): CircleModel {
        this.borderlines = borderlines
        return this
    }

    public func isBorderLines(): Bool {
        return borderlines
    }

    public func setMargin(margin: Float64): CircleModel {
        this.margin = margin
        return this
    }

    public func getMargin(): Float64 {
        return margin
    }

    public func setItemWidth(itemWidth: Float64): CircleModel {
        this.itemWidth = itemWidth
        return this
    }

    public func getItemWidth(): Float64 {
        return itemWidth
    }

    public func setItemHeight(itemHeight: Float64): CircleModel {
        this.itemHeight = itemHeight
        return this
    }

    public func getItemHeight(): Float64 {
        return itemHeight
    }

    public func setRectangle(rectangle: Bool): CircleModel {
        this.rectangle = rectangle
        return this
    }

    public func isRectangle(): Bool {
        return rectangle
    }
}

public enum Orientation {
    | HORIZONTAL
    | VERTICAL

    public operator func ==(b: Orientation): Bool {
        match ((this, b)) {
            case (HORIZONTAL, HORIZONTAL) => true
            case (VERTICAL, VERTICAL) => true
            case _ => false
        }
    }

    public operator func !=(b: Orientation): Bool {
        return !(this == b)
    }
}
