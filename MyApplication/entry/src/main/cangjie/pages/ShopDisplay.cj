package ohos_app_cangjie_entry.pages

internal import kit.UIKit.*
internal import ohos.base.Color
internal import ohos.component.*
internal import ohos.resource_manager.*
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.Consume
import ohos.state_macro_manage.StorageLink
import ohos.state_macro_manage.Provide
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Builder
import ohos.state_macro_manage.r
internal import ohos.state_manage.*
internal import ohos_app_cangjie_entry.constants.BreakpointConstants
internal import ohos_app_cangjie_entry.constants.CommonConstants
internal import ohos_app_cangjie_entry.utils.BreakpointType
import ohos_app_cangjie_entry.view.ShopHeader
import ohos_app_cangjie_entry.view.ShopOrderList
import ohos_app_cangjie_entry.view.ShopSideBar
internal import ohos.component.CJEntry
internal import ohos.component.loadNativeView

@Component
class ShopDisplay {

    @StorageLink["currentBreakpoint"] var currentBreakpoint: String = BreakpointConstants.BREAKPOINT_LG
    @StorageLink["windowTop"] var windowTop: Float64 = 0.0
    @StorageLink["windowBottom"] var windowBottom: Float64 = 0.0
    @Provide["shopPageInfo"] var shopPageInfo: NavPathStack = NavPathStack()
    @Consume["ifShowShopDisplay"] var ifShowShopDisplay: Bool
    @Consume["ifShowSides"] var ifShowSides: Bool
    @Consume["pageInfo"] var pageInfo: NavPathStack
    @StorageLink["payWidth"] var payWidth: Float64 = 0.0
    let scroller: Scroller = Scroller()

    @Builder
    func dishDetailsBuilder(route: String) {
        if (route == CommonConstants.ROUTE_DISH_DETAILS) {
            DishDetails()
        } else {
            Blank()
        }
    }

    func build() {
        Stack {
            Navigation(this.shopPageInfo) {
                Stack {
                    Scroll(this.scroller) {
                        Flex(FlexParams(
                            direction: if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG && !this.ifShowSides) {
                                FlexDirection.Row
                            } else {
                                FlexDirection.Column
                            },
                            justifyContent: FlexAlign.Start
                        )) {
                            Column {
                                ShopHeader()
                            }
                            .visibility(if (this.currentBreakpoint != BreakpointConstants.BREAKPOINT_LG || this.ifShowSides) {
                                Visibility.Visible
                            } else {
                                Visibility.None
                            })
                            Column {
                                ShopSideBar()
                            }
                            .width(CommonConstants.THIRTY_SEVEN_PERCENT)
                            .flexShrink(0)
                            .visibility(if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG && !this.ifShowSides) {
                                Visibility.Visible
                            } else {
                                Visibility.None
                            })
                            Column {
                                ShopOrderList()
                            }
                            .height(CommonConstants.FULL_PERCENT)

                            Row {
                                Image(@r(app.media.icon_back))
                                    .width(@r(app.float.common_image))
                                    .aspectRatio(1)
                                    .margin(
                                        top: getResourceLength(@r(app.float.back_margin_top)),
                                        left: getResourceLength(@r(app.float.common_margin))
                                    )
                                    .onClick { _ =>
                                        this.pageInfo.pop()
                                        if (this.ifShowSides) {
                                            this.ifShowSides = false
                                        }
                                    }
                                Image(@r(app.media.ic_public_enlarge))
                                    .width(@r(app.float.common_image))
                                    .aspectRatio(1)
                                    .margin(
                                        top: getResourceLength(@r(app.float.back_margin_top)),
                                        left: getResourceLength(@r(app.float.enlarge_margin_left))
                                    )
                                    .onClick { _ =>
                                        this.ifShowSides = false
                                    }
                                    .visibility(if (this.ifShowSides && this.currentBreakpoint != BreakpointConstants.BREAKPOINT_SM) {
                                        Visibility.Visible
                                    } else {
                                        Visibility.None
                                    })
                                Image(@r(app.media.ic_public_reduce))
                                    .width(@r(app.float.common_image))
                                    .aspectRatio(1)
                                    .margin(
                                        top: getResourceLength(@r(app.float.back_margin_top)),
                                        left: getResourceLength(@r(app.float.enlarge_margin_left))
                                    )
                                    .onClick { _ =>
                                        this.ifShowSides = true
                                    }
                                    .visibility(if (!this.ifShowSides && this.currentBreakpoint != BreakpointConstants.BREAKPOINT_SM) {
                                        Visibility.Visible
                                    } else {
                                        Visibility.None
                                    })
                            }
                            .width(CommonConstants.FULL_PERCENT)
                            .backgroundColor(@r(app.color.shop_background))
                            .visibility(if (this.currentBreakpoint != BreakpointConstants.BREAKPOINT_LG || this.ifShowSides) {
                                Visibility.Visible
                            } else {
                                Visibility.None
                            })
                            .position(x: 0, y: this.windowTop)
                        }
                        .layoutWeight(1)
                    }
                    .scrollBar(BarState.Off)
                }
                .alignContent(Alignment.Top)
            }
            .width(CommonConstants.FULL_PERCENT)
            .hideTitleBar(true)
            .hideToolBar(true)
            .navDestination(bind<String>(this.dishDetailsBuilder, this))
            .mode(NavigationMode.Stack)

            Row(12) {
                Column(6) {
                    Text(@r(app.string.estimated_delivery))
                        .fontColor(Color(0xFFFEFEFF))
                        .fontSize(@r(app.float.delivery_font))
                        .fontWeight(CommonConstants.FONT_WEIGHT_600)
                    Text(@r(app.string.shop_amounts))
                        .fontColor(Color.WHITE)
                        .fontSize(@r(app.float.amounts_font))
                        .fontWeight(CommonConstants.FONT_WEIGHT_700)
                }
                Column(4) {
                    Text(@r(app.string.send_from))
                        .fontColor(Color(0xFFE0E4F8))
                        .fontSize(@r(app.float.send_font))
                        .fontWeight(CommonConstants.FONT_WEIGHT_600)
                    Text("极速专送")
                        .fontColor(Color(0xCCFFFFFF))
                        .fontSize(12)
                }
            }
            .padding(
                left: getResourceLength(@r(app.float.common_padding)),
                right: getResourceLength(@r(app.float.common_padding)),
                top: 14.vp,
                bottom: 14.vp
            )
            .backgroundColor(Color(0xCC1F2030))
            .borderRadius(32)
            .shadow(radius: 24, color: Color(0x25000000))
            .alignSelf(ItemAlign.End)
            .margin(
                top: 20.vp,
                right: BreakpointType(
                    getResourceLength(@r(app.float.common_padding)),
                    getResourceLength(@r(app.float.enlarge_margin_left)),
                    getResourceLength(@r(app.float.enlarge_margin_left))
                ).getValue(this.currentBreakpoint)
            )
            .width(if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_SM) {
                CommonConstants.FULL_PERCENT
            } else {
                320.vp
            })
            .visibility(if (this.ifShowShopDisplay) {
                Visibility.Visible
            } else {
                Visibility.None
            })
        }
        .alignContent(Alignment.Bottom)
        .width(CommonConstants.FULL_PERCENT)
        .height(CommonConstants.FULL_PERCENT)
    }

}

@Entry
@Component
class ShopDisplayPage {
    @Provide["pageInfo"] var pageInfo: NavPathStack = NavPathStack()
    @Provide["ifShowSides"] var ifShowSides: Bool = false
    @Provide["ifShowShopDisplay"] var ifShowShopDisplay: Bool = true

    func build() {
        Column {
            ShopDisplay()
        }
        .width(CommonConstants.FULL_PERCENT)
        .height(CommonConstants.FULL_PERCENT)
    }
}

public func shopDisplayEntry(): Bool {
    let view = ShopDisplayPage(Option<CustomView>.None)
    loadNativeView(view)
}

let A_P_SHOP_DISPLAY = CJEntry.getInstance().registerEntry("ShopDisplay", shopDisplayEntry)
