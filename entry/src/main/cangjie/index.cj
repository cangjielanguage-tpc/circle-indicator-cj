package ohos_app_cangjie_entry

internal import ohos.base.*
internal import ohos.component.*
internal import ohos.state_manage.*
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Component
internal import ohos.router.Router
internal import ohos.hilog.Hilog
internal import ohos_app_cangjie_entry.utils.*
internal import ohos_app_cangjie_entry.bannerindicator.*


@Entry
@Component
class EntryView {
    var sample: Array<RouterType> = [
         RouterType("BannerIndicator Test", "BannerTestList"),
         RouterType("LineIndicator Test", "LineTestList"),
         RouterType("BadgeFixTabsIndicator Test", "BadgeFixTabsList"),
         RouterType("BottomTabsIndicator Test", "BottomTabsTestList"),
         RouterType("CircleIndicator Test", "CircleTestList"),
         RouterType("CapsuleFixTabsIndicator Test", "CapsuleFixTabsTestList"),
         RouterType("FixTabsIndicator Test", "FixTabsList"),
         RouterType("MagicScrollTabsIndicator Test", "MagicScrollTabsList"),
         RouterType("IconIndicator Test", "IconList"),
         RouterType("ScrollTabsIndicator Test", "ScrollTabsList"),
         RouterType("SpringScrollTabsIndicator Test", "SpringTabsList"),
         RouterType("TriangularIndicator Test", "TriangularTabsList"),
         RouterType("TitleIndicator Test", "TitleList")

  ]

    func build() {
        Stack(Alignment.TopStart){
            Column() {
                Text("CircleIndicator 示例")
                .fontSize(15)
                .width(100.percent)
                .textAlign(TextAlign.Center)
                .fontColor(Color.WHITE)
                .height(50)
                .backgroundColor(Color(0x666060)).margin(bottom: 10)

                List( space: 20, initialIndex: 0 ) {
                    ForEach(this.sample, itemGeneratorFunc: {item: RouterType, _:Int64 =>
                        ListItem() {
                            Text("${item.title}")
                            .width(100.percent).height(50).fontSize(16)
                            .textAlign(TextAlign.Center).borderRadius(10).backgroundColor(0xFFFFFF)
                             .onClick({ _ =>
                                Router.push(url: item.page)
                            })
                         }
                    })
                }.id("list")
                .listDirection(Axis.Vertical)
                .scrollBar(BarState.Off)
                .divider(strokeWidth: 2.px, color: Color(0xFFFFFF), startMargin: 10.px, endMargin: 10.px) // 每行之间的分界线
                .edgeEffect(EdgeEffect.Spring)
                .onScrollIndex({firstIndex: Int32, lastIndex: Int32 =>
                        BaseLog.info("first" + firstIndex.toString())
                        BaseLog.info("last" + lastIndex.toString())
                      })
                .width(90.percent)
                }
            .width(100.percent)
            .height(100.percent)
            .backgroundColor(0xDCDCDC)
            .padding(top: 5.px,bottom: 200.px)
        }
    }
}
