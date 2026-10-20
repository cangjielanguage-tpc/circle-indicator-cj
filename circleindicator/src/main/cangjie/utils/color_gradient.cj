/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.utils

import ohos.base.Color
import std.collection.ArrayList
import std.math.*
import std.convert.*

public class ColorGradient {
    private var color1: Color

    private var color2: Color

    private var count: Int64 = 0

    private var colorArray: ArrayList<Color> = ArrayList<Color>()

    public init(color1: Color, color2: Color, count: Int64) {
        this.color1 = color1
        this.color2 = color2
        this.count = count
        this.colorArray = gradientColors(color1, color2, count)
    }

    public func getColor1(): Color {
        return color1
    }

    public func getColor2(): Color {
        return color2
    }

    public func getCount(): Int64 {
        return count
    }

    public func getColorByFraction(index: Int64): Color {
        var idx: Int64 = index
        if (index > this.count) {
            idx = this.count
        }
        if (idx < 0) {
            idx = 0
        }
        return this.colorArray[idx]
    }

    private func gradientColors(start: Color, end: Color, steps: Int64): ArrayList<Color> {
        let gradientColors = ArrayList<Color>()
        let startRGB: Array<Int64> = colorToRgb(start)
        let endRGB: Array<Int64> = colorToRgb(end)
        let diffRGB: Array<Int64> = [endRGB[0] - startRGB[0], endRGB[1] - startRGB[1], endRGB[2] - startRGB[2]]
        let stepRGB: Array<Int64> = [diffRGB[0] / steps, diffRGB[1] / steps, diffRGB[2] / steps]

        for (i in 0..steps) {
            gradientColors.add(
                Color(
                    rgb(
                        Int64(min(255.0, max(0.0, Float64(startRGB[0] + i * stepRGB[0])))),
                        Int64(min(255.0, max(0.0, Float64(startRGB[1] + i * stepRGB[1])))),
                        Int64(min(255.0, max(0.0, Float64(startRGB[2] + i * stepRGB[2]))))
                    )
                )
            )
        }
        return gradientColors
    }

    private func colorToRgb(color: Color): Array<Int64> {
        let colorUInt32: UInt32 = color.toUInt32()
        let red: Int64 = Int64((colorUInt32 >> 16) & 0xFF)
        let green: Int64 = Int64((colorUInt32 >> 8) & 0xFF)
        let blue: Int64 = Int64(colorUInt32 & 0xFF)
        return [red, green, blue]
    }

    private func rgb(red: Int64, green: Int64, blue: Int64): UInt32 {
        return (UInt32(red << 16) | UInt32(green << 8) | UInt32(blue))
    }
}
