package ohos_app_cangjie_entry.view

internal import kit.UIKit.*
internal import ohos.base.Color
internal import ohos.component.*
internal import ohos.resource_manager.*
import ohos.state_macro_manage.StorageLink
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.r
internal import ohos.state_manage.*
internal import ohos_app_cangjie_entry.constants.BreakpointConstants
internal import ohos_app_cangjie_entry.constants.CommonConstants
internal import ohos_app_cangjie_entry.utils.BreakpointType
internal import ohos.router.*

@Component
public class LivingHome {

    @StorageLink["currentBreakpoint"] var currentBreakpoint: String = BreakpointConstants.BREAKPOINT_LG
    @StorageLink["pageShow"] var pageShow: String = "button"
    @StorageLink["windowTop"] var windowTop: Float64 = 0.0
    @StorageLink["windowBottom"] var windowBottom: Float64 = 0.0

    func build() {
        Stack {
            Image(@r(app.media.fm2_img))
                .height(CommonConstants.FULL_PERCENT)
                .width(if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG) {
                    CommonConstants.SIXTY_PERCENT
                } else {
                    CommonConstants.FULL_PERCENT
                })
            Column {
            }
            .width(CommonConstants.FULL_PERCENT)
            .height(@r(app.float.shadow_height))
            .position(x: 0, y: 0)
            .linearGradient(colors: [
                (getResourceColor(@r(app.color.shadow_start_color)), 0.0),
                (getResourceColor(@r(app.color.shadow_end_color)), 1.0)
            ])
            Row {
                Row {
                    Image(@r(app.media.icon_back_white))
                        .width(44.vp)
                        .height(44.vp)
                        .margin(right: getResourceLength(@r(app.float.margin_small)))
                        .onClick { _: ClickEvent =>
                            Router.back()
                        }
                    Row {
                        Image(@r(app.media.tx1_img))
                            .width(@r(app.float.padding_header))
                            .aspectRatio(1)
                            .margin(right: getResourceLength(@r(app.float.favor_bottom)))
                        Column {
                            Text(@r(app.string.lee_look))
                                .fontSize(@r(app.float.delivery_font))
                                .fontWeight(CommonConstants.FONT_WEIGHT_700)
                                .fontColor(Color.WHITE)
                                .fontFamily(CommonConstants.FONT_FAMILY_BLACK)
                            Text(@r(app.string.following_people))
                                .fontSize(@r(app.float.filtering_font))
                                .fontWeight(CommonConstants.FONT_WEIGHT_400)
                                .fontColor(Color.WHITE)
                                .fontFamily(CommonConstants.FONT_FAMILY_BLACK)
                        }
                        Button(@r(app.string.follows))
                            .height(@r(app.float.padding_header))
                            .margin(left: getResourceLength(@r(app.float.span_line_height)))
                            .fontSize(14.fp)
                    }
                    .borderRadius(@r(app.float.follows_border_radius))
                    .backgroundColor(@r(app.color.twenty_black))
                    .padding(@r(app.float.flag_margin_right))
                }
                Image(@r(app.media.ic_public_more_filled))
                    .width(@r(app.float.common_image))
                    .height(@r(app.float.common_image))
                    .fillColor(Color.WHITE)
            }
            .width(CommonConstants.FULL_PERCENT)
            .justifyContent(FlexAlign.SpaceBetween)
            .padding(
                left: BreakpointType(12.vp, 24.vp, 32.vp).getValue(this.currentBreakpoint),
                right: BreakpointType(12.vp, 24.vp, 32.vp).getValue(this.currentBreakpoint),
                top: if (this.windowTop > 0.0) {
                    (this.windowTop + getResourceLength(@r(app.float.common_margin)).value).vp
                } else {
                    getResourceLength(@r(app.float.title_height))
                },
                bottom: getResourceLength(@r(app.float.common_margin))
            )
            .position(x: 0.0, y: 0.0)
            .zIndex(10)
            Row {
                Row {
                    Image(@r(app.media.v2_ic_public_edit))
                        .width(@r(app.float.span_line_height))
                        .height(@r(app.float.span_line_height))
                        .fillColor(@r(app.color.sixty_white))
                    Text(@r(app.string.write_review))
                        .fontSize(@r(app.float.delivery_font))
                        .fontColor(@r(app.color.sixty_white))
                        .fontWeight(CommonConstants.FONT_WEIGHT_400)
                        .margin(left: getResourceLength(@r(app.float.avatar_padding_left)))
                }
                .borderRadius(@r(app.float.food_border_radius))
                .height(@r(app.float.food_height))
                .layoutWeight(1)
                .backgroundColor(@r(app.color.ten_white))
                .padding(
                    top: @r(app.float.avatar_margin_bottom),
                    bottom: @r(app.float.avatar_margin_bottom),
                    left: @r(app.float.twelves_padding),
                    right: @r(app.float.twelves_padding)
                )
                .margin(right: getResourceLength(@r(app.float.price_margin_right)))
                .visibility(if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_SM) {
                    Visibility.Visible
                } else {
                    Visibility.Hidden
                })
                Row(CommonConstants.COLUMN_SPACE_HOME) {
                    Image(@r(app.media.ic_public_communicates))
                        .height(@r(app.float.communicates_width))
                        .width(@r(app.float.communicates_width))
                    Image(@r(app.media.ic_public_merchandise))
                        .height(@r(app.float.communicates_width))
                        .width(@r(app.float.communicates_width))
                    Image(@r(app.media.ic_public_presents))
                        .height(@r(app.float.communicates_width))
                        .width(@r(app.float.communicates_width))
                }
            }
            .width(CommonConstants.FULL_PERCENT)
            .justifyContent(FlexAlign.SpaceBetween)
            .padding(
                left: getResourceLength(@r(app.float.padding_small)),
                right: getResourceLength(@r(app.float.padding_small))
            )
            .position(x: 0.0, y: 10.0 + this.windowBottom) // TODO: position
        }
    }

}
