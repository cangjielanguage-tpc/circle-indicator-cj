/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.indicators

import ohos.state_macro_manage.*

@Component
public class SpringScrollTabsIndicator {
    @State var model: SpringScrollTabsModel = SpringScrollTabsModel()
    @Link @Watch[itemIndexChange]
    var itemIndex: Int64 = 0

    @State var titles: Array<String> = []
    private var scroller: Scroller = Scroller()
    private var lastIndex: Int64 = 0
    private var startX: Float64 = 0.0
    @State var indicatorOffset: Float64 = 0.0

    func itemIndexChange() {
        let itemIdx = this.itemIndex
        this.model.getTabsController()?.changeIndex(Int32(itemIdx))
        this.scroller.scrollTo(
            xOffset: ((-(this.model.getViewWidth().value/3.25) / 2.0)) + this.scrollExtra(itemIdx) + this.computeTabsWidth() / 2.0,
            yOffset: 0.0,
            duration: 300.0,
            curve: Curve.Ease
        )
        let index = this.lastIndex
        this.indicatorOffset = -(this.scrollExtra(index) - this.scrollExtra(itemIdx)) * 3.25
        Timer.once(Duration.millisecond * 150, { =>
            this.indicatorOffset = 0.0
        })

        this.lastIndex = itemIdx
        if (this.model.getChangeListener().isSome()) {
            this.model.getChangeListener()()(this.itemIndex)
        }
    }

    func scrollExtra(index: Int64) {
        var sum = 0.0
        for (i in 0..index) {
            sum += this.computeTabsWidth()
        }
        if (this.indicatorOffset > 0.0 && index > 0) {
            sum -= this.indicatorOffset / this.model.getViewWidth().value * (2.0 * this.computeTabsWidth()) / 2.0

        } else if (this.indicatorOffset < 0.0 && index < this.titles.size - 1) {
            sum -= this.indicatorOffset / this.model.getViewWidth().value * (2.0 * this.computeTabsWidth()) / 2.0
        }
        return sum
    }

    func computeWidth(itemIdx: Int64, onOffset!: Bool = false) {
        Hilog.error(0,"","1---${onOffset}")
        var width = 0.0
        width = this.model.getHeight()
        if (this.indicatorOffset > 0.0 && itemIdx > 0) {
            width = (1.0 / 2.0 - abs(this.indicatorOffset / this.model.getViewWidth().value - 1.0 / 2.0)) * 2.0 * this.computeTabsWidth() + this.model.getHeight()
        } else if (this.indicatorOffset < 0.0 && itemIdx < this.titles.size - 1) {
            width = (1.0 / 2.0 - abs(this.indicatorOffset / this.model.getViewWidth().value + 1.0 / 2.0)) * 2.0 * this.computeTabsWidth() + this.model.getHeight()
        }
        return width
    }

    func computeTabsWidth(): Float64{
        var tabWidth = 0.0
        if (this.titles.size >= 5) {
            tabWidth = (this.model.getViewWidth().value / 5.0) / 3.25
        } else if (this.titles.size > 0 && this.titles.size < 5) {
            tabWidth = (this.model.getViewWidth().value / Float64(this.titles.size)) / 3.25
        }
        return tabWidth
    }

    func comBelzierCircle(itemIdx: Int64, isLeft: Bool) {
        let radiusOffset = abs(this.model.getMaxRadiusPercent() - this.model.getMinRadiusPercent())
        if (itemIdx > 0 && this.indicatorOffset > 0.0) {
            if (isLeft) {
                return ((this.indicatorOffset / this.model.getViewWidth().value) * radiusOffset) * this.model.getHeight() + this.model.getMinRadiusPercent() * this.model.getHeight()
            } else {
                return this.model.getMaxRadiusPercent() * this.model.getHeight() - (this.indicatorOffset / this.model.getViewWidth().value * radiusOffset) * this.model.getHeight() //圆角系数   2
            }
        } else if (itemIdx < (this.titles.size - 1) && this.indicatorOffset < 0.0) {
            if (isLeft) {
                return this.model.getMaxRadiusPercent() * this.model.getHeight() - (-this.indicatorOffset / this.model.getViewWidth().value * radiusOffset) * this.model.getHeight() //圆角系数   2
            } else {
                return ((-this.indicatorOffset / this.model.getViewWidth().value) * radiusOffset) * this.model.getHeight() + this.model.getMinRadiusPercent() * this.model.getHeight()
            }
        }
        return this.model.getMaxRadiusPercent() * this.model.getHeight()
    }

    func comFontColor(index: Int64, itemIdx: Int64): Color {
        if (index == itemIdx) {
            return this.model.getSelectedTextColor()
        }
        return this.model.getUnselectTextColor()
    }

    func comFontSize(index: Int64, itemIdx: Int64): Float64 {
        if (index == itemIdx) {
            if (((itemIdx > 0 && this.indicatorOffset > 0.0) || itemIdx < this.titles.size - 1 && this.indicatorOffset < 0.0)) {
            return abs(this.indicatorOffset) / this.model.getViewWidth().value * this.model.getUnselectTextSize() + (1.0 - abs(this.indicatorOffset) / this.model.getViewWidth().value) * this.model.getSelectedTextSize()
            }
            return this.model.getSelectedTextSize()
        } else if (itemIdx > 0 && index == itemIdx - 1 && this.indicatorOffset > 0.0) {
            return abs(this.indicatorOffset) / this.model.getViewWidth().value * this.model.getSelectedTextSize() + (1.0 - abs(this.indicatorOffset) / this.model.getViewWidth().value) * this.model.getUnselectTextSize()
        } else if (itemIdx < this.titles.size - 1 && index == itemIdx + 1 && this.indicatorOffset < 0.0) {
            return abs(this.indicatorOffset) / this.model.getViewWidth().value * this.model.getSelectedTextSize() + (1.0 - abs(this.indicatorOffset) / this.model.getViewWidth().value) * this.model.getUnselectTextSize()
        }

        return this.model.getUnselectTextSize()
    }

    var offset = 0.0

    func onIndicatorTouch(event: TouchEvent, itemIdx: Int64) {
        var itemIdex: Int64 = itemIdx
        this.indicatorOffset = this.offset
        match(event.eventType) {
            case TouchType.Down =>
                this.startX = event.touches[0].x
            case TouchType.Move =>
                this.offset = event.touches[0].x - this.startX
                if ((this.offset >= 0.0 && itemIdx > 0) || (this.offset <= 0.0 && itemIdx < (this.titles.size - 1))) {
                    this.indicatorOffset = this.offset
                } else {
                    this.indicatorOffset = 0.0
                }

                this.scroller.scrollTo(
                    xOffset: (-((this.model.getViewWidth().value) / 3.25) / 2.0) + this.scrollExtra(itemIdx)  + this.computeTabsWidth() / 2.0,
                    yOffset: 0.0
                )
            case TouchType.Up =>
                this.indicatorOffset = event.touches[0].x - this.startX
                if (this.indicatorOffset > this.model.getWidth() / 4.0 && itemIdex > 0) {
                    itemIdex--
                    if(let Some(tabsController) <- this.model.getTabsController()) {
                        tabsController.changeIndex(Int32(itemIdex))
                    }
                }
                else if (this.indicatorOffset < -this.model.getWidth() / 4.0 && itemIdex < this.titles.size - 1
                ) {
                    itemIdex++
                    if(let Some(tabsController) <- this.model.getTabsController()) {
                        tabsController.changeIndex(Int32(itemIdex))
                    }
                }
                this.itemIndex = itemIdex
                this.indicatorOffset = 0.0
                Timer.once(Duration.millisecond * 750, { =>
                    this.offset = 0.0
                    this.indicatorOffset = this.offset
                })
            case _=>()

        }

    }

    @Builder
    func TabItem(data: String, index: Int64) {
        Flex(FlexParams( direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center )) {
            Stack() {
                Row() {
                    Stack() {
                    Text(data + "")
                    .fontSize(this.comFontSize(index, this.itemIndex))
                    .fontColor(this.comFontColor(index, this.itemIndex))
                    .width(this.computeTabsWidth())
                    .textAlign(TextAlign.Center)
                    }
                }
                .border(width: 0.vp, radius: 30.vp )
                .zIndex(10)
            }
        }
        .height(100.percent)
        .onClick({ evt =>
            this.model.setClickChange(true)
            this.itemIndex = index
        })
    }

    protected override func aboutToAppear(): Unit {
        this.model.setOnPageTouchListener({event: TouchEvent, currentIndex: Int64 =>
            this.onIndicatorTouch(event, currentIndex);
        })
    }

    func build() {
        Stack(Alignment.Start ) {
            Scroll(this.scroller) {
                Stack(Alignment.Start) {
                    Row() {
                        ForEach(this.titles, itemGeneratorFunc: {item: String, idx: Int64 =>
                            this.TabItem(item, idx)
                        })
                    }.zIndex(10)

                    if (this.model.getHeight() != 0.0) {
                        Stack(Alignment.Center) {
                             Path().width(100.percent).height(100.percent)
                            .commands(
                               "M" + ((this.computeWidth(this.itemIndex) - this.model.getHeight() / 2.0)*3.25).toString() + " " + ((this.model.getHeight() / 2.0)*3.25).toString() +
                               " L" + ((this.computeWidth(this.itemIndex) - this.model.getHeight() / 2.0)*3.25).toString() + " " + ((this.model.getHeight() / 2.0 - this.comBelzierCircle(this.itemIndex, false) / 2.0)*3.25).toString() +
                               " Q" + ((this.computeWidth(this.itemIndex) / 2.0)*3.25).toString() + " " + ((this.model.getHeight() / 2.0)*3.25).toString() + " " + ((this.model.getHeight() / 2.0)*3.25).toString() + " " + ((this.model.getHeight() / 2.0 - this.comBelzierCircle(this.itemIndex, true) / 2.0)*3.25).toString() +
                               " L" + ((this.model.getHeight() / 2.0)*3.25).toString() + " " + ((this.model.getHeight() / 2.0 + this.comBelzierCircle(this.itemIndex, true) / 2.0)*3.25).toString() +
                               " Q" + ((this.computeWidth(this.itemIndex) / 2.0)*3.25).toString() + " " + ((this.model.getHeight() / 2.0)*3.25).toString() + " " + ((this.computeWidth(this.itemIndex) - this.model.getHeight() / 2.0)*3.25).toString() + " " + ((this.model.getHeight() / 2.0 + this.comBelzierCircle(this.itemIndex, false) / 2.0)*3.25).toString() + " Z")
                               .fill(this.model.getSpringColor())

                            Circle(
                                width: this.comBelzierCircle(this.itemIndex, true),
                                height: this.comBelzierCircle(this.itemIndex, true)
                            )
                            .markAnchor( x: (this.computeWidth(this.itemIndex) - this.model.getHeight()) / 2.0, y: 0.0 )
                            .fill(this.model.getSpringColor())

                            Circle(
                                width: this.comBelzierCircle(this.itemIndex, false),
                                height: this.comBelzierCircle(this.itemIndex, false)
                            )
                            .markAnchor( x: -(this.computeWidth(this.itemIndex) - this.model.getHeight()) / 2.0, y: 0.0 )
                            .fill(this.model.getSpringColor())
                        }
                        .height(this.model.getHeight())
                        .width(this.computeWidth(this.itemIndex))
                        .offset(
                            y: 0.0,
                            x: (this.scrollExtra(this.itemIndex)) - (this.computeWidth(this.itemIndex)) / 2.0 + this.computeTabsWidth() / 2.0
                        )
                    }
                }
            }
            .scrollable(ScrollDirection.Horizontal)
            .align(Alignment.Start)
            .width(100.percent)
            .height(100.percent)
            .backgroundColor(this.model.getBackgroundColor())
        }.height(this.model.getHeight()).width(this.model.getWidth() - this.model.getSelectedTextSize() * 3.0 )
    }
}