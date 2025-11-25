package ohos_app_cangjie_entry.view

internal import kit.UIKit.*
internal import ohos.base.Color
internal import ohos.component.*
internal import ohos.resource_manager.*
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.Consume
import ohos.state_macro_manage.StorageLink
import ohos.state_macro_manage.Builder
import ohos.state_macro_manage.r
internal import ohos.state_manage.*
internal import ohos_app_cangjie_entry.constants.BreakpointConstants
internal import ohos_app_cangjie_entry.constants.CommonConstants
internal import ohos_app_cangjie_entry.utils.BreakpointType
internal import ohos_app_cangjie_entry.viewmodel.DishDetail
internal import ohos_app_cangjie_entry.viewmodel.DishDetailList
internal import ohos_app_cangjie_entry.viewmodel.CommentsData
import ohos.state_macro_manage.State

@Component
public class DishDetailsView {

    @StorageLink["currentBreakpoint"] var currentBreakpoint: String = BreakpointConstants.BREAKPOINT_LG
    @StorageLink["windowTop"] var windowTop: Float64 = 0.0
    @StorageLink["windowBottom"] var windowBottom: Float64 = 0.0
    @StorageLink["payWidth"] var payWidth: Float64 = 0.0
    @Consume["ifShowSides"] var ifShowSides: Bool
    let dishDetailList: Array<DishDetail> = DishDetailList().getDishDetailList()

    func getContentHorizontalPadding(): Length {
        return getResourceLength(if (this.ifShowSides) {
            BreakpointType(@r(app.float.padding_small), @r(app.float.padding_small), @r(app.float.common_padding)).getValue(this.currentBreakpoint)
        } else {
            BreakpointType(@r(app.float.padding_small), @r(app.float.common_padding), @r(app.float.zero_padding)).getValue(this.currentBreakpoint)
        })
    }

    @Builder
    func deliverySummaryCard() {
        Row {
            Column {
                Text(@r(app.string.estimated_delivery))
                    .fontColor(Color(0xFFFEFEFF))
                    .fontSize(@r(app.float.delivery_font))
                    .fontWeight(CommonConstants.FONT_WEIGHT_600)
                    .margin(bottom: 6.vp)
                Text(@r(app.string.send_from))
                    .fontColor(Color(0xCCFFFFFF))
                    .fontSize(@r(app.float.send_font))
            }
            .alignItems(HorizontalAlign.Start)
            Blank()
            Button(@r(app.string.add_cart))
                .height(@r(app.float.add_cart_height))
                .backgroundColor(Color.WHITE)
                .fontColor(Color(0xFF1F2030))
                .fontWeight(CommonConstants.FONT_WEIGHT_600)
                .borderRadius(getResourceLength(@r(app.float.nine_radius)))
        }
        .width(CommonConstants.FULL_PERCENT)
        .alignItems(VerticalAlign.Center)
        .padding(
            left: getResourceLength(@r(app.float.common_padding)),
            right: getResourceLength(@r(app.float.common_padding)),
            top: 18.vp,
            bottom: 18.vp
        )
        .backgroundColor(Color(0xFF1F2030))
        .borderRadius(36)
        .shadow(radius: 28, color: Color(0x33000000))
    }

    func getCardPadding(): Length {
        return getResourceLength(@r(app.float.twelves_padding))
    }

    func build() {
        Column {
            Column {
                Row {
                    Text(@r(app.string.detailing))
                        .fontSize(@r(app.float.amounts_font))
                        .fontWeight(CommonConstants.FONT_WEIGHT_700)
                }
                .width(CommonConstants.FULL_PERCENT)
                .justifyContent(FlexAlign.Start)
                .padding(bottom: getResourceLength(@r(app.float.dish_bottom)))

                ForEach(this.dishDetailList, { item: DishDetail, _: Int64 =>
                    Row {
                        Text(item.getKey())
                            .fontSize(@r(app.float.delivery_font))
                            .fontWeight(CommonConstants.FONT_WEIGHT_400)
                            .fontColor(@r(app.color.sixty_black))
                            .width(@r(app.float.key_width))
                        Text(item.getValue())
                            .fontSize(@r(app.float.delivery_font))
                            .fontWeight(CommonConstants.FONT_WEIGHT_400)
                            .fontColor(@r(app.color.sixty_black))
                            .layoutWeight(Int32(1))
                    }
                    .alignItems(VerticalAlign.Top)
                    .padding(bottom: getResourceLength(@r(app.float.dish_bottom)))
                    .width(CommonConstants.FULL_PERCENT)
                }, keyGeneratorFunc: { item: DishDetail, _: Int64 => item.getKey() })
            }
            .padding(
                left: this.getCardPadding(),
                right: this.getCardPadding(),
                top: this.getCardPadding(),
                bottom: this.getCardPadding()
            )
            .backgroundColor(Color.WHITE)
            .borderRadius(@r(app.float.dish_border))
            .shadow(radius: 18, color: Color(0x19000000))
            .width(CommonConstants.FULL_PERCENT)

            if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG) {
                Blank().height(16.vp)
                DishComments()
            }

            Blank().height(16.vp)
            deliverySummaryCard()
            Blank().height(if (this.windowBottom > 0.0) {
                Int64(this.windowBottom + 20.0).vp
            } else {
                20.vp
            })
        }
        .padding(
            left: this.getContentHorizontalPadding(),
            right: this.getContentHorizontalPadding(),
            top: if (!this.ifShowSides && this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG) {
                Int64(this.windowTop).vp
            } else {
                getResourceLength(@r(app.float.twelves_padding))
            },
            bottom: 0.vp
        )
        .backgroundColor(Color(0xFFF6F7FB))
        .onAreaChange({ _: Area, newArea: Area =>
            this.payWidth = newArea.width
        })
    }

}
