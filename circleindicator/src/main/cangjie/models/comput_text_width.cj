/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

import ohos.state_macro_manage.*

@Component
public class ComputeTextWidth {
  @State var textModel: TextModel = TextModel()

  func build() {
    Scroll(this.textModel.getScroller()) {
      Row() {
        Flex(FlexParams()).width(100.percent).height(100.percent).backgroundColor(Color.RED)
        Text("${this.textModel.getText()}")
        .fontSize(this.textModel.getFontSize())
      }
    }
    .width(100.percent)
    .height(0.px)
    .scrollable(ScrollDirection.Horizontal)
    .align(Alignment.Start)
    .onScroll({_ =>
      this.textModel.scrollToEnd()
    })
    .onScrollEnd({ =>
      this.textModel.onScrollEnd()
    })
  }
}

@Observed
public class TextModel {
    @Publish
    private var text: String = ""
    @Publish
    private var fontSize: Float64 = 0.0
    @Publish
    private var textWidth: Float64 = 0.0
    private var computeEnd = false
    @Publish
    private var textList: Array<String> = []
    private var index: Int64 = 0
    private var textWidthList: ArrayList<Float64> = ArrayList<Float64>()
    private var extra: Float64 = 0.0
    private var computeEndListener: ?() -> Unit = {=>}
    @Publish
    private var scroller: Scroller = Scroller()

    public func setComputeEndListener(computeEndListener: () -> Unit): TextModel {
        this.computeEndListener = computeEndListener
        return this
    }

    public func setTextList(textList: Array<String>): TextModel {
        this.textList = textList
        this.index = 0
        if(this.textList.size != 0) {
            this.setText(this.textList[this.index])
        }

        return this
    }

    public func setText(text: String): TextModel {
        this.text = text
        return this
    }

    public func getText(): String {
        return this.text
    }

    public func setExtra(extra: Float64): TextModel {
        this.extra = extra
        return this
    }

    public func setFontSize(fontSize: Float64): TextModel {
        this.fontSize = fontSize
        return this
    }

    public func getFontSize(): Float64 {
        return this.fontSize
    }

    public func getScroller(): Scroller {
        return this.scroller
    }

    public func scrollToEnd(): Unit {
        if (!this.computeEnd && this.textList.size != 0) {
            this.scroller.scrollEdge(Edge.End)
            this.computeEnd = true
        }
    }

    public func onScrollEnd(): Unit {
        this.textWidth = this.scroller.currentOffset().xOffset
        this.textWidthList.add(this.textWidth + this.extra)
        if (this.index < this.textList.size - 1) {
            this.index++
            this.setText(this.textList[this.index])
            this.computeEnd = false
        } else if (this.computeEndListener.isSome()) {
            this.computeEndListener()()
        }
    }

    public func getTextWidthList(): ArrayList<Float64> {
        return this.textWidthList
    }

    public func getExtra(): Float64 {
        return this.extra
    }
}
