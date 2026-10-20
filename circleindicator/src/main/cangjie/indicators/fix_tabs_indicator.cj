/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.indicators

import ohos.state_macro_manage.*

@Component
public class FixTabsIndicator {
    @State var model: FixTabsModel = FixTabsModel()

    @Link
    @Watch[onIndexChange]
    var itemIndex: Int64 = 0
    func onIndexChange() {
        this.timeoutId.cancel()
        this.reset()
    }

    @State var titles: Array<String> = []
    private var tabs: ArrayList<TabInfo> = ArrayList<TabInfo>()
    private var colorsUtilsToS: ?ColorGradient = None
    private var colorsUtilsToN: ?ColorGradient = None
    private var startX: Float64 = 0.0
    @State var indicatorOffset: Float64 = 0.0
    @State var isMove: Int64 = 0 // 0 停止  1左  2右
    var timeoutId: Timer = Timer.once(Duration.millisecond, {=>})
    @State
    var offsets: Float64 = 0.0

    func reset() {
        this.indicatorOffset = 0.0
        this.isMove = 0
        if (this.model.getChangeListener().isSome()) {
            this.model.getChangeListener()()(this.itemIndex)
        }
    }

    protected override func aboutToAppear(): Unit {
        this.model.setOnPageTouchListener({event: TouchEvent, currentIndex: Int64 =>
            this.onIndicatorTouch(event, currentIndex)
        })

        this.colorsUtilsToS = ColorGradient(this.model.getUnselectedTextColor(), this.model.getSelectedTextColor(), 100)
        this.colorsUtilsToN = ColorGradient(this.model.getSelectedTextColor(), this.model.getUnselectedTextColor(), 100)
        for (i in 0..this.titles.size) {
            let temp: TabInfo = TabInfo(
                index: i,
                text: this.titles[i],
                fontSize: this.model.getUnselectedTextSize(),
                fontColor: this.model.getUnselectedTextColor()
            )
            this.tabs.add(temp)
        }
    }

    func onIndicatorTouch(event: TouchEvent, currentIndex: Int64) {
        let startX = this.startX
        match (event.eventType) {
        	case TouchType.Down =>
                this.startX = event.touches[0].x
        	case TouchType.Move =>
                offsets = event.touches[0].x - startX
            if (offsets <= 0.0) {
                this.isMove = 2
            } else {
                this.isMove = 1
            }
            if ((offsets >= 0.0 && currentIndex > 0) || (offsets <= 0.0 && currentIndex < this.titles.size - 1)) {
                this.indicatorOffset = this.offsets
            }
        	case TouchType.Up =>
                 this.model.getTabsController()?.changeIndex(Int32(currentIndex))
                this.timeoutId = Timer.once(Duration.millisecond * 750, { =>
                    this.offsets = 0.0
                    this.reset()
                })
        	case _ => ()
        }

    }



    func build() {
         Stack(Alignment.Start) {
            // 滑块
            Flex(FlexParams(
                direction: FlexDirection.Column,
                justifyContent:
                if(this.model.getCursorType() == CursorType.Overline) { FlexAlign.Start } else {
                    if(this.model.getCursorType() == CursorType.Underline) {
                        FlexAlign.End
                    } else {
                    FlexAlign.Center
}                }
            )) {
            if (this.model.getCursorType() == CursorType.Block) {
                Stack(Alignment.Center ) {
                Text('')
                .width(100.percent)
                .height(this.model.getBgHeightPercent())
                .backgroundColor(this.model.getCursorColor())
                .borderRadius(this.model.getCursorRadius())

                Flex(FlexParams( direction: FlexDirection.Column, justifyContent: FlexAlign.Center, alignItems: ItemAlign.Center )) {
                    if (let Some(image) <- this.model.getCursorImage()) {
                        Image(image)
                        .width(100.percent)
                        .height(60.percent)
                        .objectFit(ImageFit.ScaleDown)
                    }

                    if (this.model.getCursorText() != '') {
                        Column() {
                            Text(this.model.getCursorText())
                            .fontSize(9)
                            .fontColor(Color.WHITE)
                            .maxLines(1)
                            .padding( left: vp2px(5.vp) ?? 5.vp, right: vp2px(5.vp) ?? 5.vp )
                            .textAlign(TextAlign.Center)
                        }.margin( top: 1.percent )
                    }
                }
                .width(100.percent)
                .height(this.model.getBgHeightPercent())
                }
                .width(100.percent)
                .height(100.percent)
            } else {
                Text('')
                .width(100.percent)
                .height(this.model.getLineHeight())
                .backgroundColor(this.model.getLineColor())
            }

            }
            .height(100.percent)
            .width(Int64(this.model.getWidth()) / this.tabs.size)
            .offset(
                x: if(this.model.isAnimation()){ (this.model.getWidth() / Float64(this.tabs.size) * (Float64(this.itemIndex) - this.indicatorOffset / 1080.0))} else { ((this.model.getWidth() / Float64(this.tabs.size)) * Float64(this.itemIndex))} ,
                y: 0.0
            )

            Row() {
            ForEach(this.tabs, itemGeneratorFunc:{item: TabInfo, _: Int64 =>
                Flex(FlexParams( direction: FlexDirection.Column, justifyContent: FlexAlign.Center, alignItems: ItemAlign.Center )) {
                    Text(item.text)
                    .fontSize( if(this.itemIndex == item.index) { this.model.getUnselectedTextSize()} else { this.model.getSelectedTextSize()} )
                    .fontColor(if(this.itemIndex == item.index) { this.model.getSelectedTextColor()} else { this.model.getUnselectedTextColor()} )
                }
                .width(this.model.getWidth() / Float64(this.tabs.size))
                .height(100.percent)
                .onClick({evt =>
                    this.itemIndex = item.index
                    this.model.getTabsController()?.changeIndex(Int32(item.index))
                    if (item.index == 0) {
                        this.model.getClickListener()(item.index)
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