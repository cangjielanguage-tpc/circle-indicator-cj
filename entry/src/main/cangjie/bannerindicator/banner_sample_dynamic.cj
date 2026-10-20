/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry.bannerindicator

import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r

let iconArrs: Array<AppResource> = [@r(app.media.p1), @r(app.media.p2), @r(app.media.p3), @r(app.media.p4)];

@Entry
@Component
class BannerSampleDynamic {
    var swiperController: SwiperController = SwiperController()
    var model: BannerModel =  BannerModel(this.swiperController)
    @State
    var index: Int32 = 0
    @State
    var count: Int32 = 4
    @State
    var enable: Bool = true
    @State
    var arr: Array<AppResource> = []

    protected override func aboutToAppear(): Unit {
        this.arr = iconArrs
        this.model
          .setFades(false)
          .setBackgroundColor(Color(0,0,0, alpha: 0.0))
          .setColor(Color.WHITE)
          .setHeight(6.0)
          .startAutoPlay()
      }

    func build() {
        Flex(FlexParams (direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center) ) {
            Stack(Alignment.Bottom ) {
                Swiper(this.swiperController) {
                     ForEach(this.arr, itemGeneratorFunc: {item: AppResource, _: Int64 =>
                         Image(item)
                          .objectFit(ImageFit.Cover)
                          .width(100.percent)
                          .height(440.lpx)
                    })

                }
                .loop(true)
                .indicator(false)
                .onTouch({event: TouchEvent =>
                    this.model.notifyTouch(event, this.index)
                })
                .onChange({index: Int32 =>
                    this.index = index
                })
                .enabled(this.enable)

                BannerIndicator(count: this.count, flingIndex: this.index, model: this.model )
           }

            Row() {
                Text("变为0个")
                  .onClick({evt =>
                    this.arr = []
                    this.count = 0
                    this.model.stopAutoPlay()
                    this.enable = false
                  })
                  .backgroundColor(0xd4d4d4)
                  .fontSize(15)
                  .padding(8)
                  .fontColor(Color.BLACK)
                Text("变为1个")
                  .onClick({evt =>
                    this.arr = [iconArrs[Int64(this.index)]]
                    this.count = 1
                    this.model.startAutoPlay()
                    this.enable = true
                  })
                  .backgroundColor(0xd4d4d4)
                  .fontSize(15)
                  .padding(8)
                  .fontColor(Color.BLACK)
                  .margin( left: 30, right: 30 )
                Text("变为4个")
                  .onClick( {evt =>
                    this.arr = iconArrs
                    this.count = 4
                    this.index = 0
                    this.model.startAutoPlay()
                    this.enable = true
                  })
                  .backgroundColor(0xd4d4d4)
                  .fontSize(15)
                  .padding(8)
                  .fontColor(Color.BLACK)
                }.margin( top: 50 )

        }
        .width(100.percent)
        .height(100.percent)
        .backgroundColor(0xa9a9a9)
    }

}