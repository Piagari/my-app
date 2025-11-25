package ohos_app_cangjie_entry.view

internal import std.collection.HashMap
internal import kit.UIKit.*
internal import ohos.base.Color
internal import ohos.component.*
internal import ohos.resource_manager.*
import ohos.state_macro_manage.Builder
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.Consume
import ohos.state_macro_manage.Prop
import ohos.state_macro_manage.State
import ohos.state_macro_manage.StorageLink
import ohos.state_macro_manage.r
internal import ohos.state_manage.*
internal import ohos_app_cangjie_entry.constants.BreakpointConstants
internal import ohos_app_cangjie_entry.constants.CommonConstants
internal import ohos_app_cangjie_entry.viewmodel.ShopMenuItem

@Component
class ShopDish {

    @StorageLink["currentBreakpoint"] var currentBreakpoint: String = BreakpointConstants.BREAKPOINT_LG
    @StorageLink["showPopUpChange"] var showPopUpChange: Bool = false
    @Consume["shopPageInfo"] var shopPageInfo: NavPathStack = NavPathStack()
    @Consume["ifShowShopDisplay"] var ifShowShopDisplay: Bool
    @Prop var shopMenuItem: ShopMenuItem
    @Prop var showSelectButton: Bool
    @State var showPop: Bool = false
    @State var showPopUp: Bool = false

    func screenChange() {
        if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG) {
            this.showPop = false
        }
    }

    func popUpChange() {
        if (!this.showPopUpChange) {
            this.showPopUp = false
        }
    }

    @Builder
    func popBuilder() {
        Column {
            ShopPop()
        }
    }

    @Builder
    func popUpBuilder() {
        ShopPop()
    }

    func getPopupOptions(): CustomPopupOptions {
        var options: CustomPopupOptions = CustomPopupOptions(builder: bind(this.popUpBuilder, this))
        return options
    }


    func build() {
        Row {
            Image(this.shopMenuItem.getDishImage())
                .width(@r(app.float.goods_width))
                .aspectRatio(1)
            Column {
                Text(this.shopMenuItem.getDishName())
                    .fontSize(@r(app.float.food_data_font))
                    .fontWeight(CommonConstants.FONT_WEIGHT_700)
                    .margin(bottom: getResourceLength(@r(app.float.favor_bottom)))
                Text(this.shopMenuItem.getDishTag())
                    .fontSize(@r(app.float.delivery_font))
                    .fontWeight(CommonConstants.FONT_WEIGHT_400)
                    .fontColor(@r(app.color.currency_symbol))
                    .margin(bottom: getResourceLength(@r(app.float.favor_bottom)))
                Text(this.shopMenuItem.getDishProfile())
                    .fontSize(@r(app.float.delivery_font))
                    .fontWeight(CommonConstants.FONT_WEIGHT_400)
                    .fontColor(@r(app.color.sixty_black))
                    .margin(bottom: getResourceLength(@r(app.float.profile_margin_bottom)))
                Row {
                    Text(@r(app.string.currency_symbol))
                        .fontSize(@r(app.float.add_cart_font))
                        .fontWeight(CommonConstants.FONT_WEIGHT_400)
                        .margin(right: getResourceLength(@r(app.float.filtering_padding_lr)))
                    Text(this.shopMenuItem.getDishPrice())
                        .fontSize(@r(app.float.price_font))
                        .fontWeight(CommonConstants.FONT_WEIGHT_400)
                        .margin(right: getResourceLength(@r(app.float.price_margin_dish)))
                    Text(CommonConstants.CURRENCY_SYMBOL + " " + this.shopMenuItem.getDishOriginalPrice())
                        .fontSize(@r(app.float.add_cart_font))
                        .fontWeight(CommonConstants.FONT_WEIGHT_400)
                        .decoration(decorationType: TextDecorationType.LineThrough, color: @r(app.color.forty_black))
                        .fontColor(@r(app.color.forty_black))
                    Blank()
                    Text(@r(app.string.select_specification))
                        .fontSize(@r(app.float.delivery_font))
                        .fontWeight(CommonConstants.FONT_WEIGHT_400)
                        .fontColor(Color.WHITE)
                        .backgroundColor(@r(app.color.currency_symbol))
                        .borderRadius(getResourceLength(@r(app.float.text_radius)))
                        .padding(top: getResourceLength(@r(app.float.back_margin_bottom)), bottom: getResourceLength(@r(app.float.back_margin_bottom)), left: getResourceLength(@r(app.float.filtering_margin_right)), right: getResourceLength(@r(app.float.filtering_margin_right)))
                        .visibility(if (this.showSelectButton && this.shopMenuItem.getDishAddOrChoice() == 1) { Visibility.Visible } else { Visibility.None })
                        .onClick({ _ =>
                            if (this.currentBreakpoint != BreakpointConstants.BREAKPOINT_LG) {
                                this.showPop = true
                            } else {
                                this.showPopUp = true
                                this.showPopUpChange = true
                            }
                        })
                        .bindSheet(this.showPop, this.popBuilder)
                        .bindPopup(show: this.showPopUp, popup: this.getPopupOptions())
                    Text(@r(app.string.add_symbol))
                        .fontSize(@r(app.float.delivery_font))
                        .fontWeight(CommonConstants.FONT_WEIGHT_400)
                        .fontColor(Color.WHITE)
                        .backgroundColor(@r(app.color.currency_symbol))
                        .borderRadius(getResourceLength(@r(app.float.nine_radius)))
                        .width(@r(app.float.search_width))
                        .height(@r(app.float.search_width))
                        .textAlign(TextAlign.Center)
                        .visibility(if (this.showSelectButton && this.shopMenuItem.getDishAddOrChoice() == 0) { Visibility.Visible } else { Visibility.None })
                }
                .width(CommonConstants.FULL_PERCENT)
            }
            .padding(left: getResourceLength(@r(app.float.back_image_right)))
            .alignItems(HorizontalAlign.Start)
            .layoutWeight(1)
        }
        .onClick({ _: ClickEvent =>
            // 导航到菜品详情页
            this.ifShowShopDisplay = false
            this.shopPageInfo.pushPath(NavPathInfo(CommonConstants.ROUTE_DISH_DETAILS, "", None<(PopInfo) -> Unit>))
        })
        .margin(bottom: getResourceLength(@r(app.float.margin_twelves)))
        .width(CommonConstants.FULL_PERCENT)
    }

}
