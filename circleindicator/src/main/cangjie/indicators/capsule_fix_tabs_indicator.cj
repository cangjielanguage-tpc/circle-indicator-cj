/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.indicators

import ohos.state_macro_manage.*

@Component
public class CapsuleFixTabsIndicator {
    @State var model: CapsuleFixTabsModel = CapsuleFixTabsModel()
    @Link @Watch[onIndexChange]
    var itemIndex: Int64 = 0
    func onIndexChange() {
        this.timeoutId.cancel()
        this.reset();
    }
    @State var titles: Array<String> = []
    private var tabs: ArrayList<TabInfo> = ArrayList<TabInfo>()
    private var colorsUtilsToS: ?ColorGradient = None
    private var colorsUtilsToN: ?ColorGradient = None
    private var startX: Float64 = 0.0
    private var isMove: Float64 = 0.0
    @State var indicatorOffset: Float64 = 0.0

    var timeoutId: Timer = Timer.once(Duration.millisecond, {=>})

    @State
    var offsets: Float64 = 0.0

    protected override func aboutToAppear(): Unit {
        this.model = this.model.setController(Option<TabsController>.None)
        this.model.setOnPageTouchListener({event: TouchEvent, currentIndex: Int64 =>
            this.onIndicatorTouch(event, currentIndex);
        })

        this.colorsUtilsToS = ColorGradient(this.model.getUnselectedTextColor(), this.model.getSelectedTextColor(), 100)
        this.colorsUtilsToN = ColorGradient(this.model.getSelectedTextColor(), this.model.getUnselectedTextColor(), 100)

        for (i in 0..this.titles.size) {
            let temp: TabInfo = TabInfo(
                index: i,
                text: this.titles[i],
                fontSize: this.model.getUnselectedTextSize(),
                fontColor: this.model.getUnselectedTextColor(),
                isCenterView: false
            )
            this.tabs.add(temp)
        }
    }

    func reset() {
        this.indicatorOffset = 0.0
        this.isMove = 0.0
        if (this.model.getChangeListener().isSome()) {
            this.model.getChangeListener()()(this.itemIndex)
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
                    this.isMove = 2.0
                } else {
                    this.isMove = 1.0
                }
                if ((offsets >= 0.0 && currentIndex > 0) || (offsets <= 0.0 && currentIndex < this.tabs.size - 1)) {
                    this.indicatorOffset = offsets
                }
        	case TouchType.Up =>
                this.timeoutId = Timer.once(Duration.millisecond * 750, { =>
                    this.offsets = 0.0
                    this.reset()
                })
        	case _ => ()
        }

    }


    func build() {
        Stack() {
            Stack(Alignment.Start) {
            // 滑块
            Flex(FlexParams( alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center )) {
                Text("")
                .border(
                    width: this.model.getBorderWidth().vp,
                    color: this.model.getFillColor(),
                    radius: this.model.getRadius().vp,
                    style: BorderStyle.Solid
                )
                .height(100.percent)
                .width(100.percent)
                .backgroundColor(this.model.getFillColor())
            }
            .width(this.model.getWidth() / Float64(this.tabs.size))
            .height(100.percent)
            .padding(
                top: this.model.getVerticalPadding(),
                right: this.model.getHorizontalPadding(),
                bottom: this.model.getVerticalPadding(),
                left: this.model.getHorizontalPadding()
            )
            .offset(
                x: if(this.model.isAnimation()) { ((this.model.getWidth() / Float64(this.tabs.size) + 1.0) * (Float64(this.itemIndex) - this.indicatorOffset / 1080.0))} else { ((this.model.getWidth() / Float64(this.tabs.size)) * Float64(this.itemIndex))},
                y: 0.0 )

            // tab项
            Row() {
                ForEach(this.tabs, itemGeneratorFunc: {item: TabInfo, _: Int64 =>
                    Flex(FlexParams( alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center )) {
                        Text(item.text)
                        .fontSize(if(this.itemIndex == item.index) {this.model.getSelectedTextSize() }else { this.model.getUnselectedTextSize()} )
                        .fontColor(if(this.itemIndex == item.index) { this.model.getSelectedTextColor()} else {this.model.getUnselectedTextColor() } )
                    }
                    .onClick({ evt =>
                        if(let Some(controller) <- this.model.getTabsController()) {
                            controller.changeIndex(Int32(item.index))
                        }
                        this.itemIndex = item.index
                        if (item.index == 0) {
                            this.model.getClickListener()(item.index)
                        }
                    })
                    .width(this.model.getWidth() / Float64(this.tabs.size))
                    .height(100.percent)
                })
            }
            .border(
                width: this.model.getBorderWidth().vp,
                color: this.model.getFillColor(),
                radius: this.model.getRadius().vp,
                style: BorderStyle.Solid
                )
            }
        }
        .height(this.model.getHeight())
        .width(100.percent)
        .backgroundColor(this.model.getBackgroundColor())
    }
}