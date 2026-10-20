/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry.scrolltabsindicator

import ohos.state_macro_manage.*

@Entry
@Component
public class ScrollTabsIndicatorDefault {
  private var text: Array<String> = ["Calendar", "Camera", "Alarms", "Location", "Location"]
  private var icons: Array<IconItem> = []
  public var controller: TabsController = TabsController()
  @State var model: ScrollTabsModel = ScrollTabsModel().setController(this.controller)
  @State var model2: ScrollTabsModel = ScrollTabsModel().setController(this.controller)
  @State var model3: ScrollTabsModel = ScrollTabsModel().setController(this.controller)
  @State var index: Int64 = 0

  @Builder func SquareText(idx: Int64) {
    Flex(FlexParams( direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center )) {

      Text(this.text[idx]).fontSize(40).textAlign(TextAlign.Center)

    }.height(100.percent).width(100.percent)
    .padding(15)
  }

  protected override func aboutToAppear(): Unit {
    let icon1: IconItem = IconItem( normal: @r(app.media.alarms_normal), selected: @r(app.media.alarms_selected) )
    let icon2: IconItem = IconItem(
        normal: @r(app.media.calendar_normal),
        selected: @r(app.media.calendar_selected),
        index: 1
      )

    let icon3: IconItem = IconItem( normal: @r(app.media.camera_normal), selected: @r(app.media.camera_selected) )
    let icon4: IconItem = IconItem(
        normal: @r(app.media.location_normal),
        selected: @r(app.media.location_selected)
      )
    let icon5: IconItem = IconItem(
        normal: @r(app.media.location_normal),
        selected: @r(app.media.location_selected)
      )
    this.icons = [icon1, icon2, icon3, icon4, icon5]

    this.model.setSnap(false)
      .setIcons(this.icons)
      .setShowDivider(true)
      .setSelectedTextColor(Color(0x292626))
      .setBackgroundColor(Color(0xdddddd))

    this.model2.setSnap(false)
      .setShowDivider(true)
      .setBackgroundColor(Color(0xdddddd))
      .setSelectedTextColor(Color(0x292626))


    this.model3.setSnap(false)
      .setUnselectedTextColor(Color(0xffffff))
      .setShowDivider(false)
      .setBackgroundColor(Color(0x000000))
      .setSelectedTextColor(Color(0xffffff))
      .setCursorColor(Color(0x2894ff))
      .setDividerColor(Color(0x2894ff))
  }

  func build() {
    Column() {
      ScrollTabsIndicator( itemIndex: this.index, model: this.model, titles: this.text )
      ScrollTabsIndicator( itemIndex: this.index, model: this.model2, titles: this.text )
      ScrollTabsIndicator( itemIndex: this.index, model: this.model3, titles: this.text )

      Tabs(this.controller, Int32(this.index) ) {
        TabContent() {
          this.SquareText(0)
        }

        TabContent() {
          this.SquareText(1)
        }

        TabContent() {
          this.SquareText(2)
        }

        TabContent() {
          this.SquareText(3)
        }

        TabContent() {
          this.SquareText(4)
        }
      }
      .width(100.percent).height(80.percent)
      .onChange({idx=>
        this.index = Int64(idx)
      })
      .onTouch({event: TouchEvent =>
        this.model.notifyTouch(event, this.index)
      })

    }
    .width(100.percent)
    .height(100.percent)
    .backgroundColor(Color(0xffffff))


  }
}
