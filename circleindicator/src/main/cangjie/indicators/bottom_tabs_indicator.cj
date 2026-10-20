/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.indicators

import ohos.state_macro_manage.*

@Component
public class BottomTabsIndicator {
    @State var model: BottomTabsModel = BottomTabsModel(Option<TabsController>.None)
    @Link var itemIndex: Int64 = 0
    @State var titles: Array<TabIcon> = []
    private var colorsUtilsToS: ?ColorGradient = None
    private var colorsUtilsToN: ?ColorGradient = None
    private var tabs: ArrayList<TabInfo> = ArrayList<TabInfo>()
    private var startX: Float64 = 0.0
    private var indicatorOffset: Float64 = 0.0
    var isMove: Int64 = 0 // 0 停止  1左  2右

    protected override func aboutToAppear(): Unit {
        this.model.setOnPageTouchListener({event: TouchEvent, currentIndex: Int64 =>
            this.onIndicatorTouch(event, currentIndex);
        })

        this.colorsUtilsToS = ColorGradient(this.model.getUnselectedTextColor(), this.model.getSelectedTextColor(), 100)
        this.colorsUtilsToN = ColorGradient(this.model.getSelectedTextColor(), this.model.getUnselectedTextColor(), 100)
        for (i in 0..this.titles.size) {
            let temp: TabInfo = TabInfo(
                index: i,
                tab: this.titles[i],
                fontSize: this.model.getUnselectedTextSize(),
                fontColor: this.model.getUnselectedTextColor(),
                iconSize: this.model.getUnselectedIconSize(),
                isCenterView: false
            )
            this.tabs.add(temp)
        }
        if (this.model.getCenterImage().isSome()) {
            let arr: TabInfo = TabInfo(
                isCenterView: true,
                fontSize: this.model.getUnselectedTextSize(),
                fontColor: this.model.getUnselectedTextColor(),
                iconSize: this.model.getUnselectedIconSize(),
                src: this.model.getCenterImage()
            )
            this.tabs.add(arr, at: Int64(floor(Float64(this.tabs.size) / 2.0)))
        }
    }
    func onIndicatorTouch(event: TouchEvent, currentIndex: Int64) {
        var newCurrentIndex: Int64 = currentIndex
        let startX: Float64 = this.startX
        var offset: Float64 = 0.0

        match (event.eventType) {
        	case TouchType.Down =>
                this.startX = event.touches[0].x
        	case TouchType.Move =>
                offset = event.touches[0].x - startX
                if (offset <= 0.0) {
                    this.isMove = 2
                } else {
                    this.isMove = 1
                }
                if ((offset >= 0.0 && newCurrentIndex > 0) || (offset <= 0.0 && newCurrentIndex < this.titles.size - 1)) {
                    this.indicatorOffset = offset
                }
        	case TouchType.Up =>
                if (this.indicatorOffset >= this.model.getWidth() / 2.0 && newCurrentIndex > 0) {
                    newCurrentIndex--
                }
                else if (this.indicatorOffset <= -this.model.getWidth() / 2.0 && newCurrentIndex < this.titles.size - 1) {
                    newCurrentIndex++
                }
                this.model.getTabsController()?.changeIndex(Int32(newCurrentIndex))
                this.itemIndex = newCurrentIndex
                offset = 0.0
                this.indicatorOffset = offset
                this.isMove = 0

                if (this.model.getChangeListener().isSome()) {
                    this.model.getChangeListener()()(currentIndex)
                }
        	case _ => ()
        }

    }

    private func dealWithFont(off: Float64): Float64 {
        var offset: Float64 = off
        var centerIndex = -1
        if (this.model.getCenterImage().isSome()) {
            centerIndex = Int64(floor(Float64(this.tabs.size) / 2.0)) // 中间的图片所在的索引
        }

        /**
        * 滑动结束
        */
        if (this.isMove == 0) {
            if (centerIndex != -1 && offset >= Float64(centerIndex)) {
                offset = offset + 1.0
            }
            for (i in 0..this.tabs.size) {
                if (offset == Float64(i)) {
                    this.tabs[i].fontSize = this.model.getSelectedTextSize()
                    this.tabs[i].fontColor = this.model.getSelectedTextColor()
                    this.tabs[i].iconSize = this.model.getSelectedIconSize()
                } else {
                    this.tabs[i].fontSize = this.model.getUnselectedTextSize()
                    this.tabs[i].fontColor = this.model.getUnselectedTextColor()
                    this.tabs[i].iconSize = this.model.getUnselectedIconSize()
                }
            }
        }
        /**
        * 向左滑动
        */
        else if (this.isMove == 1) {
        if (offset <= 0.0) {
            return 0.0
        }
        if (centerIndex != -1) {
            offset = offset + 1.0
        }

        var nextPage: Int64 = Int64(floor(offset)) // 下一页
        var previousPage = nextPage + 1 // 上一页
        if (centerIndex != -1 && nextPage <= centerIndex) {
            nextPage = nextPage - 1
            if (centerIndex == previousPage) {
                previousPage = nextPage + 1
            } else {
            }
        }
        let distance = 1.0 - Float64.parse((offset - floor(offset)).format(".2"))
        // 处理 文字大小 渐变
        let fontSizeOffset = (this.model.getSelectedTextSize() - this.model.getUnselectedTextSize()) * distance
        this.tabs[nextPage].fontSize = this.model.getUnselectedTextSize() + fontSizeOffset
        this.tabs[previousPage].fontSize = this.model.getSelectedTextSize() - fontSizeOffset

        // 处理 文字颜色 渐变
        let fontColorDistance = Int64(Float64.parse((distance * 100.0).format(".0"))) // 偏移量 0 - 99
        if (this.colorsUtilsToS.isSome()){
            this.tabs[nextPage].fontColor = this.colorsUtilsToS().getColorByFraction(fontColorDistance)
        }

        if (this.colorsUtilsToN.isSome()){
            this.tabs[previousPage].fontColor = this.colorsUtilsToN().getColorByFraction(fontColorDistance)
        }


        // 处理 icon大小 渐变

        let iconSizeOffset = (this.model.getSelectedIconSize() - this.model.getUnselectedIconSize()) * distance
        this.tabs[nextPage].iconSize = this.model.getUnselectedIconSize() + iconSizeOffset
        this.tabs[previousPage].iconSize = this.model.getSelectedIconSize() - iconSizeOffset

        }
        /**
        * 向右滑动
        */
        else if (this.isMove == 2) {
            if (offset >= Float64(this.tabs.size - 1)) {
                return 0.0
            }
            var nextPage: Int64 = Int64(ceil(offset)) // 下一页
            var previousPage = nextPage - 1 // 上一页
            if (centerIndex != -1 && nextPage >= centerIndex) {
                offset = offset + 1.0
                nextPage = nextPage + 1
                if (centerIndex + 1 == nextPage) {
                    previousPage = nextPage - 2
                } else {
                    previousPage = nextPage - 1
                }
            }
            let distance = Float64.parse((offset - floor(offset)).format(".2")) // 偏移量 0.00 - 1.00
            // 处理 文字大小 渐变
            let fontSizeOffset = (this.model.getSelectedTextSize() - this.model.getUnselectedTextSize()) * distance
            this.tabs[nextPage].fontSize = this.model.getUnselectedTextSize() + fontSizeOffset
            this.tabs[previousPage].fontSize = this.model.getSelectedTextSize() - fontSizeOffset

            // 处理 文字颜色 渐变
            let fontColorDistance: Int64 = Int64(Float64.parse((distance * 100.0).format(".0"))) // 偏移量 0 - 99
            if (this.colorsUtilsToS.isSome()){
                this.tabs[nextPage].fontColor = this.colorsUtilsToS().getColorByFraction(fontColorDistance)
            }

            if (this.colorsUtilsToN.isSome()){
                this.tabs[previousPage].fontColor = this.colorsUtilsToN().getColorByFraction(fontColorDistance)
            }

            // 处理 icon大小 渐变

            let iconSizeOffset = (this.model.getSelectedIconSize() - this.model.getUnselectedIconSize()) * distance
            this.tabs[nextPage].iconSize = this.model.getUnselectedIconSize() + iconSizeOffset
            this.tabs[previousPage].iconSize = this.model.getSelectedIconSize() - iconSizeOffset

        }
        return 0.0
    }

    func build() {
        Stack(Alignment.Start ) {
            Text("${this.dealWithFont(Float64(this.itemIndex) - this.indicatorOffset / 1080.0)}")
                .fontSize(12)
                .fontColor(Color.WHITE)
            .visibility(Visibility.Hidden)
            Row() {
                ForEach(this.tabs, itemGeneratorFunc: {item: TabInfo, _: Int64 =>
                    Flex(FlexParams( direction: FlexDirection.Column, justifyContent: FlexAlign.Center, alignItems: ItemAlign.Center )) {
                        if (item.isCenterView == true) {
                            Image(item.src())
                            .width(this.model.getCenterViewWidth())
                            .height(this.model.getCenterViewHeight())
                            .objectFit(ImageFit.Contain)
                        } else {
                            Flex(FlexParams(
                                direction: FlexDirection.Column,
                                justifyContent: FlexAlign.Center,
                                alignItems: ItemAlign.Center
                            )) {
                                Image(
                                   if(this.itemIndex == item.index) {
                                        item.tab().selectIcon()
                                   }  else {
                                        item.tab().normalIcon()
                                   }
                                )
                                .objectFit(ImageFit.Contain)
                                .width(
                                    if(this.model.isIconsScale()) {
                                        item.iconSize
                                    } else {
                                         this.model.getSelectedIconSize()
                                    })
                                .height(
                                    if(this.model.isIconsScale()) {
                                        item.iconSize
                                    } else {
                                        this.model.getSelectedIconSize()
                                    })

                                Text(item.tab().text)
                                .fontSize(
                                    if(this.model.isIconsScale()) {
                                      if(this.itemIndex == item.index) { this.model.getSelectedTextSize()} else {this.model.getUnselectedTextSize() }
                                    } else {
                                        this.model.getSelectedTextSize()
                                    })
                                .fontColor(
                                   if(this.itemIndex == item.index) {this.model.getSelectedTextColor()} else { this.model.getUnselectedTextColor()})
                                .margin(top: this.model.getSpace())
                            }
                            .padding(5)
                        }
                    }
                    .width(this.model.getWidth() / (if(this.model.getCenterImage().isSome()) {
                        Float64(this.titles.size + 1 )
                    } else {
                          Float64 (this.titles.size)
                    }))
                    .height(100.percent)
                    .onClick({ evt  =>
                        this.itemIndex = item.index
                        this.model.getTabsController()().changeIndex(Int32(item.index))
                        this.model.getClickListener()(item.index)
                        if(this.model.getCenterImage().isSome()) {
                            this.model.getCenterClickListener()()
                        }
                    })
                })
            }
          .width(100.percent)
          .height(100.percent)

        }
        .width(this.model.getWidth())
        .height(this.model.getHeight())
        .backgroundColor(this.model.getBackgroundColor())
    }
}


