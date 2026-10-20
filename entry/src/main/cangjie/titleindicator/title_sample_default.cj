/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package ohos_app_cangjie_entry.titleindicator

import ohos.state_macro_manage.*
import ohos.state_manage.*

@Entry
@Component
public class TitlesSampleDefault {
  var tabsController: TabsController = TabsController()
  @State
  var model: TitleModel = TitleModel().setController(this.tabsController)
  var titles: Array<String> = ["This", "Is", "A", "Test"]
  @State
  var index: Int64 = 0

  @Builder
  func makeTabContent(idx: Int64) {
    TabContent() {
      Stack() {
        Text(this.calcText(this.titles[idx])).fontSize(68).fontColor(0x777777).margin( right: 8, left: 8 )
      }.width(100.percent).height(100.percent)
    }.width(100.percent).height(100.percent)
  }

  func build() {
    Flex(FlexParams( direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center )) {
      TitleIndicator(titles: this.titles, itemIndex: this.index, model: this.model )
      Tabs(this.tabsController ) {
        this.makeTabContent(0)
        this.makeTabContent(1)
        this.makeTabContent(2)
        this.makeTabContent(3)
      }
      .width(100.percent)
      .height(100.percent)
      .onChange({index=>
        this.index = Int64(index)
      })
      .barHeight(0)
      .onTouch({event: TouchEvent =>
        this.model.notifyTouch(event, this.index)
      })
    }.width(100.percent).height(100.percent)
  }

  protected override func aboutToAppear(): Unit {
    this.model
      .setBackgroundColor(Color(0xcccccc))
      .setOnCenterItemClickListener({index: Int64 =>
        PromptAction.showToast( message: "You clicked the center title!" )
      })
      .setChangeListener({index: Int64 =>
        PromptAction.showToast( message: "Changed to page ${index}")
      })
  }

  func calcText(text: String): String {
    var arr: Array<String> = Array<String>(20, repeat: text)
    return String.join(arr)
  }
}
