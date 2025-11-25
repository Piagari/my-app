package ohos_app_cangjie_entry.view

internal import std.math.*
internal import kit.UIKit.*
internal import ohos.base.Color
internal import ohos.component.*
internal import ohos.resource_manager.*
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.Consume
import ohos.state_macro_manage.Link
import ohos.state_macro_manage.Prop
import ohos.state_macro_manage.State
import ohos.state_macro_manage.StorageLink
import ohos.state_macro_manage.r
internal import ohos.state_manage.*
internal import ohos_app_cangjie_entry.constants.BreakpointConstants
internal import ohos_app_cangjie_entry.constants.CommonConstants
internal import ohos_app_cangjie_entry.constants.DishDetailConstants
internal import ohos_app_cangjie_entry.utils.BreakpointType


@Component
public class DishHead {

    @StorageLink["currentBreakpoint"] var currentBreakpoint: String = BreakpointConstants.BREAKPOINT_LG
    @Consume["shopPageInfo"] var shopPageInfo: NavPathStack
    @Consume["ifShowSides"] var ifShowSides: Bool
    @Consume["ifShowShopDisplay"] var ifShowShopDisplay: Bool
    @Link var ifPictureExpansion: Bool
    @Link var imageHeightExtension: Float64
    @Link var imageHeightFold: Float64
    @Link var imageHeight: Float64
    @State var imageRatio: Float64 = 0.0
    @State var imageWidth: Float64 = 0.0

    func resizeImage() {
        this.imageHeightExtension = this.imageWidth * this.imageRatio
        this.imageHeightFold = min(380.0, this.imageHeightExtension)
        if (this.ifPictureExpansion) {
            this.imageHeight = this.imageHeightExtension
        } else {
            this.imageHeight = this.imageHeightFold
        }
    }


    func build() {
        Column {
            Stack(Alignment.TopStart) {
                Image(@r(app.media.merchandiseMap))
                    .width(CommonConstants.FULL_PERCENT)
                    .height(this.imageHeight)
                    .objectFit(ImageFit.Cover)
                    // .animation(duration: 250, curve: Curve.EASE_OUT, iterations: 1, playMode: PlayMode.NORMAL)
                    .onComplete { msg: CJImageComplete =>
                        this.imageRatio = msg.height / msg.width
                    }
                    .onAreaChange { oldArea: Area, newArea: Area =>
                        this.imageWidth = newArea.width
                        if (!this.ifPictureExpansion) {
                            this.imageHeight = this.imageHeightFold
                        } else {
                            this.imageHeight = this.imageHeightExtension
                        }
                    }

                Image(@r(app.media.icon_back_white))
                    .width(getResourceLength(@r(app.float.common_image)))
                    .aspectRatio(1)
                    .margin(
                        left: if (this.ifShowSides) {
                            BreakpointType(
                                getResourceLength(@r(app.float.margin_small)),
                                getResourceLength(@r(app.float.margin_small)),
                                getResourceLength(@r(app.float.common_margin))
                            ).getValue(this.currentBreakpoint)
                        } else {
                            BreakpointType(
                                getResourceLength(@r(app.float.margin_small)),
                                getResourceLength(@r(app.float.common_margin)),
                                getResourceLength(@r(app.float.common_margin))
                            ).getValue(this.currentBreakpoint)
                        },
                        top: getResourceLength(@r(app.float.back_dish_margin))
                    )
                    .onClick { _: ClickEvent =>
                        this.shopPageInfo.pop()
                        this.ifShowShopDisplay = true
                    }

                Image(@r(app.media.ic_public_enlarge_white))
                    .width(getResourceLength(@r(app.float.common_image)))
                    .aspectRatio(1)
                    .margin(
                        left: getResourceLength(if (this.ifShowSides) {
                            BreakpointType(
                                (@r(app.float.zero_margin)),
                                (@r(app.float.enlarge_dish_margin_left)),
                                (@r(app.float.enlarge_margin))
                            ).getValue(this.currentBreakpoint)
                        } else {
                            BreakpointType(
                                (@r(app.float.zero_margin)),
                                (@r(app.float.enlarge_margin)),
                                (@r(app.float.enlarge_margin))
                            ).getValue(this.currentBreakpoint)
                        }),
                        top: getResourceLength(@r(app.float.back_dish_margin))
                    )
                    .onClick { _: ClickEvent =>
                        this.ifShowSides = false
                    }
                    .visibility(if (this.ifShowSides && this.currentBreakpoint != BreakpointConstants.BREAKPOINT_SM) {
                        Visibility.Visible
                    } else {
                        Visibility.None
                    })

                Image(@r(app.media.ic_public_reduce_white))
                    .width(getResourceLength(@r(app.float.common_image)))
                    .aspectRatio(1)
                    .margin(
                        left: getResourceLength(if (this.ifShowSides) {
                            BreakpointType(
                                (@r(app.float.zero_margin)),
                                (@r(app.float.enlarge_dish_margin_left)),
                                (@r(app.float.enlarge_margin))
                            ).getValue(this.currentBreakpoint)
                        } else {
                            BreakpointType(
                                (@r(app.float.zero_margin)),
                                (@r(app.float.enlarge_margin)),
                                (@r(app.float.enlarge_margin))
                            ).getValue(this.currentBreakpoint)
                        }),
                        top: getResourceLength(@r(app.float.back_dish_margin))
                    )
                    .onClick { _: ClickEvent =>
                        this.ifShowSides = true
                    }
                    .visibility(if (!this.ifShowSides && this.currentBreakpoint != BreakpointConstants.BREAKPOINT_SM) {
                        Visibility.Visible
                    } else {
                        Visibility.None
                    })
            }

            Column {
                DishMainInformation(largeMode: false)
            }
            .margin(
                left: getResourceLength(if (this.ifShowSides) {
                    BreakpointType(
                        (@r(app.float.margin_small)),
                        (@r(app.float.margin_small)),
                        (@r(app.float.common_margin))
                    ).getValue(this.currentBreakpoint)
                    } else {
                    BreakpointType(
                        (@r(app.float.margin_small)),
                        (@r(app.float.common_margin)),
                        (@r(app.float.common_margin))
                    ).getValue(this.currentBreakpoint)}),
                right: getResourceLength(if (this.ifShowSides) {
                    BreakpointType(
                        (@r(app.float.margin_small)),
                        (@r(app.float.margin_small)),
                        (@r(app.float.common_margin))
                    ).getValue(this.currentBreakpoint) }
                else {
                    BreakpointType(
                        (@r(app.float.margin_small)),
                        (@r(app.float.common_margin)),
                        (@r(app.float.common_margin))
                    ).getValue(this.currentBreakpoint)}),
                top: getResourceLength(@r(app.float.margin_twelves))
            )
            .padding(getResourceLength(@r(app.float.twelves_padding)))
            .backgroundColor(Color.WHITE)
            .borderRadius(getResourceLength(@r(app.float.dish_border)))
        }
        .margin(bottom: getResourceLength(@r(app.float.margin_twelves)))
    }

}
@Component
public class DishSideBar {
    @StorageLink["currentBreakpoint"] var currentBreakpoint: String = BreakpointConstants.BREAKPOINT_LG
    @StorageLink["windowTop"] var windowTop: Float64 = 0.0
    @StorageLink["windowBottom"] var windowBottom: Float64 = 0.0
    @Consume["shopPageInfo"] var shopPageInfo: NavPathStack
    @Consume["ifShowSides"] var ifShowSides: Bool
    @Consume["ifShowShopDisplay"] var ifShowShopDisplay: Bool

    func build() {
        Column {
            Row {
                Image(@r(app.media.icon_back))
                    .width(@r(app.float.common_image))
                    .aspectRatio(1)
                    .margin(right: getResourceLength(@r(app.float.back_image_right)))
                    .onClick { _: ClickEvent =>
                        this.shopPageInfo.pop()
                        this.ifShowShopDisplay = true
                    }
                Image(@r(app.media.ic_public_reduce))
                    .width(@r(app.float.common_image))
                    .aspectRatio(1)
                    .onClick { _: ClickEvent =>
                        this.ifShowSides = true
                    }
            }
            .margin(bottom: getResourceLength(@r(app.float.back_margin_bottom)),
                    top: Int64(this.windowTop).vp)
            .justifyContent(FlexAlign.Start)
            .width(CommonConstants.EIGHTY_THREE_PERCENT)

            Image(@r(app.media.merchandiseMap))
                .objectFit(ImageFit.Cover)
                .borderRadius(getResourceLength(@r(app.float.merchandise_border)))
                .width(CommonConstants.EIGHTY_THREE_PERCENT)
                .flexGrow(1)
                .linearGradient(
                    angle: Float64(CommonConstants.ANGLE_IMAGE),
                    colors: [(CommonConstants.LINEAR_GRADIENT_FIRST, CommonConstants.LINEAR_GRADIENT_INDEX),
                             (CommonConstants.LINEAR_GRADIENT_SECOND, 1.0)]
                )

            Row {
                DishMainInformation(largeMode: true)
            }
            .flexGrow(0)
            .flexShrink(0)
            .width(CommonConstants.EIGHTY_THREE_PERCENT)
            .padding(top: getResourceLength(@r(app.float.twelves_padding)), bottom: getResourceLength(@r(app.float.merchandise_bottom)))
        }
        .width(CommonConstants.FULL_PERCENT)
        .height(CommonConstants.FULL_PERCENT)
    }
}

@Component
class DishMainInformation {
    @Prop var largeMode: Bool

    func build() {
        Column {
            Row {
                Text(@r(app.string.delicious_fried))
                    .fontSize(if (this.largeMode) { @r(app.float.fried_font) } else { @r(app.float.delicious_font) })
                    .fontWeight(CommonConstants.FONT_WEIGHT_700)
                    .layoutWeight(Int32(1))
                Blank()
                Column {
                    Image(@r(app.media.icon_collection))
                        .width(@r(app.float.more_width))
                    Text(@r(app.string.collections_text))
                        .fontColor(@r(app.color.sixty_black))
                        .fontSize(@r(app.float.delivery_font))
                }
            }
            .alignSelf(ItemAlign.Center)
            .width(CommonConstants.FULL_PERCENT)
            .margin(bottom: getResourceLength(if (this.largeMode) {
                    @r(app.float.margin_twelves)
                    } else { @r(app.float.margin_food) }))

            Row {
                ForEach(DishDetailConstants.PRODUCT_TAG_LIST, { item: String, _: Int64 =>
                    Text(item)
                        .backgroundColor(@r(app.color.orange_background))
                        .fontColor(@r(app.color.currency_symbol))
                        .fontSize(@r(app.float.filtering_font))
                        .padding(
                            top: @r(app.float.filtering_padding_tb),
                            bottom: @r(app.float.filtering_padding_tb),
                            left: @r(app.float.filtering_padding_lr),
                            right: @r(app.float.filtering_padding_lr)
                        )
                        .margin(right: getResourceLength(@r(app.float.dish_margin_right)))
                })
            }
            .width(CommonConstants.FULL_PERCENT)
            .margin(bottom: getResourceLength(@r(app.float.margin_twelves)))

            Text(@r(app.string.monthly_sales))
                .fontColor(@r(app.color.sixty_black))
                .fontSize(@r(app.float.delivery_font))
                .margin(bottom: getResourceLength(@r(app.float.margin_twelves)))
                .alignSelf(ItemAlign.Start)
            Row {
                Row {
                    Text(@r(app.string.currency_symbol))
                        .fontColor(@r(app.color.currency_symbol))
                        .fontSize(if (this.largeMode) { @r(app.float.currency_symbol) } else { @r(app.float.delivery_font) })
                        .margin(right: getResourceLength(@r(app.float.currency_symbol_margin_right)))
                    Text(@r(app.string.pay_price))
                        .fontColor(@r(app.color.currency_symbol))
                        .fontSize(if (this.largeMode) { @r(app.float.pay_price_font) } else { @r(app.float.currency_symbol) })
                        .fontWeight(CommonConstants.FONT_WEIGHT_700)
                        .margin(right: getResourceLength(@r(app.float.pay_price_margin_right)))
                    Text(@r(app.string.original_price))
                        .fontColor(@r(app.color.forty_black))
                        .fontSize(if (this.largeMode) { @r(app.float.amounts_font) } else { @r(app.float.filtering_font) })
                        .fontWeight(CommonConstants.FONT_WEIGHT_400)
                        .decoration(decorationType: TextDecorationType.LineThrough, color: @r(app.color.forty_black))
                }
                .alignItems(VerticalAlign.Bottom)

                Blank()
                Text(@r(app.string.add_cart))
                    .backgroundColor(@r(app.color.currency_symbol))
                    .fontSize(@r(app.float.add_cart_font))
                    .fontWeight(CommonConstants.FONT_WEIGHT_700)
                    .fontColor(Color.WHITE)
                    .width(@r(app.float.add_cart_width))
                    .height(@r(app.float.add_cart_height))
                    .borderRadius(@r(app.float.add_cart_border))
                    .textAlign(TextAlign.Center)
            }
            .width(CommonConstants.FULL_PERCENT)
        }
    }

}
