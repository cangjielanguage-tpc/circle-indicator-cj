/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.indicators

import ohos.state_macro_manage.*
import ohos.state_manage.*

const SPEED_THRESHOLD: Float64 = 30.0
const FLING_OFFSET_PER_FRAME: Float64 = 0.1

@Component
public class TitleIndicator {
    @Link var itemIndex: Int64 = 0

    @State
    var model: TitleModel = TitleModel()
    @State
    var listBounds: ObservedArray<Bounds> = ObservedArray([])
    @State
    var horizontalVpOffsets: ObservedArray<Float64> = ObservedArray<Float64>([])

    var timeoutId: Timer = Timer.once(Duration.millisecond, {=>})

    var targetIndex: Int64 = -1

    var movedDuringTouch: Bool = false

    var startX: Float64 = 0.0
    var lastX: Float64 = 0.0
    var lastX2: Float64 = 0.0

    @State
    var measurableTextModel: MeasurableTextModel = MeasurableTextModel()

    @State
    var centerOffset: Float64 = 0.0

    @State
    var centerIndex: Int64 = 0

    @State @Watch[onTitlesUpdate]
    var titles: Array<String> = []
    func onTitlesUpdate() {
        if (this.listBounds.size != this.titles.size) {
            this.listBounds = ObservedArray<Bounds>(Array<Bounds>(this.titles.size, repeat: Bounds().setBounds(0.0, 0.0, 0.0, 0.0)))
            this.horizontalVpOffsets = ObservedArray<Float64>(Array<Float64>(this.titles.size, repeat: 0.0))
        }
    }
    @State
    var originalIndex: Int64 = 0
    @State
    var nextIdx: Int64 = 0

    @State @Watch[onOriginalOffsetChange]
    var originalOffset: Float64 = 0.0
    // 为减少调用次数优化性能,只监听了 originalOffset属性, 当同时更新originalIndex与originalOffset时, 需确保originalOffset最后赋值
    func onOriginalOffsetChange() {
        let originalIdx = this.originalIndex
        let originalOff = this.originalOffset
        if (originalOff > 0.5) {
            this.centerIndex = max(0, originalIdx - 1)
            // 已经是第一页且滑动过半的话,保持第一页的滑块在最右位置
            this.centerOffset = if(originalIdx == 0) { 1.0} else { (originalOff - 1.0) * 2.0}
        } else if (originalOff < -0.5) {
            this.centerIndex = min(this.titles.size - 1, originalIdx + 1)
            // 已经是最后一页且滑动过半的话,保持最后一页的滑块在最右位置
            this.centerOffset = if(originalIdx == (this.titles.size - 1)) { -1.0} else { (originalOff + 1.0) * 2.0 }
        } else {
            this.centerIndex = originalIdx
            this.centerOffset = originalOff * 2.0
        }
        this.calcHorizontalVpOffsets(this.centerIndex, this.centerOffset)
    }


    func onIndexChange () {
        this.itemIndex = this.originalIndex
        if (this.model.getChangeListener().isSome()) {
            this.model.getChangeListener()()(this.originalIndex)
        }
    }

      // 重新计算当前滑动状态下每个Text所需的位移
    func calcHorizontalVpOffsets(centerIdx: Int64, centerOff: Float64) {
        this.horizontalVpOffsets[centerIdx] = ((this.model.getWidth() - this.listBounds[centerIdx].getRight()) / 2.0 - this.model.getClipPadding()) * centerOff

        if (centerIdx > 0) {
            if ((this.model.getWidth() - this.listBounds[centerIdx].getRight()) / 2.0 + this.horizontalVpOffsets[centerIdx] - this.model.getTitlePadding() < this.model.getClipPadding() + this.listBounds[centerIdx - 1].getRight())
            {
                this.horizontalVpOffsets[centerIdx - 1] = -this.listBounds[centerIdx].getRight() / 2.0 + this.horizontalVpOffsets[centerIdx] - this.model.getTitlePadding() - this.listBounds[centerIdx-1].getRight() / 2.0
            } else {
                this.horizontalVpOffsets[centerIdx - 1] = this.model.getClipPadding() - this.model.getWidth() / 2.0 + this.listBounds[centerIdx - 1].getRight() / 2.0
            }
            for (i in (centerIdx - 2)..=0:-1) {
                this.horizontalVpOffsets[i] = this.horizontalVpOffsets[i + 1] - (this.listBounds[i].getRight() + this.listBounds[i + 1].getRight()) / 2.0 - this.model.getTitlePadding()
            }
        }
        if (centerIdx < this.titles.size - 1) {
            if (this.listBounds[centerIdx].getRight() / 2.0 + this.horizontalVpOffsets[centerIdx] + this.model.getTitlePadding() +
            this.listBounds[centerIdx + 1].getRight() + this.model.getClipPadding() > this.model.getWidth() / 2.0)
            {
                this.horizontalVpOffsets[centerIdx + 1] = this.listBounds[centerIdx].getRight() / 2.0 + this.horizontalVpOffsets[centerIdx] + this.model.getTitlePadding() + this.listBounds[centerIdx + 1].getRight() / 2.0
            } else {
                this.horizontalVpOffsets[centerIdx + 1] = this.model.getWidth() / 2.0 - this.model.getClipPadding() - this.listBounds[centerIdx + 1].getRight() / 2.0
            }
            for (i in  (centerIdx + 2)..=(this.titles.size - 1)) {
                this.horizontalVpOffsets[i] = this.horizontalVpOffsets[i - 1] + (this.listBounds[i].getRight() + this.listBounds[i - 1].getRight()) / 2.0 + this.model.getTitlePadding()
            }
        }
    }

    // 通过定时更新index, 补全松手后indicator区域的fling动画
    func refreshOffsetForFling(originalIdx: Int64, originalOff: Float64, nextIndex: Int64): Unit {
        if (nextIndex == originalIdx) {
            if (abs(originalOff) <= FLING_OFFSET_PER_FRAME) {
                this.originalOffset = 0.0
            } else {
                this.originalOffset = (abs(this.originalOffset) - FLING_OFFSET_PER_FRAME) * Float64(Float64.sign(this.originalOffset))
                this.timeoutId.cancel()
                this.timeoutId = Timer.once(Duration.millisecond * FLING_INTERVAL, { =>
                    this.refreshOffsetForFling(originalIdx, this.originalOffset, nextIndex)
                })

            }
        } else if (nextIndex > originalIdx) {//显示下一页 说明往左滑动 offset 为负
            if (originalOffset <= -(1.0 - FLING_OFFSET_PER_FRAME)) {
                this.originalIndex = nextIndex
                this.onIndexChange()
                this.originalOffset = 0.0
            } else {
                this.originalOffset -= FLING_OFFSET_PER_FRAME
                this.timeoutId.cancel()
                this.timeoutId = Timer.once(Duration.millisecond * FLING_INTERVAL, { =>
                    this.refreshOffsetForFling(originalIdx, this.originalOffset, nextIndex)
                })
            }
        } else if (nextIndex < originalIdx) {
            if (originalOff >= 1.0 - FLING_OFFSET_PER_FRAME) {
                this.originalIndex = nextIndex
                this.onIndexChange()
                this.originalOffset = 0.0
            } else {
                this.originalOffset += FLING_OFFSET_PER_FRAME
                this.timeoutId.cancel()
                this.timeoutId = Timer.once(Duration.millisecond * FLING_INTERVAL, { =>
                        this.refreshOffsetForFling(originalIdx, this.originalOffset, nextIndex)
                })
            }
        }
    }

    func onIndicatorTouch(event: TouchEvent, currentIndex: Int64, fromIndicator!: Bool = false) {
        Hilog.error(0,"","1---${fromIndicator}")
        match (event.eventType) {
        	case TouchType.Down =>
                this.startX = (event.changedTouches[0].x)
                this.lastX2 = this.startX
                this.lastX = this.startX
                this.originalOffset = 0.0
                this.movedDuringTouch = false
        	case TouchType.Move =>
                this.lastX2 = this.lastX
                this.lastX = (event.changedTouches[0].x)
                this.originalOffset = (this.lastX - this.startX) / this.model.getWidth()
                this.movedDuringTouch = true
        	case _ =>
                let currentX: Float64 = (event.changedTouches[0].x)
                this.originalOffset = (currentX - this.startX) / this.model.getWidth()
                this.nextIdx = currentIndex

                if (this.model.getOnCenterItemClickListener().isSome()) {
                    this.model.getOnCenterItemClickListener()()(currentIndex)
                }

                let speed: Float64 = currentX - this.lastX2
                if (speed > SPEED_THRESHOLD) {
                    this.nextIdx = max(currentIndex - 1, 0)
                } else if (speed < -SPEED_THRESHOLD) {
                    this.nextIdx = min(currentIndex + 1, this.titles.size - 1)
                } else {// 慢速滑动, 根据位移决定index
                    if (abs(this.lastX - this.startX) > this.model.getWidth() / 3.0) {
                        if (this.lastX - this.startX < 0.0) {
                            this.nextIdx = min(currentIndex + 1, this.titles.size -1)
                        } else {
                            this.nextIdx = max(currentIndex - 1, 0)
                        }
                    } else {
                        this.nextIdx = currentIndex
                    }
                }


                this.movedDuringTouch = false
                this.targetIndex = this.nextIdx

                this.timeoutId = Timer.once(Duration.millisecond * FLING_INTERVAL, { =>
                    this.refreshOffsetForFling(this.originalIndex, this.originalOffset, this.nextIdx)
                })

        }
    }

    protected override func aboutToAppear(): Unit {
        this.listBounds = ObservedArray<Bounds>(Array<Bounds>(this.titles.size, repeat: Bounds().setBounds(0.0, 0.0, 0.0, 0.0)))
        this.horizontalVpOffsets = ObservedArray<Float64>(Array<Float64>(this.titles.size, repeat: 0.0))
        this.originalIndex = this.itemIndex
        this.originalOffset = 0.0
        this.movedDuringTouch = false
        this.calcHorizontalVpOffsets(this.centerIndex, this.centerOffset)

        this.model.setOnPageTouchListener({event: TouchEvent, currentIndex: Int64 =>
            this.onIndicatorTouch(event, currentIndex);
        })
        return
    }


    @Builder
    func triangleIndicator(isTop: Bool) {
    if (isTop) {
        Path()
        .fill(this.model.getFooterColor())
        .width(this.model.getFooterIndicatorHeight() * 2.0)
        .height(this.model.getFooterIndicatorHeight())
        .commands('M0 0 H' + vp2px((this.model.getFooterIndicatorHeight() * 2.0).vp)().value.toString() +' L'
        + vp2px(this.model.getFooterIndicatorHeight().vp)().value.toString() + ' ' + vp2px(this.model.getFooterIndicatorHeight().vp)().value.toString() + ' Z')
    } else {
        Path()
        .fill(this.model.getFooterColor())
        .width(this.model.getFooterIndicatorHeight() * 2.0)
        .height(this.model.getFooterIndicatorHeight())
        .commands('M0 ' + vp2px(this.model.getFooterIndicatorHeight().vp)().value.toString() + ' L' + vp2px(this.model.getFooterIndicatorHeight().vp)().value.toString()
        + ' 0 L' + vp2px((this.model.getFooterIndicatorHeight() * 2.0).vp)().value.toString() + ' ' + vp2px(this.model.getFooterIndicatorHeight().vp)().value.toString() + ' Z')
        }
    }

    @Builder
    func underlineIndicator() {
        Rect()
        .fill(this.model.getFooterColor())
        .width(this.listBounds[this.centerIndex].getRight() + 2.0 * this.model.getFooterIndicatorUnderlinePadding())
        .height(this.model.getFooterIndicatorHeight())
        // 滑动到中心与边缘的一半位置就消失了, offset 需要乘以2
        .opacity(max(1.0 - abs(this.centerOffset) * 2.0, 0.0))
        .translate(x: this.horizontalVpOffsets[this.centerIndex])
    }



    func build() {
        Column() {
            // 顶部 indicator 区域
            if (this.model.getLinePosition() == LinePosition.TOP) {
                Rect().fill(this.model.getFooterColor()).width(100.percent).height(this.model.getFooterLineHeight())
                if (this.model.getFooterTitleIndicatorStyle() == TitleIndicatorStyle.TRIANGLE) {
                    this.triangleIndicator(true)
                } else if (this.model.getFooterTitleIndicatorStyle() == TitleIndicatorStyle.UNDERLINE) {
                    this.underlineIndicator()
                }
            }
            // titles 区域
            Stack() {
                ForEach(this.titles,
                itemGeneratorFunc: {item: String, idx: Int64 =>
                    Stack() {
                        MeasurableText(
                            text: item,
                            model:
                                this.measurableTextModel
                                .setFontSize(this.model.getTextSize())
                                .setFontWeight(FontWeight.Normal)
                                .setTextColor(this.model.getTextColor())
                                .setSelectedColor(this.model.getSelectedColor())
                                .setFontFamily(this.model.getFontFamily())
                                .setCenterOffset(if(this.centerIndex == idx) { this.centerOffset * 2.0} else { 0.0} )
                                .setMeasuredListener({ key: Int64, width: Float64, height: Float64 =>
                                    this.listBounds[key] = Bounds().setBounds(0.0, 0.0, width, height)
                                    this.onOriginalOffsetChange()//由于Text宽度测量完成，需要重新计算每个Text的位移
                                }, idx)
                        )
                    }
                    .translate( x: this.horizontalVpOffsets[idx] )
                })
            }

            .margin( top: this.model.getTopPadding(), bottom: this.model.getFooterIndicatorPadding() )
            .width(100.percent)

            // 底部indicator 区域
            if (this.model.getLinePosition() == LinePosition.BOTTOM) {
                if (this.model.getFooterTitleIndicatorStyle() == TitleIndicatorStyle.TRIANGLE) {
                    this.triangleIndicator(false)
                } else if (this.model.getFooterTitleIndicatorStyle() == TitleIndicatorStyle.UNDERLINE) {
                    this.underlineIndicator()
                }
               Rect().fill(this.model.getFooterColor()).width(100.percent).height(this.model.getFooterLineHeight())
            }
            }
            .width(this.model.getWidth())
            .height(
                if(this.model.getHeight() == 0.0 ) {
                     this.model.getTopPadding() +
                    evaluateTextHeight(this.model.getTextSize()) +
                    this.model.getFooterIndicatorPadding() +
                   (if(this.model.getFooterTitleIndicatorStyle() == TitleIndicatorStyle.NONE) {0.0 } else { this.model.getFooterIndicatorHeight()}) +
                    this.model.getFooterLineHeight() // 总高度分五部分 顶部padding、文字区高度、文字区与footer间padding、footer滑块高度、footer底线高度
                }else {
                    this.model.getHeight()
                } )
            .backgroundColor(this.model.getBackgroundColor())
    }
}
