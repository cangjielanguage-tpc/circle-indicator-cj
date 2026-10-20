/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

public class BannerModel {
    private static let DEFAULT_HEIGHT: Float64 = 8.0

    private static let DEFAULT_WIDTH = 480.0

    private static let DEFAULT_AUTO_PLAY_TIME = 4000

    private static let DEFAULT_FADE_DELAY = 300

    private static let DEFAULT_FADE_LENGTH = 400

    private var height: Float64 = DEFAULT_HEIGHT

    private var width: Float64 = DEFAULT_WIDTH

    private var backgroundColor: Color = Color(0xffaaaaaa)

    private var swiperController: ?SwiperController = None

    private var color: Color = Color(0x33B5E5)

    private var autoPlay: Bool = false

    private var autoPlayTime = DEFAULT_AUTO_PLAY_TIME

    private var fades = true

    private var fadeDelay = DEFAULT_FADE_DELAY

    private var fadeLength = DEFAULT_FADE_LENGTH

    private var notifyPlay: ?(status: Bool) -> Unit = {status: Bool => }

    private var notifyFades: ?(fades: Bool) -> Unit = {fades: Bool => }

    private var onPageTouch: (event: TouchEvent, currentIndicator: Int32) -> Unit = {
        event: TouchEvent, currentIndicator: Int32 =>
    }

    public init(swiperController: ?SwiperController) {
        this.swiperController = swiperController
        try {
            let displayClass: Display = getDefaultDisplaySync()
            this.width = px2vp(LengthType.px(Float64(displayClass.width))).getOrThrow().value
        } catch (exception: Exception) {
            Hilog.error(0, "circleIndicator4cj",
                "Failed to obtain the default display object. Code: ${exception.toString()}")
        }
    }

    public func setHeight(height: Float64): BannerModel {
        this.height = height
        return this
    }

    public func getHeight(): Float64 {
        return this.height
    }

    public func setWidth(width: Float64): BannerModel {
        this.width = width
        return this
    }

    public func getWidth(): Float64 {
        return this.width
    }

    public func setBackgroundColor(backgroundColor: Color): BannerModel {
        this.backgroundColor = backgroundColor
        return this
    }

    public func getBackgroundColor(): Color {
        return this.backgroundColor
    }

    public func getSwiperController(): ?SwiperController {
        return this.swiperController
    }

    public func setOnPageTouchListener(onPageTouch: (event: TouchEvent, currentIndex: Int32) -> Unit): Unit  {
        this.onPageTouch = onPageTouch
    }

    public func notifyTouch(event: TouchEvent, currentIndex: Int32): Unit  {
        this.onPageTouch(event, currentIndex)
    }

    public func setColor(color: Color): BannerModel {
        this.color = color
        return this
    }

    public func getColor(): Color  {
        return this.color
    }

    public func startAutoPlay(): Unit {
        this.autoPlay = true
        if (let Some(notifyPlay) <- this.notifyPlay) {
            notifyPlay(true)
        }
    }

    public func stopAutoPlay(): Unit {
        this.autoPlay = false
        if (let Some(notifyPlay) <- this.notifyPlay) {
            notifyPlay(false)
        }
    }

    public func isAutoPlay(): Bool {
        return this.autoPlay
    }

    public func setAutoPlayTime(autoPlayTime: Int64): BannerModel {
        if(autoPlayTime <= 0) {
            this.autoPlayTime = DEFAULT_AUTO_PLAY_TIME
        } else {
            this.autoPlayTime = autoPlayTime
        }

        return this
    }

    public func getAutoPlayTime(): Int64 {
        return this.autoPlayTime
    }

    public func setFades(fades: Bool): BannerModel {
        if (this.fades != fades && this.notifyFades.isSome()) {
           this.notifyFades()(fades)
        }
        this.fades = fades
        return this
    }

    public func isFades(): Bool {
        return this.fades
    }

    public func setFadeDelay(fadeDelay: Int64): BannerModel {
        this.fadeDelay = fadeDelay
        return this
    }

    public func getFadeDelay(): Int64 {
        return this.fadeDelay
    }

    public func setFadeLength(fadeLength: Int64): BannerModel {
        this.fadeLength = fadeLength
        return this
    }

    public func getFadeLength(): Int64 {
        return this.fadeLength
    }

    public func setNotifyPlayListener(callback: (status: Bool) -> Unit): Unit {
        this.notifyPlay = callback
    }

    public func setNotifyFadesListener(callback: (fades: Bool) -> Unit): Unit {
        this.notifyFades = callback
    }

}