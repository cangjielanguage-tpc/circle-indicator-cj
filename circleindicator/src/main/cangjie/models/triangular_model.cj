/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

import ohos.state_manage.*
import ohos.state_macro_manage.*

@Observed
public class TriangularModel {

    @Publish
    var width: Float64 = 480.0
    @Publish
    var height: Float64 = 18.0
    @Publish
    var backgroundColor: Color = Color(0x00ffffff)
    @Publish
    var mLineHeight: Float64 = 10.0
    @Publish
    var mTriangleWidth: Float64 = 12.0
    @Publish
    var mTriangleHeight: Float64 = 27.0
    @Publish
    var mLineColor: Color = Color(0x00ffffff)
    @Publish
    var mReverse: Bool = false
    @Publish
    public var mStartInterpolator: ?ICurve = Option<ICurve>.None

    //--------------------------------------------------
    var tabsController: ?TabsController = Option<TabsController>.None

    private var onPageTouch: (event: TouchEvent, currentIndicator: Int64) -> Unit = {
        event: TouchEvent, currentIndicator: Int64 =>
    }

    // 事件回调
    private var changeListener: ?(index: Int64) -> Unit = None

    public func setController(controller: ?TabsController): TriangularModel {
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
    public func setHeight(height: Float64): TriangularModel {
        this.height = height
        return this
    }

    public func getHeight(): Float64 {
        return this.height
    }

    public func setWidth(width: Float64): TriangularModel {
        this.width = width
        return this
    }

    public func getWidth(): Float64 {
        return this.width
    }

    public func setBackgroundColor(backgroundColor: Color): TriangularModel {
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

    public func setChangeListener(callback: (index: Int64) -> Unit): TriangularModel {
        this.changeListener = callback
        return this
    }

    public func getChangeListener(): ?(index: Int64) -> Unit {
        return this.changeListener
    }

    //--------------------------------------------------------

    public func getLineHeight(): Float64 {
        return mLineHeight
    }

    public func setLineHeight(lineHeight: Float64): TriangularModel {
        this.mLineHeight = lineHeight
        return this
    }

    public func getLineColor(): Color {
        return mLineColor
    }

    public func setLineColor(lineColor: Color): TriangularModel {
        this.mLineColor = lineColor
        return this
    }

    public func getTriangleHeight(): Float64 {
        return mTriangleHeight
    }

    public func setTriangleHeight(triangleHeight: Float64): TriangularModel {
        this.mTriangleHeight = triangleHeight
        return this
    }

    public func getTriangleWidth(): Float64 {
        return mTriangleWidth
    }

    public func setTriangleWidth(triangleWidth: Float64): TriangularModel {
        this.mTriangleWidth = triangleWidth
        return this
    }

    public func getReverse(): Bool {
        return mReverse
    }

    public func setReverse(reverse: Bool): TriangularModel {
        this.mReverse = reverse
        return this
    }

    public func getInterpolator(): ?ICurve {
        return mStartInterpolator
    }

    public func setInterpolator(startInterpolator: ICurve): TriangularModel {
        this.mStartInterpolator = startInterpolator
        return this
    }

}
