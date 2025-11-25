package ohos_app_cangjie_entry.view

internal import std.collection.ArrayList
internal import kit.UIKit.*
internal import ohos.component.*
internal import ohos.resource_manager.*
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.Consume
import ohos.state_macro_manage.State
import ohos.state_macro_manage.StorageLink
import ohos.state_macro_manage.r
internal import ohos.state_manage.*
internal import ohos_app_cangjie_entry.constants.BreakpointConstants
internal import ohos_app_cangjie_entry.constants.CommonConstants
internal import ohos_app_cangjie_entry.utils.BreakpointType
internal import ohos_app_cangjie_entry.viewmodel.ShopMenuData
internal import ohos_app_cangjie_entry.viewmodel.ShopMenuItem

@Component
class ShopMenu {

    @StorageLink["currentBreakpoint"] var currentBreakpoint: String = BreakpointConstants.BREAKPOINT_LG
    @State var tabsIndex: Int64 = 0
    @Consume["ifShowSides"] var ifShowSides: Bool
    @Consume["ifScroll"] var ifScroll: Bool
    @Consume["shopPageInfo"] var shopPageInfo: NavPathStack = NavPathStack()
    var bottomRectHeight: String = match (AppStorage.get<Int64>('bottomRectHeight')) {
        case Some(value) => value.toString() + "px"
        case None => "0px"
    }
    var topRectHeight: String = match (AppStorage.get<Int64>('topRectHeight')) {
        case Some(value) => value.toString() + "px"
        case None => "0px"
    }
    let shopMenuList: ArrayList<ShopMenuItem> = ShopMenuData().getMenuList()
    let scroller: Scroller = Scroller()
    let tabsController: TabsController = TabsController()
    let menuClassifyList: Array<String> = ["热销", "优惠", "招牌单品", "美味双拼", "精美小吃", "新品上架", "下单必点", "加料区"]


    func build() {
        Row {
            Column {
                ForEach(this.menuClassifyList, { item: String, index: Int64 =>
                    Text(item)
                        .height(@r(app.float.menu_height))
                        .fontColor(@r(app.color.sixty_black))
                        .textAlign(TextAlign.Center)
                        .fontSize(@r(app.float.ranking_font))
                        .onClick({ _ =>
                            this.tabsIndex = index
                            this.tabsController.changeIndex(Int32(index))
                        })
                })
            }
            .borderRadius(topRight: @r(app.float.enlarge_margin_left))
            .height(CommonConstants.FULL_PERCENT)
            .justifyContent(FlexAlign.Start)
            .width(if (this.ifShowSides) {
                BreakpointType(@r(app.float.menu_width_sm), @r(app.float.menu_width_md), @r(app.float.menu_width_lg)).getValue(this.currentBreakpoint)
            } else {
                BreakpointType(@r(app.float.menu_width_sm), @r(app.float.menu_width_lg), @r(app.float.menu_width_lg_show)).getValue(this.currentBreakpoint)
            })
            .backgroundColor(@r(app.color.swiper_choose_background))

            Scroll(this.scroller) {
                Column {
                    Swiper {
                        Image(@r(app.media.shopBanner1))
                        Image(@r(app.media.shopBanner2))
                    }
                    .indicator(false)
                    .itemSpace(CommonConstants.DEFAULT_SPACE)
                    .displayCount(if (this.ifShowSides) {
                        BreakpointType(Int32(1), Int32(1), Int32(2)).getValue(this.currentBreakpoint)
                    } else {
                        BreakpointType(Int32(1), Int32(2), Int32(2)).getValue(this.currentBreakpoint)
                    })
                    .margin(bottom: @r(app.float.margin_twelves))
                    List {
                        ForEach(this.menuClassifyList, { item: String, _: Int64 =>
                            ListItem {
                                List {
                                    ForEach(this.shopMenuList, { item: ShopMenuItem, _: Int64 =>
                                        ShopDish(shopMenuItem: item, showSelectButton: true)
                                    }, keyGeneratorFunc: { item: ShopMenuItem, index: Int64 =>
                                        item.getDishName() + index.toString()
                                    })
                                }
                            }
                        }, keyGeneratorFunc: { item: String, index: Int64 =>
                            item + index.toString()
                        })
                    }
                }
            }
            .onDidScroll({ _, _ =>
                this.ifScroll = true
            })
            .onReachStart({ =>
                this.ifScroll = false
            })
            .scrollBarWidth(0)
            .padding(left: @r(app.float.avatar_padding_left), right: if (this.ifShowSides) {
                BreakpointType(@r(app.float.padding_small), @r(app.float.padding_small), @r(app.float.common_padding)).getValue(this.currentBreakpoint)
            } else {
                BreakpointType(@r(app.float.padding_small), @r(app.float.common_padding), @r(app.float.common_padding)).getValue(this.currentBreakpoint)
            })
            .layoutWeight(1)
            .nestedScroll(NestedScrollOptions(NestedScrollMode.PARENT_FIRST, NestedScrollMode.SELF_FIRST))
        }
        .width(CommonConstants.FULL_PERCENT)
        .padding(top: @r(app.float.twelves_padding))
    }

}
