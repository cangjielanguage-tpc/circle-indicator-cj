/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

import ohos.state_macro_manage.*

@Component
public class MeasurableText {
    var scroller: Scroller = Scroller()
    @State
    @Watch[onTextChange]
    var model: MeasurableTextModel = MeasurableTextModel()
    @Prop
    @Watch[onTextChange]
    var text: String

    func onTextChange() {
        this.scroller.scrollTo(xOffset: 360.0, yOffset: 0.0)
    }
    private var measured: Bool = false
    @State
    var textWidth: Float64 = 50.0
    @State
    var textHeight: Float64 = 0.0

    func build() {
        Stack() {
            Scroll(this.scroller) {
                Row() {
                    Stack() {

                        Text(this.text)
                        .fontSize(this.model.getFontSize())
                        .fontWeight(this.model.getFontWeight())
                        .fontColor(this.model.getSelectedColor())
                        .fontFamily(this.model.getFontFamily())
                        .opacity(1.0 - this.model.getCenterOffset())
                    }
                }
            }
            .enabled(false)
            .scrollable(ScrollDirection.Horizontal)
            .height(evaluateTextHeight(this.model.getFontSize()))
            .width(this.textWidth)

        }.enabled(false)
    }


}

@Observed
public class MeasurableTextModel {
    @Publish
    var fontSize: Float64 = 15.0
    @Publish
    var fontWeight: FontWeight = FontWeight.Normal
    @Publish
    var textColor: Color = Color(0xff000000)
    @Publish
    var selectedColor: Color = Color(0xff000000)
    @Publish
    var fontFamily: String = "sans-serif"
    @Publish
    var centerOffset: Float64 = 0.0
    @Publish
    var measuredListener: (key: Int64, width: Float64, height: Float64) -> Unit = {key: Int64, width: Float64, height: Float64 =>}
    @Publish
    var key: Int64 = 0

    public func setFontSize(fontSize: Float64): MeasurableTextModel {
        this.fontSize = fontSize
        return this
    }

    public func getFontSize(): Float64 {
        return this.fontSize
    }

    public func setFontWeight(fontWeight: FontWeight): MeasurableTextModel {
        this.fontWeight = fontWeight
        return this
    }

    public func getFontWeight(): FontWeight {
        return this.fontWeight
    }

    public func setTextColor(textColor: Color): MeasurableTextModel {
        this.textColor = textColor
        return this
    }

    public func getTextColor(): Color {
        return this.textColor
    }

    public func setSelectedColor(selectedColor: Color): MeasurableTextModel {
        this.selectedColor = selectedColor
        return this
    }

    public func getSelectedColor(): Color {
        return this.selectedColor
    }

    public func setFontFamily(fontFamily: String): MeasurableTextModel {
        this.fontFamily = fontFamily
        return this
    }

    public func getFontFamily(): String {
        return this.fontFamily
    }

    public func setCenterOffset(centerOffset: Float64): MeasurableTextModel {
        this.centerOffset = max(min(centerOffset, 1.0), 0.0)
        return this
    }

    public func getCenterOffset(): Float64 {
        return this.centerOffset
    }

    public func setMeasuredListener(measuredListener: (key: Int64, width: Float64, height: Float64) -> Unit, key: Int64): MeasurableTextModel {
        this.measuredListener = measuredListener
        this.key = key
        return this
    }

    public func getMeasuredListener(): (key: Int64, width: Float64, height: Float64) -> Unit {
        return this.measuredListener
    }
}
