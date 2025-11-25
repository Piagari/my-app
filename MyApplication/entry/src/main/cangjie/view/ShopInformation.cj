package ohos_app_cangjie_entry.view

internal import kit.UIKit.*
internal import ohos.base.Color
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
internal import ohos_app_cangjie_entry.utils.formatRating
internal import ohos_app_cangjie_entry.viewmodel.ShopInformation

@Component
public class ShopHeader {

    let shopInformation: ShopInformation = ShopInformation()
    @StorageLink["currentBreakpoint"] var currentBreakpoint: String = BreakpointConstants.BREAKPOINT_LG
    @Consume["ifShowSides"] var ifShowSides: Bool
    @Consume["pageInfo"] var pageInfo: NavPathStack

    func build() {
        Stack(Alignment.TopStart) {
            Image(@r(app.media.shopHeaderImage))
                .width(CommonConstants.FULL_PERCENT)
                .objectFit(ImageFit.Cover)
                .height(@r(app.float.head_image_height))

            Column {
                Row {
                    Column {
                        Row {
                            Text(this.shopInformation.getShopName())
                                .fontWeight(CommonConstants.FONT_WEIGHT_700)
                                .fontSize(@r(app.float.delicious_font))
                        }
                        .margin(bottom: getResourceLength(@r(app.float.margin_food)))

                        Row {
                            Text("${this.shopInformation.getShopRating()}")
                                .fontColor(@r(app.color.currency_symbol))
                                .fontSize(@r(app.float.tabs_font))
                                .fontWeight(CommonConstants.FONT_WEIGHT_700)
                                .margin(right: getResourceLength(@r(app.float.favor_bottom)))
                            Text(this.shopInformation.getShopProfile())
                                .fontColor(@r(app.color.sixty_black))
                                .fontSize(@r(app.float.delivery_font))
                                .fontWeight(CommonConstants.FONT_WEIGHT_400)
                        }
                        .margin(bottom: getResourceLength(@r(app.float.tabs_padding_tb)))

                        Row {
                            Text(this.shopInformation.getShopRanking())
                                .fontWeight(CommonConstants.FONT_WEIGHT_400)
                                .fontColor(@r(app.color.currency_symbol))
                                .fontSize(@r(app.float.filtering_font))
                                .backgroundColor(@r(app.color.orange_background))
                                .padding(getResourceLength(@r(app.float.filtering_padding_lr)))
                                .borderRadius(getResourceLength(@r(app.float.orange_border)))
                        }
                    }
                    .alignItems(HorizontalAlign.Start)

                    Blank()
                    Image(@r(app.media.shopPicture))
                        .width(@r(app.float.enlarge_dish_margin_left))
                        .aspectRatio(1)
                }
                .width(CommonConstants.FULL_PERCENT)
                .margin(bottom: getResourceLength(@r(app.float.favor_bottom)))

                Row {
                    Text(this.shopInformation.getShopAnnouncements())
                        .fontColor(@r(app.color.sixty_black))
                        .fontSize(@r(app.float.delivery_font))
                        .fontWeight(CommonConstants.FONT_WEIGHT_400)
                        .layoutWeight(1)
                }
                .width(CommonConstants.FULL_PERCENT)
                .margin(bottom: getResourceLength(@r(app.float.five_margin)))

                Row {
                    ForEach(this.shopInformation.getShopTags(), { item: String, _: Int64 =>
                        Text(item)
                            .fontColor(@r(app.color.shop_tags))
                            .fontSize(@r(app.float.filtering_font))
                            .fontWeight(CommonConstants.FONT_WEIGHT_400)
                            .borderColor(@r(app.color.shop_tags))
                            .borderWidth(@r(app.float.border_width))
                            .borderRadius(getResourceLength(@r(app.float.add_cart_border)))
                            .padding(
                                top: getResourceLength(@r(app.float.filtering_padding_tb)),
                                bottom: getResourceLength(@r(app.float.filtering_padding_tb)),
                                left: getResourceLength(@r(app.float.flag_margin_right)),
                                right: getResourceLength(@r(app.float.flag_margin_right))
                            )
                            .margin(right: getResourceLength(@r(app.float.flag_margin_right)))
                    })
                }
            }
            .margin(top: getResourceLength(@r(app.float.shop_margin_top)))
            .alignItems(HorizontalAlign.Start)
            .borderRadius(
                topLeft: getResourceLength(@r(app.float.img_choose_width)),
                topRight: getResourceLength(@r(app.float.img_choose_width))
            )
            .width(CommonConstants.FULL_PERCENT)
            .backgroundColor(Color.WHITE)
            .padding(
                top: getResourceLength(@r(app.float.padding_small)),
                left: if (this.ifShowSides) {
                    BreakpointType(@r(app.float.padding_small), @r(app.float.padding_small), @r(app.float.common_padding)).getValue(this.currentBreakpoint)
                } else {
                    BreakpointType(@r(app.float.padding_small), @r(app.float.common_padding), @r(app.float.common_padding)).getValue(this.currentBreakpoint)
                },
                right: if (this.ifShowSides) {
                    BreakpointType(@r(app.float.padding_small), @r(app.float.padding_small), @r(app.float.common_padding)).getValue(this.currentBreakpoint)
                } else {
                    BreakpointType(@r(app.float.padding_small), @r(app.float.common_padding), @r(app.float.common_padding)).getValue(this.currentBreakpoint)
                }
            )
        }
    }

}
@Component
public class ShopSideBar {

    let shopInformation: ShopInformation = ShopInformation()
    @StorageLink["currentBreakpoint"] var currentBreakpoint: String = BreakpointConstants.BREAKPOINT_LG
    @StorageLink["windowTop"] var windowTop: Float64 = 0.0
    @StorageLink["windowBottom"] var windowBottom: Float64 = 0.0
    @Consume["ifShowSides"] var ifShowSides: Bool
    @Consume["pageInfo"] var pageInfo: NavPathStack

    func build() {
        Stack {
            Image(@r(app.media.shopHeaderImage))
                .height(CommonConstants.FULL_PERCENT)
                .width(CommonConstants.FULL_PERCENT)
                .objectFit(ImageFit.Cover)

            Column {
                Row {
                    Image(@r(app.media.icon_back))
                        .width(getResourceLength(@r(app.float.common_image)))
                        .aspectRatio(1)
                        .onClick { _ =>
                            this.pageInfo.pop()
                        }
                        .margin(right: getResourceLength(@r(app.float.back_image_right)))
                    Image(@r(app.media.ic_public_reduce))
                        .width(getResourceLength(@r(app.float.common_image)))
                        .aspectRatio(1)
                        .onClick { _ =>
                            this.ifShowSides = true
                        }
                }
                .width(CommonConstants.FULL_PERCENT)
                .justifyContent(FlexAlign.Start)
                .margin(top: this.windowTop)

                Column {
                    Row {
                        Text(this.shopInformation.getShopName())
                            .fontSize(getResourceLength(@r(app.float.shop_name_font)))
                            .fontWeight(CommonConstants.FONT_WEIGHT_700)
                            .fontColor(Color.WHITE)
                    }
                    .margin(bottom: getResourceLength(@r(app.float.filtering_margin_right)))

                    Row {
                        Text(formatRating(this.shopInformation.getShopRating()))
                            .fontSize((getResourceLength(@r(app.float.shop_rating_font)).value * 0.8).vp)
                            .fontWeight(CommonConstants.FONT_WEIGHT_700)
                            .fontColor(Color.WHITE)
                    }
                    .margin(bottom: getResourceLength(@r(app.float.filtering_margin_right)))

                    Row {
                        Text(this.shopInformation.getShopProfile())
                            .fontSize(getResourceLength(@r(app.float.delivery_font)))
                            .fontWeight(CommonConstants.FONT_WEIGHT_400)
                            .fontColor(@r(app.color.sixty_white))
                            .margin(right: getResourceLength(@r(app.float.filtering_margin_right)))
                        Text(this.shopInformation.getShopRanking())
                            .fontColor(Color.WHITE)
                            .fontSize(getResourceLength(@r(app.float.filtering_font)))
                            .fontWeight(CommonConstants.FONT_WEIGHT_400)
                            .backgroundColor(@r(app.color.ten_white))
                            .borderRadius(getResourceLength(@r(app.float.add_cart_border)))
                            .padding(
                                top: getResourceLength(@r(app.float.filtering_padding_tb)),
                                bottom: getResourceLength(@r(app.float.filtering_padding_tb)),
                                left: getResourceLength(@r(app.float.flag_margin_right)),
                                right: getResourceLength(@r(app.float.flag_margin_right))
                            )
                            .margin(right: getResourceLength(@r(app.float.flag_margin_right)))
                    }
                    .margin(bottom: getResourceLength(@r(app.float.filtering_margin_right)))

                    Row {
                        Text(this.shopInformation.getShopAnnouncements())
                            .fontSize(getResourceLength(@r(app.float.delivery_font)))
                            .fontWeight(CommonConstants.FONT_WEIGHT_400)
                            .fontColor(@r(app.color.sixty_white))
                    }
                    .margin(bottom: getResourceLength(@r(app.float.filtering_margin_right)))

                    Row {
                        ForEach(this.shopInformation.getShopTags(), { item: String, _: Int64 =>
                            Text(item)
                                .fontColor(Color.WHITE)
                                .fontWeight(CommonConstants.FONT_WEIGHT_400)
                                .borderColor(Color.WHITE)
                                .borderWidth(getResourceLength(@r(app.float.border_width)))
                                .borderRadius(getResourceLength(@r(app.float.dish_border_bottom)))
                                .fontSize(getResourceLength(@r(app.float.tags_font_size)))
                                .padding(
                                    top: getResourceLength(@r(app.float.filtering_padding_tb)),
                                    bottom: getResourceLength(@r(app.float.filtering_padding_tb)),
                                    left: getResourceLength(@r(app.float.flag_margin_right)),
                                    right: getResourceLength(@r(app.float.flag_margin_right))
                                )
                                .margin(right: getResourceLength(@r(app.float.flag_margin_right)))
                        })
                    }
                }
                .alignItems(HorizontalAlign.Start)
                .width(CommonConstants.FULL_PERCENT)
            }
            .justifyContent(FlexAlign.SpaceBetween)
            .padding(
                top: getResourceLength(@r(app.float.shop_padding_top)),
                left: getResourceLength(@r(app.float.padding_header)),
                bottom: getResourceLength(@r(app.float.padding_header))
            )
            .height(CommonConstants.FULL_PERCENT)
            .width(CommonConstants.FULL_PERCENT)
            .linearGradient(
                angle: Some<Float64>(Float64(CommonConstants.ANGLE_IMAGE)),
                colors: [
                    (CommonConstants.LINEAR_GRADIENT_FIRST, CommonConstants.LINEAR_GRADIENT_INDEX),
                    (CommonConstants.LINEAR_GRADIENT_SECOND, 1.0)
                ]
            )
        }
        .width(CommonConstants.FULL_PERCENT)
    }

}
