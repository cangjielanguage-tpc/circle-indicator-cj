/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.indicators

import ohos.state_manage.*
import ohos.state_macro_manage.*

@Component
public class  MagicScrollTabsIndicator {
    @State var model: MagicScrollTabsModel = MagicScrollTabsModel()
    @Link @Watch[itemIndexChange] var index: Int64 = 0
    @State var titles: Array<String> = []
    @State var fixed: Bool = false
    @State var indicatorOffset: Float64 = 0.0
    private var startX: Float64 = 0.0
    private var scroller: Scroller = Scroller()
    private var lastIndex: Int64 = 0
    @State var computeEnd: Bool = false

    func itemIndexChange() {
        if (this.model.isClickChange() && this.lastIndex == this.index) {
            return
        }
        if (!this.computeEnd) {
            this.model.getTabsController()?.changeIndex(Int32(this.index))
            return
        }
        let index = this.index
        let that = this
        var xOffset: Float64 = that.scroller.currentOffset().xOffset
        this.model.getTabsController()?.changeIndex(Int32(this.index))
        if (that.model.isEnablePivotScroll() && this.model.isFollowTouch()) {
            xOffset = (-(px2vp(this.model.getViewWidth().px))().value / 2.0) + this.model.getLeftPadding()
            - (that.model.getScrollPivotX() - 0.5) * (px2vp(this.model.getViewWidth().px))().value + that.scrollExtra(index)
        } else if (that.scroller.currentOffset().xOffset < this.model.getLeftPadding() + that.scrollExtra(index)
        + that.model.getTextModel().getTextWidthList()[index] / 2.0 - (px2vp(that.model.getViewWidth().px))().value) {
            xOffset = this.model.getLeftPadding() + that.scrollExtra(index)
            + that.model.getTextModel().getTextWidthList()[index] / 2.0 - (px2vp(that.model.getViewWidth().px))().value
        } else if (that.scroller.currentOffset().xOffset > this.model.getLeftPadding() + that.scrollExtra(index) - that.model.getTextModel().getTextWidthList()[index] / 2.0) {
            xOffset = this.model.getLeftPadding() + that.scrollExtra(index)
            - that.model.getTextModel().getTextWidthList()[index] / 2.0
        }
        that.scroller.scrollTo(
            xOffset: xOffset,
            yOffset: 0.0,
            duration: if(that.model.isSmoothScroll()) { 300.0}else { 0.0},
            curve: Curve.Linear
        )
        if (this.model.isSkimOver() && this.model.isClickChange()) {
            let lastIndex = this.lastIndex
            that.indicatorOffset = -(vp2px((that.scrollExtra(lastIndex) - that.scrollExtra(index)).vp))().value

            let intervalID = Timer.repeat(Duration.millisecond * 15, Duration.millisecond * 15, { =>
                that.indicatorOffset = that.indicatorOffset + (vp2px((that.scrollExtra(lastIndex) - that.scrollExtra(index)).vp))().value / 10.0
            })
            Timer.once(Duration.millisecond * 150, { =>
                that.indicatorOffset = 0.0
                intervalID.cancel()
            })
        }
        this.model.setClickChange(true)
        this.lastIndex = index
        if (this.model.getChangeListener().isSome()) {
            this.model.getChangeListener()()(this.index)
        }

    }


    func onIndicatorTouch(event: TouchEvent, idx: Int64) {
        let startX = this.startX
        var offset = 0.0
        match(event.eventType) {
            case TouchType.Down =>
                this.startX = event.touches[0].x
            case TouchType.Move =>
                offset = event.touches[0].x - startX
                if ((offset >= 0.0 && idx > 0) || (offset <= 0.0 && idx < this.titles.size - 1)) {
                    this.indicatorOffset = offset
                }
            case TouchType.Up =>
                offset = event.touches[0].x - startX
                offset = 0.0
                this.indicatorOffset = offset
            case _=>()
        }
        if (this.model.isFollowTouch() && this.computeEnd) {
            this.scroller.scrollTo(
                xOffset: (-(px2vp(this.model.getViewWidth().px)().value) / 2.0) + this.model.getLeftPadding() -
                (px2vp(this.model.getViewWidth().px))().value * (this.model.getScrollPivotX() - 0.5)
                + this.scrollExtra(idx),
                yOffset: 0.0
            )
        }
    }

    // 计算滑动偏移
    func scrollExtra(idx: Int64, onOffset!: Bool = false): Float64 {
        var sum: Float64 = 0.0
        for (i in 0..idx) {
            sum += this.model.getTextModel().getTextWidthList()[i] + this.model.getInterval()
        }
        if (this.model.getSelectedTextSize() != 0.0) {
            sum += ((this.model.getTextModel().getTextWidthList()[idx] - this.model.getTextModel().getExtra()) * this.model.getSelectedTextSize() / this.model.getUnselectedTextSize() + this.model.getHorizontalPadding() * 2.0) / 2.0
        } else {
            sum += this.model.getTextModel().getTextWidthList()[idx] / 2.0
        }
        if (!onOffset) {
            if (this.indicatorOffset > 0.0 && this.indicatorOffset > 0.0 && idx > 0) {
                sum -= this.indicatorOffset / this.model.getViewWidth()
                * (this.model.getTextModel().getTextWidthList()[idx] +
                this.model.getTextModel().getTextWidthList()[idx-1] + 2.0 * this.model.getInterval()) / 2.0
            } else if (this.indicatorOffset < 0.0 && idx < this.titles.size - 1) {
                sum -= this.indicatorOffset / this.model.getViewWidth()
                * (this.model.getTextModel().getTextWidthList()[idx] +
                this.model.getTextModel().getTextWidthList()[idx+1] + 2.0 * this.model.getInterval()) / 2.0
            }
        }
        return sum
    }

    // 计算指示器宽度
    func computeWidth1(idx: Int64): Float64 {
        var width: Float64 = 0.0
        if (this.model.getDividerWidthMode() == DividerWidthMode.MODE_EXACTLY) {
            width = this.model.getDividerWidth()
        } else {
            if (this.model.getSelectedTextSize() != 0.0) {
                width = (this.model.getTextModel().getTextWidthList()[idx] - this.model.getTextModel().getExtra()) * this.model.getSelectedTextSize() / this.model.getUnselectedTextSize() + this.model.getHorizontalPadding() * 2.0
            } else {
                width = this.model.getTextModel().getTextWidthList()[idx]
            }
            if (this.model.getDividerWidthMode() == DividerWidthMode.MODE_WRAP_CONTENT) {
                width -= this.model.getHorizontalPadding() * 2.0
            }
        }
        return width
    }

    // 计算指示器宽度
    func computeWidth(idx: Int64): Float64 {
        var leftX: Float64 = 0.0;
        var nextLeftX: Float64 = 0.0;
        var rightX: Float64 = 0.0;
        var nextRightX: Float64 = 0.0;
        var width: Float64 = this.computeWidth1(idx)

        leftX = this.scrollExtra(idx, onOffset: true) - this.computeWidth1(idx) / 2.0
        rightX = this.scrollExtra(idx, onOffset: true) + this.computeWidth1(idx) / 2.0
        if (this.indicatorOffset > 0.0 && idx > 0) {
            nextLeftX = this.scrollExtra(idx - 1, onOffset: true) - this.computeWidth1(idx - 1) / 2.0
            nextRightX = this.scrollExtra(idx - 1, onOffset: true) + this.computeWidth1(idx - 1) / 2.0
            /*width += (leftX - nextLeftX) * (if(this.model.getRightCurve().isSome()) { this.model.getRightCurve()().interpolate(abs(this.indicatorOffset / this.model.getViewWidth()))}else {abs(this.indicatorOffset / this.model.getViewWidth()) } )
            - (rightX - nextRightX) * (if(this.model.getLeftCurve().isSome()) {this.model.getLeftCurve().interpolate(abs(this.indicatorOffset / this.model.getViewWidth())) } else { abs(this.indicatorOffset / this.model.getViewWidth())} )*/
        } else if (this.indicatorOffset < 0.0 && idx < this.titles.size - 1) {
            nextLeftX = this.scrollExtra(idx + 1, onOffset: true) - this.computeWidth1(idx + 1) / 2.0
            nextRightX = this.scrollExtra(idx + 1, onOffset: true) + this.computeWidth1(idx + 1) / 2.0

           /* width += (nextRightX - rightX) * (if(this.model.getRightCurve().isSome()) {this.model.getRightCurve().interpolate(abs(this.indicatorOffset / this.model.getViewWidth())) } else{ abs(this.indicatorOffset / this.model.getViewWidth())} )
            - (nextLeftX - leftX)* (if(this.model.getLeftCurve().isSome()) { this.model.getLeftCurve().interpolate(abs(this.indicatorOffset / this.model.getViewWidth()))} else { abs(this.indicatorOffset / this.model.getViewWidth())} )*/
        }

        return width

    }

    // 计算贝塞尔线条两侧圆的直径
    func comBelzierCircle(idx: Int64, isLeft: Bool): Float64 {
        if (idx > 0 && this.indicatorOffset > 0.0) {
            if (isLeft) {
                return (this.indicatorOffset / this.model.getViewWidth()) * this.model.getMaxCircleRadius()
                + (1.0 - this.indicatorOffset / this.model.getViewWidth()) * this.model.getMinCircleRadius()
            } else {
                return (this.indicatorOffset / this.model.getViewWidth()) * this.model.getMinCircleRadius()
                + (1.0 - this.indicatorOffset / this.model.getViewWidth()) * this.model.getMaxCircleRadius()
            }
        } else if (idx < this.titles.size - 1 && this.indicatorOffset < 0.0) {
            if (isLeft) {
                return (-this.indicatorOffset / this.model.getViewWidth()) * this.model.getMinCircleRadius()
                + (1.0 + this.indicatorOffset / this.model.getViewWidth()) * this.model.getMaxCircleRadius()
            } else {
                return (-this.indicatorOffset / this.model.getViewWidth()) * this.model.getMaxCircleRadius()
                + (1.0 + this.indicatorOffset / this.model.getViewWidth()) * this.model.getMinCircleRadius()
            }
        }
        return this.model.getMaxCircleRadius()
    }

    // 计算贝塞尔线条颜色
    func comLineColor(idx: Int64): Color {
        let selectedColor = this.model.getIndicatorColors()[idx%this.model.getIndicatorColors().size].toUInt32()
        var nextColor : Color
        let offset = abs(this.indicatorOffset / this.model.getViewWidth())
        if (idx < this.titles.size - 1 && this.indicatorOffset < 0.0) {
            nextColor = this.model.getIndicatorColors()[(idx + 1)%this.model.getIndicatorColors().size]
        } else if (idx > 0 && this.indicatorOffset > 0.0) {
            nextColor = this.model.getIndicatorColors()[(idx - 1)%this.model.getIndicatorColors().size]
        } else {
            return this.model.getIndicatorColors()[idx%this.model.getIndicatorColors().size]
        }


         var halfFontColor: UInt32 = 0x0;

        for (i in 0..4) {
            let textComponent = (selectedColor >> (i * 8)) & 0xFF;
            let selectedComponent = (nextColor.toUInt32() >> (i * 8)) & 0xFF;
            let halfComponent = UInt32(floor(Float64(selectedComponent) * (1.0 - offset)) + floor(
                    Float64(textComponent) * offset));
            halfFontColor += (halfComponent << UInt32(i * 8))
        }
        return Color(halfFontColor)
    }

    protected override func aboutToAppear(): Unit {
        this.model.setOnPageTouchListener({event: TouchEvent, currentIndex: Int64 =>
            this.onIndicatorTouch(event, currentIndex);
        })
        if (!this.computeEnd) {
            this.model.getTextModel()
            .setFontSize(this.model.getUnselectedTextSize())
            .setTextList(this.model.getTitles())
            .setExtra(2.0 * this.model.getHorizontalPadding())
            .setComputeEndListener({ =>
                if (!this.computeEnd) {
                    this.computeEnd = true
                }
            })
        }
    }

    func indicatorScrollExtra(idx: Int64): Float64 {
        var sum = 0.0
        sum = this.scrollExtra(idx, onOffset: true)
        let leftX = this.scrollExtra(idx, onOffset: true) - this.computeWidth1(idx) / 2.0
        var nextLeftX = 0.0
        if (this.indicatorOffset > 0.0 && this.indicatorOffset > 0.0 && idx > 0) {
            nextLeftX = this.scrollExtra(idx - 1, onOffset: true) - this.computeWidth1(idx - 1) / 2.0
            //todo interpolate


            sum -= (leftX - nextLeftX)/* * rightCurveOffset*/
        } else if (this.indicatorOffset < 0.0 && idx < this.titles.size - 1) {
            nextLeftX = this.scrollExtra(idx + 1, onOffset: true) - this.computeWidth1(idx + 1) / 2.0
            //todo interpolate

            sum -= (leftX - nextLeftX)/* * leftCurveOffset*/
        }
        sum -= this.computeWidth1(idx) / 2.0
        return sum

    }

    @Builder
    func TabItem(data: String, idx: Int64, fixed!: Bool = false) {
    Flex(FlexParams( direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center )) {
      Stack() {
        Row() {
          if (this.model.getTitleMode() == TitleMode.DEFAULT) {
            DefaultText(index: idx, itemIndex: this.index, model: this.model )
          } else if (this.model.getTitleMode() == TitleMode.COLOR_FLIP) {
            ColorFlipText( index: idx, indicatorOffset: this.indicatorOffset, itemIndex: this.index, model: this.model )
          } else if (this.model.getTitleMode() == TitleMode.COLOR_GRADIENT) {
            ColorGradientText( index: idx, indicatorOffset: this.indicatorOffset, itemIndex: this.index, model: this.model )
          } else if (this.model.getTitleMode() == TitleMode.CLIP) {
            ClipText( index: idx, indicatorOffset: this.indicatorOffset, itemIndex: this.index, model: this.model )
          }
        }
        .padding(
          left: this.model.getHorizontalPadding(),
          right: this.model.getHorizontalPadding(),
          top: this.model.getVerticalPadding(),
          bottom: this.model.getVerticalPadding()
        )
        .border(
             width: 0.px,
             radius: this.model.getRoundRadius().vp )
        .backgroundColor(
            if (idx == this.index
        && (!this.computeEnd || (this.model.isPinnedTabView()
        && !((this.indicatorOffset > 0.0 && this.index == 1) || (this.indicatorOffset < 0.0 && this.index == 0))
        && this.index == 0) || (this.model.isAdjustMode() && this.model.getMaxNum() <= 4))) {
                this.model.getFillColor()
            }  else {
                this.model.getBackgroundColor()
            }
      )

        if (idx == this.index && !this.computeEnd) {
          if (this.model.getCursorType() == TabCursorType.BEZIER) {
            Circle(
              width: this.model.getMaxCircleRadius(),
              height: this.model.getMaxCircleRadius()
            )
              .offset(
                 x: 0.percent,    //可能有问题
                y: (this.model.getYOffset() * 40.0).percent
              )
              .fill(this.comLineColor(this.index))
              .zIndex(if(this.model.isIndicatorOnTop()) {1 } else {-1 } )
          } else if (this.model.getCursorType() == TabCursorType.LINE) {
            Divider()
              .vertical(false)
              .strokeWidth(this.model.getStrokeWidth())
              .color(this.comLineColor(this.index))
              .width(
                if(this.model.getDividerWidthMode() == DividerWidthMode.MODE_MATCH_EDGE) {
                    100.percent
                } else {
                 if(this.model.getDividerWidthMode() == DividerWidthMode.MODE_WRAP_CONTENT) {
                     80.percent
                 }  else {
                     this.model.getDividerWidth().vp
                 }
              }
             )
              .offset(
                x: 0.percent,    //可能有问题
                y: (this.model.getYOffset() * 40.0).percent
              )
              .lineCap(if(this.model.isLineRound()) {LineCapStyle.Round } else { LineCapStyle.Square} )
              .zIndex(if(this.model.isIndicatorOnTop()) {1 } else {-1 })
          } else if (this.model.getCursorType() == TabCursorType.TRIANGLE) {
            Stack( if(this.model.isReverse()) { Alignment.Top}else { Alignment.Bottom} ) {
                //todo   Polygon

            }
            .width(this.model.getTriangleWidth())
            .height(100.percent)
            .offset( y: ((this.model.getYOffset() - 1.0 + ( if(this.model.isReverse()) {-0.25 } else { 0.25})) * 100.0).percent, x: 0.percent )
            .enabled(false)
            .zIndex(if(this.model.isIndicatorOnTop()) {1 } else {-1 })
          }

        }
      }
    }
    .backgroundColor(
        if(this.model.isPinnedTabView() && this.fixed && !((this.indicatorOffset > 0.0 && this.index == 1) || (this.indicatorOffset < 0.0 && this.index == 0))&& idx == 0) {
            this.model.getPinnedTabBgColor()
        } else {
            this.model.getBackgroundColor()
        })
    .height(100.percent)
    .onClick({evt =>
      this.model.setClickChange(true)
      this.index = idx
      this.model.setClickChange(false)
      this.model.getClickListener()(this.index)
      Hilog.error(0,"","1-data-----${data}")
      Hilog.error(0,"","1-fixed-----${fixed}")
    })
  }

    func build() {
        Stack(Alignment.Start) {
            Scroll(this.scroller) {
                if (this.model.isAdjustMode() && this.model.getMaxNum() <= 4) {
                    Flex(FlexParams(
                    direction: FlexDirection.Row,
                    justifyContent: FlexAlign.SpaceBetween,
                    alignContent: FlexAlign.SpaceBetween
                    )) {
                        ForEach(this.model.getTitles(),  itemGeneratorFunc: {item: String, idx: Int64 =>
                            if (idx < this.model.getMaxNum()) {
                                this.TabItem(item, idx)
                            }
                        })
                    }.width(100.percent)
                }
                else {
                    Stack(Alignment.Start) {
                    Row() {
                        if (this.model.getLeftPadding() != 0.0) {
                            Row().width(this.model.getLeftPadding())
                        }
                        ForEach(this.model.getTitles(), itemGeneratorFunc: {item: String, idx: Int64 =>
                            if (idx < this.model.getMaxNum()) {
                              if (idx > 0 && idx < this.model.getMaxNum()) {
                                Flex(FlexParams()) {
                                }.width(this.model.getInterval())
                              }
                              this.TabItem(item, idx)
                            }
                        })

                        if (this.model.getRightPadding() != 0.0) {
                            Row().width(this.model.getRightPadding())
                        }
                    }

                    if (this.computeEnd) {
                    if (this.model.getCursorType() == TabCursorType.BEZIER) {
                        // 贝塞尔线条指示器
                        Stack(Alignment.Center) {
                            //todo Path

                        }
                        .height(this.model.getMaxCircleRadius())
                        .width(this.computeWidth(this.index))
                        .offset(
                          y: (this.model.getYOffset() * 40.0).percent,
                          x: (this.indicatorScrollExtra(this.index) + this.model.getLeftPadding()).vp
                        )
                        .zIndex(if(this.model.isIndicatorOnTop()) {1} else { -1} )

                    }
                    else if (this.model.getCursorType() == TabCursorType.LINE) {
                    // 线条指示器
                    Divider()
                      .vertical(false)
                      .strokeWidth(this.model.getStrokeWidth())
                      .color(this.comLineColor(this.index))
                      .width(this.computeWidth(this.index))
                      .offset(
                        y: (this.model.getYOffset() * 45.0).percent ,
                        x: ((this.indicatorScrollExtra(this.index)) + this.model.getLeftPadding()).vp
                      )
                      .lineCap(if(this.model.isLineRound()) {  LineCapStyle.Round} else { LineCapStyle.Square})
                      .zIndex(if(this.model.isIndicatorOnTop()) { 1} else {-1 } )
                    }
                    else if (this.model.getCursorType() == TabCursorType.TRIANGLE) {
                        // 三角形指示器
                        Stack(if(this.model.isReverse()) { Alignment.Top}else { Alignment.Bottom}  ) {
                          // todo Polygon

                        }
                        .width(this.model.getTriangleWidth())
                        .height(100.percent)
                        .enabled(false)
                        .offset(
                          y: ((this.model.getYOffset() - 1.0) * 100.0).percent,
                          x: ((this.scrollExtra(this.index)) - this.model.getTriangleWidth() / 2.0 + this.model.getLeftPadding()).vp
                        )
                        .zIndex(if(this.model.isIndicatorOnTop()) { 1} else {-1 })
                    }
                    // 胶囊状背景色
                    if (this.model.getCursorType() == TabCursorType.WRAP) {
                    Flex() {
                      Text(" ")
                        .fontSize(if(this.model.getSelectedTextSize() != 0.0) {this.model.getSelectedTextSize() }else { this.model.getUnselectedTextSize()} )
                        .opacity(0.0)
                    }
                    .padding( top: this.model.getVerticalPadding(), bottom: this.model.getVerticalPadding() )
                    .width(this.computeWidth(this.index))
                    .offset(
                      y: 0.0,
                      x: (this.indicatorScrollExtra(this.index) + this.model.getLeftPadding())
                    )
                    .border( width: 0.px, radius: this.model.getRoundRadius().vp )
                    .backgroundColor(this.model.getFillColor())
                    .zIndex(if(this.model.isIndicatorOnTop()) { 1} else {-1 })
                    }
                    }
                    }
                }
            }
                .onScroll({offset  =>
                    if (this.scroller.currentOffset().xOffset == 0.0) {
                      this.fixed = false
                    } else {
                      this.fixed = true
                    }
                })
              .scrollable(ScrollDirection.Horizontal)
              .align(Alignment.Start)
              .width(100.percent)
              .height(100.percent)
              .backgroundColor(this.model.getBackgroundColor())
              .scrollBar(BarState.Off)

            if (this.model.isPinnedTabView() && this.fixed
              && !((this.indicatorOffset > 0.0 && this.index == 1) || (this.indicatorOffset > 0.0 && this.index == 0))
              ) {
                this.TabItem(this.model.getTitles()[0], 0, fixed: this.fixed)
              }

            ComputeTextWidth( textModel: this.model.getTextModel() )
            if (this.model.getCursorType() == TabCursorType.TRIANGLE) {
            // 下部线条，三角指示器
                Stack(if(this.model.isReverse()) { Alignment.Top} else { Alignment.Bottom} ) {
                  Divider()
                    .vertical(false)
                    .strokeWidth(this.model.getStrokeWidth())
                    .color(this.model.getStrokeColor())

                }.width(100.percent).height(100.percent).enabled(false)
          }

        }.height(this.model.getHeight()).width(this.model.getWidth())
    }
}
