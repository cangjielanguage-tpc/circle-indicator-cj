/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.indicators

import ohos.state_macro_manage.*

@Component
public class TriangularIndicator {
    @State var model: TriangularModel = TriangularModel()
    @Link @Watch[itemIndexChange] var itemIndex: Int64 = 0
    @State var count: Int64 = 0
    private var startX: Float64 = 0.0
    @State var indicatorOffset: Float64 = 0.0
    @State var mYOffset: Float64 = 0.0
    var timeoutId: ?Timer = Option<Timer>.None
    var offset: Float64 = 0.0

    func itemIndexChange(): Unit {
        if(this.timeoutId.isSome()) {
            this.timeoutId().cancel()
        }

        this.indicatorOffset = 0.0
        if (this.model.getChangeListener().isSome()) {
            this.model.getChangeListener()()(this.itemIndex)
        }
    }

    func build() {
        Stack(Alignment.Top) {
            Rect(width: this.model.getWidth(), height: this.model.getLineHeight()).fill(this.model.getLineColor())
              Polygon()
                .points(if(this.model.getReverse()) {
                         [((this.model.getWidth()) / Float64(this.count * 2) - this.model.getTriangleWidth() / 2.0, this.model.getLineHeight() - this.mYOffset),
                          ((this.model.getWidth()) / Float64(this.count * 2), this.model.getLineHeight() + this.model.getTriangleHeight() - this.mYOffset),
                          ((this.model.getWidth()) / Float64(this.count * 2) + this.model.getTriangleWidth() / 2.0, this.model.getLineHeight() - this.mYOffset)]
                    }else {
                           [((this.model.getWidth()) / Float64(this.count * 2) - this.model.getTriangleWidth() / 2.0, -this.mYOffset),
                          ((this.model.getWidth()) / Float64(this.count * 2), -this.model.getTriangleHeight() - this.mYOffset),
                          ((this.model.getWidth()) / Float64(this.count * 2) + this.model.getTriangleWidth() / 2.0, -this.mYOffset)]
                    }
                 )
                .offset(
                   x: if(this.model.getInterpolator().isSome()) {
                            this.model.getWidth() / Float64(this.count) * (Float64(this.itemIndex) - Float64(this.model.getInterpolator()().interpolate(Float32(abs(this.indicatorOffset / this.model.getWidth())))) * Float64(Float64.sign(this.indicatorOffset)))
                       } else {
                          this.model.getWidth() / Float64(this.count) * (Float64(this.itemIndex) - this.indicatorOffset / this.model.getWidth())
                       },
                    y: 0.0
                )
                .fill(this.model.getLineColor())
                .height(this.model.getHeight())
                .width(this.model.getWidth())
            }.width(100.percent).height(this.model.getHeight())
        .backgroundColor(this.model.getBackgroundColor())
    }

    protected override func aboutToAppear(): Unit {
        this.model.setOnPageTouchListener({event: TouchEvent, currentIndex: Int64 =>
            this.onIndicatorTouch(event, currentIndex)
        })
    }

    func onIndicatorTouch(event: TouchEvent, currentIndex: Int64) {
        let startX = this.startX

        match(event.eventType) {
            case TouchType.Down =>
                this.startX = event.touches[0].x
            case TouchType.Move =>
                this.offset = event.touches[0].x - startX
                if ((this.offset >= 0.0 && currentIndex > 0) || (this.offset <= 0.0 && currentIndex < this.count - 1)) {
                this.indicatorOffset = offset
                }
            case TouchType.Up =>
                Timer.once(Duration.millisecond * 750, { =>
                this.offset = 0.0
                this.indicatorOffset = offset
                })
            case _=>()
        }
    }
}