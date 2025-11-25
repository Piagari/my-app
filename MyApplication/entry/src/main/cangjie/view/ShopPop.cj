package ohos_app_cangjie_entry.view

internal import kit.UIKit.*
internal import ohos.base.Color
internal import ohos.component.*
internal import ohos.resource_manager.*
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.StorageLink
import ohos.state_macro_manage.r
internal import ohos.state_manage.*
internal import ohos_app_cangjie_entry.constants.BreakpointConstants
internal import ohos_app_cangjie_entry.constants.CommonConstants
internal import ohos_app_cangjie_entry.viewmodel.ShopMenuData

@Component
class ShopPop {
    @StorageLink["currentBreakpoint"] var currentBreakpoint: String = BreakpointConstants.BREAKPOINT_LG
    @StorageLink["showPopUpChange"] var showPopUpChange: Bool = false
    let shopMenuItem: ShopMenuItem = ShopMenuData().getMenuList()[0]

    func build() {
        Column {
            if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG) {
                Row {
                    Text(@r(app.string.select_specification))
                        .fontSize(@r(app.float.delicious_font))
                        .lineHeight(@r(app.float.specification_line_height))
                        .fontWeight(CommonConstants.FONT_WEIGHT_700)
                    Image(@r(app.media.ic_public_close_pop))
                        .width(@r(app.float.tx1_width))
                        .height(@r(app.float.tx1_width))
                        .onClick({ _ =>
                            this.showPopUpChange = false
                        })
                }
                .width(CommonConstants.FULL_PERCENT)
                .justifyContent(FlexAlign.SpaceBetween)
                .margin(
                    top: getResourceLength(@r(app.float.margin_small)),
                    bottom: getResourceLength(@r(app.float.eight_padding))
                )
            }

            Row {
                Image(@r(app.media.MenuGoods1))
                    .width(@r(app.float.goods_width))
                    .aspectRatio(1)
                Column {
                    Text(this.shopMenuItem.getDishName())
                        .fontSize(@r(app.float.food_data_font))
                        .fontWeight(CommonConstants.FONT_WEIGHT_700)
                        .margin(
                            bottom: getResourceLength(@r(app.float.flag_margin_right))
                        )
                    Text(this.shopMenuItem.getDishTag())
                        .fontSize(@r(app.float.delivery_font))
                        .fontWeight(CommonConstants.FONT_WEIGHT_400)
                        .fontColor(@r(app.color.currency_symbol))
                        .margin(
                            bottom: getResourceLength(@r(app.float.flag_margin_right))
                        )
                    Text(this.shopMenuItem.getDishProfile())
                        .fontSize(@r(app.float.delivery_font))
                        .fontWeight(CommonConstants.FONT_WEIGHT_400)
                        .fontColor(@r(app.color.sixty_black))
                        .margin(
                            bottom: getResourceLength(@r(app.float.swiper_margin_bottom))
                        )
                    Row {
                        Text(@r(app.string.currency_symbol))
                            .fontSize(@r(app.float.add_cart_font))
                            .fontWeight(CommonConstants.FONT_WEIGHT_400)
                            .margin(
                                right: getResourceLength(@r(app.float.back_margin_bottom))
                            )
                        Text(this.shopMenuItem.getDishPrice())
                            .fontSize(@r(app.float.plants_language_font))
                            .fontWeight(CommonConstants.FONT_WEIGHT_400)
                            .margin(
                                right: getResourceLength(@r(app.float.price_margin_dish))
                            )
                        Text(CommonConstants.CURRENCY_SYMBOL + " " + this.shopMenuItem.getDishOriginalPrice())
                            .fontSize(@r(app.float.add_cart_font))
                            .fontWeight(CommonConstants.FONT_WEIGHT_400)
                            .decoration(decorationType: TextDecorationType.LineThrough, color: @r(app.color.forty_black))
                            .fontColor(@r(app.color.forty_black))
                    }
                    .width(CommonConstants.FULL_PERCENT)
                }
                .padding(
                    left: getResourceLength(@r(app.float.eight_padding))
                )
                .alignItems(HorizontalAlign.Start)
                .layoutWeight(1)
            }
            .margin(
                bottom: getResourceLength(@r(app.float.margin_small))
            )

            Row {
                Text(@r(app.string.count))
                    .fontSize(@r(app.float.add_cart_font))
                    .fontWeight(CommonConstants.FONT_WEIGHT_700)
                Blank()
                Row {
                    Text(@r(app.string.minuses))
                    TextInput(text: "1", placeholder: "", controller: TextInputController())
                        .backgroundColor(@r(app.color.five_white))
                        .width(CommonConstants.FULL_PERCENT)
                        .fontSize(@r(app.float.delivery_font))
                        .fontWeight(CommonConstants.FONT_WEIGHT_400)
                        .padding(
                            top: getResourceLength(@r(app.float.filtering_padding_tb)),
                            bottom: getResourceLength(@r(app.float.filtering_padding_tb)),
                            right: getResourceLength(@r(app.float.avatar_padding_left)),
                            left: getResourceLength(@r(app.float.avatar_padding_left))
                        )
                        .height(@r(app.float.search_width))
                        .borderRadius(0)
                        .margin(
                            left: getResourceLength(@r(app.float.flag_margin_right)),
                            right: getResourceLength(@r(app.float.flag_margin_right))
                        )
                    Text(@r(app.string.add_symbol))
                }
            }
            .width(CommonConstants.FULL_PERCENT)
            .margin(
                bottom: getResourceLength(@r(app.float.margin_small))
            )

            Column {
                Text(@r(app.string.tastes))
                    .fontSize(@r(app.float.add_cart_font))
                    .fontWeight(CommonConstants.FONT_WEIGHT_700)
                    .alignSelf(ItemAlign.Start)
                    .margin(
                        bottom: getResourceLength(@r(app.float.eight_padding))
                    )
                Row {
                    Text(@r(app.string.not_spicy))
                        .width(CommonConstants.TWENTY_FOUR_PERCENT)
                        .fontSize(@r(app.float.delivery_font))
                        .height(@r(app.float.food_padding_left))
                        .textAlign(TextAlign.Center)
                        .borderColor(@r(app.color.swiper_choose_background))
                        .borderWidth(1)
                        .borderStyle(BorderStyle.Solid)
                        .borderRadius(@r(app.float.text_margin_bottom))
                }
                .width(CommonConstants.FULL_PERCENT)
                .justifyContent(FlexAlign.SpaceBetween)
            }
            .margin(
                bottom: getResourceLength(@r(app.float.margin_small))
            )

            Text(@r(app.string.chosen))
                .fontColor(Color.WHITE)
                .fontWeight(CommonConstants.FONT_WEIGHT_700)
                .fontSize(@r(app.float.reviews_font))
                .textAlign(TextAlign.Center)
                .width(CommonConstants.FULL_PERCENT)
                .backgroundColor(@r(app.color.currency_symbol))
                .borderRadius(@r(app.float.line_height))
                .height(@r(app.float.tx2_width))
        }
        .padding(
            left: getResourceLength(@r(app.float.padding_small)),
            right: getResourceLength(@r(app.float.padding_small)),
            bottom: getResourceLength(@r(app.float.padding_small))
        )
    }

}
