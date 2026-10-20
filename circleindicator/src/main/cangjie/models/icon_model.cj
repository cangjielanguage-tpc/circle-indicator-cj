/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

import ohos.state_macro_manage.*
import ohos.state_manage.*

@Observed
public class IconItem {
    @Publish
    public var normal: ?AppResource = Option<AppResource>.None
    @Publish
    public var selected: ?AppResource = Option<AppResource>.None
    @Publish
    public var index: Int64 = 0
}

@Observed
public class IconModel {
    private static let DEFAULT_HEIGHT: Float64 = 70.0
    private static let DEFAULT_SIZE: Float64 = 40.0
    private static let DEFAULT_MARGIN: Float64 = 5.0
    private static let DEFAULT_WIDTH: Float64 = 230.0

    @Publish
    var width: Float64 = DEFAULT_WIDTH
    @Publish
    private var size: Float64 = DEFAULT_SIZE
    @Publish
    protected var height: Float64 = DEFAULT_HEIGHT
    @Publish
    private var margin: Float64 = DEFAULT_MARGIN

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

    public func setController(tabsController: ?TabsController): IconModel {
        this.tabsController = tabsController
        return this
    }

    //--------------------
    public func setHeight(height: Float64): IconModel {
        this.height = height
        return this
    }

    public func getHeight(): Float64 {
        return this.height
    }

    public func setWidth(width: Float64): IconModel {
        this.width = width
        return this
    }

    public func getWidth(): Float64 {
        return this.width
    }

    public func setBackgroundColor(backgroundColor: Color): IconModel {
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

    public func setChangeListener(callback: (index: Int64) -> Unit): IconModel {
        this.changeListener = callback
        return this
    }

    public func getChangeListener(): ?(index: Int64) -> Unit {
        return this.changeListener
    }

    //--------------------------------------------------------

    public func setSize(size: Float64): IconModel {
        this.size = size
        return this
    }

    public func getSize(): Float64 {
        return this.size
    }

    public func setMargin(margin: Float64): IconModel {
        this.margin = margin
        return this
    }

    public func getMargin(): Float64 {
        return this.margin
    }

}
