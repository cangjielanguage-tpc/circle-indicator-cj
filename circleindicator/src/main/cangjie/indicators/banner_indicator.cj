/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.indicators

import ohos.state_macro_manage.*

const FLING_INTERVAL: Int64 = 30
const FLING_DURATION: Int64 = 200

@Component
public class BannerIndicator {
    //指示器数量
    @Link
    var count: Int32 = 0
    @State
    var model: BannerModel = BannerModel(Option<SwiperController>.None)

    @State
    var direction: Int32 = 0

    //指示器偏移量
    @State
    var indicatorOffset: Float64 = 0.0

    // fling过程中，计算游标位移所用，与Swiper的index变化不一定完全同步
    @Link
    @Watch[onIndexChange]
    var flingIndex: Int32 = 0
    func onIndexChange() {
        this.flingTimeoutId.cancel()
        this.indicatorOffset = 0.0
    }
    var flingTimeoutId: Timer = Timer.once(Duration.millisecond, {=>})
    // fade效果相关
    var fadeTimeoutId: Timer = Timer.once(Duration.millisecond, {=>})
    // autoPlay相关
    var playIntervalId: Timer = Timer.once(Duration.millisecond, {=>})

    @State
    var indicatorOpacity: Float64 = 1.0
    var startX: Float64 = 0.0
    var lastX: Float64 = 0.0

    protected override func aboutToAppear() {
        this.model.setOnPageTouchListener({
            event: TouchEvent, currentIndex: Int32 => this.onIndicatorTouch(event, currentIndex);
        })
        this.model.setNotifyPlayListener({
            status: Bool => this.autoPlay(status);
        })
        this.model.setNotifyFadesListener({
            fades: Bool => this.onFadesChange(fades);
        })
        if (this.model.isAutoPlay()) {
            this.startPlay()
        } else if (this.model.isFades()) {
            Timer.once(Duration.millisecond * 20, { =>
                this.indicatorOpacity = 0.0
            })
        }
    }
    protected override func aboutToDisappear() {
        this.fadeTimeoutId.cancel()
        this.playIntervalId.cancel()
        this.flingTimeoutId.cancel()
    }

    func onIndicatorTouch(event: TouchEvent, currentIndex: Int32) {
        Hilog.error(0,"","1---${currentIndex}")
        this.fadeTimeoutId.cancel()
        this.playIntervalId.cancel()
        this.flingTimeoutId.cancel()

        match (event.eventType) {
            case TouchType.Down =>
                this.indicatorOpacity = 1.0
                this.startX = (event.changedTouches[0].screenX)
                this.lastX = this.startX

            case TouchType.Move =>
                this.lastX = (event.changedTouches[0].screenX)
                this.indicatorOffset = (this.startX - this.lastX) / this.model.getWidth()
            case TouchType.Up =>
                this.lastX = (event.changedTouches[0].screenX)
                this.indicatorOffset = (this.startX - this.lastX) / this.model.getWidth()
                this.direction = 0
                if (abs(this.lastX - this.startX) > this.model.getWidth() / 2.0) {
                    if (this.lastX - this.startX < 0.0) {
                        this.direction = 1
                    } else {
                        this.direction = -1
                    }
                } else {
                    this.direction = 0
                }

                this.flingTimeoutId.cancel()
                Timer.once(Duration.millisecond * FLING_INTERVAL, { =>
                    this.refreshOffsetForFling(this.flingIndex, this.indicatorOffset, this.direction, abs(Float64(this.direction) - this.indicatorOffset) / (Float64(FLING_DURATION) / Float64(FLING_INTERVAL)))

                })
                this.fadeTimeoutId.cancel()
                if (this.model.isAutoPlay()) {
                    this.startPlay()
                } else if (this.model.isFades()) {
                    this.fadeTimeoutId = Timer.once(Duration.millisecond * (this.model.getFadeDelay() +  FLING_DURATION),{ =>
                        this.doFade()
                    })
                }

             case _ =>()

        }
    }



    /**
     * flingIndex: 当前下标
     * offset: 当前offset
     * this.direction: 动画滑动方向 1: 滑到下一页 -1: 滑到上一页 0: 滑回当前页
     * offsetPerFrame: 每次更新的offset变化值
     */
    func refreshOffsetForFling(flingIndexx: Int32, offset: Float64, directions: Int32, offsetPerFrame: Float64): Unit {

        if (directions == 0) {
            if (abs(offset) <= offsetPerFrame) {
                this.indicatorOffset = 0.0
            } else {
                this.indicatorOffset = (abs(offset) - offsetPerFrame) * Float64(Float64.sign(offset))
                this.flingTimeoutId.cancel()
                this.flingTimeoutId = Timer.once(Duration.millisecond * FLING_INTERVAL, { =>
                  this.refreshOffsetForFling(flingIndexx, this.indicatorOffset, directions, offsetPerFrame)
                })
            }
        } else if (directions == 1) { //显示下一页 说明往左滑动 offset 为正
            if (offset >= 1.0 - offsetPerFrame) {
                this.flingIndex = Int32(((flingIndexx + directions) % this.count + this.count) % this.count)
                this.indicatorOffset = 0.0

            } else {
                this.indicatorOffset += offsetPerFrame
                this.flingTimeoutId.cancel()
                this.flingTimeoutId = Timer.once(Duration.millisecond * FLING_INTERVAL, { =>
                  this.refreshOffsetForFling(flingIndexx, this.indicatorOffset, directions, offsetPerFrame)
                })
            }

        } else if (directions == -1) { //显示上一页 说明往右滑动 offset 为负
            if (offset <= -(1.0 - offsetPerFrame)) {
                this.flingIndex =Int32( ((flingIndexx + directions) % this.count + this.count) % this.count)
                this.indicatorOffset = 0.0

            } else {
                this.indicatorOffset -= offsetPerFrame
                this.flingTimeoutId.cancel()
                this.flingTimeoutId = Timer.once(Duration.millisecond * FLING_INTERVAL,{ =>
                  this.refreshOffsetForFling(flingIndexx, this.indicatorOffset, directions, offsetPerFrame)
                })
            }

        }

    }

    func doFade(): Unit {
        if (this.model.isFades()) {
            this.indicatorOpacity = max(0.0, this.indicatorOpacity - (Float64(FLING_INTERVAL) / Float64(this.model.getFadeLength())))
            if (this.indicatorOpacity != 0.0) {
                this.fadeTimeoutId = Timer.once(Duration.millisecond * FLING_INTERVAL,{ =>
                    this.doFade()
                })
            }
        } else {
            this.indicatorOpacity = 1.0
        }
    }

    func autoPlay(status: Bool) {
        if (status) {
            this.startPlay()
        } else {
            this.stopPlay()
        }
    }

    func startPlay() {
        this.playIntervalId.cancel()
        this.fadeTimeoutId.cancel()
        this.indicatorOpacity = 1.0
        this.playIntervalId = Timer.repeat(Duration.millisecond * this.model.getAutoPlayTime(),Duration.millisecond * this.model.getAutoPlayTime(),{ =>
            if(let Some(swipeController) <- this.model.getSwiperController()) {
                swipeController.showNext()
                this.refreshOffsetForFling(this.flingIndex, 0.0, 1, Float64(FLING_INTERVAL) / Float64(FLING_DURATION))
            }

        })
    }

    func stopPlay() {
        this.playIntervalId.cancel()
    }

    func onFadesChange(fades: Bool) {
        this.fadeTimeoutId.cancel()
        if (fades) {
            this.fadeTimeoutId = Timer.once(Duration.millisecond * this.model.getFadeDelay(),{ =>
                this.doFade()
            })
        } else {
            this.indicatorOpacity = 1.0
        }
    }

    func build() {
        Stack(Alignment.TopStart) {
            if(this.count != 0) {
                Rect()
                .height(100.percent)
                .width(if(this.count == 1) {
                    100.percent
                }else if(this.count == 0 || this.count < 0){
                    0.percent
                } else {
                    Float64(100 / this.count).percent
                })
                .fill(this.model.getColor())
                .opacity(this.indicatorOpacity)
                .translateX(
                    if (((Float64(this.flingIndex) + this.indicatorOffset) < 0.0)) {
                        ((Float64(this.flingIndex) + this.indicatorOffset) / Float64(this.count) + 1.0) * this.model.getWidth()
                    } else if(((Float64(this.flingIndex) + this.indicatorOffset) > (Float64(this.count) - 1.0))) {
                        ((Float64(this.flingIndex) + this.indicatorOffset) / Float64(this.count) - 1.0) * this.model.getWidth()
                    } else {
                        ((Float64(this.flingIndex) + this.indicatorOffset) / Float64(this.count)) * this.model.getWidth()
                    }
                )
            } else {

            }

        }
        .width(this.model.getWidth())
        .height(this.model.getHeight())
    }
}
