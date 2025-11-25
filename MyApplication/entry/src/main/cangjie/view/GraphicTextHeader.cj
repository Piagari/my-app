package ohos_app_cangjie_entry.view

internal import kit.UIKit.*
internal import ohos.component.*
internal import ohos.resource_manager.*
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.Consume
import ohos.state_macro_manage.StorageLink
import ohos.state_macro_manage.r
internal import ohos.state_manage.*
internal import ohos_app_cangjie_entry.constants.BreakpointConstants
internal import ohos_app_cangjie_entry.constants.CommonConstants
internal import ohos_app_cangjie_entry.utils.BreakpointType
internal import ohos.router.*

@Component
public class GraphicTextHeader {
    @StorageLink["currentBreakpoint"] var currentBreakpoint: String = BreakpointConstants.BREAKPOINT_LG
    @Consume["upDownStructure"] var upDownStructure: Bool
    @StorageLink["pageShow"] var pageShow: String = "button"

    func build() {
        Row {
            Image(@r(app.media.v2_ic_public_back))
                .width(getResourceLength(@r(app.float.common_image)))
                .aspectRatio(1)
                .margin(right: getResourceLength(@r(app.float.common_margin)))
                .onClick {_: ClickEvent => Router.back() }
            Image(@r(app.media.tx1_img))
                .width(getResourceLength(@r(app.float.tx1_width)))
                .aspectRatio(1)
                .margin(right: getResourceLength(@r(app.float.filtering_margin_right)))
            Text(@r(app.string.lee_look))
                .fontSize(getResourceLength(@r(app.float.delicious_font)))
                .fontWeight(CommonConstants.FONT_WEIGHT_700)
            Blank()
            Button(@r(app.string.follows))
                .margin(right: getResourceLength(@r(app.float.common_margin)))
            Image(@r(app.media.v2_ic_public_share))
                .width(getResourceLength(@r(app.float.common_image)))
                .aspectRatio(1)
                .margin(
                    right: if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_MD) {
                        getResourceLength(@r(app.float.common_margin))
                    } else {
                        0.vp
                    }
                )
            Image(@r(app.media.v2_ic_public_view_list))
                .width(getResourceLength(@r(app.float.common_image)))
                .aspectRatio(1)
                .visibility(
                    if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_MD && this.upDownStructure) {
                        Visibility.Visible
                    } else {
                        Visibility.None
                    }
                )
                .onClick {_: ClickEvent => this.upDownStructure = false }
            Image(@r(app.media.v2_qieHuang))
                .width(getResourceLength(@r(app.float.common_image)))
                .aspectRatio(1)
                .visibility(
                    if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_MD && !this.upDownStructure) {
                        Visibility.Visible
                    } else {
                        Visibility.None
                    }
                )
                .onClick {_: ClickEvent => this.upDownStructure = true }
        }
        .padding(
            left: BreakpointType(
                getResourceLength(@r(app.float.padding_small)),
                getResourceLength(@r(app.float.common_padding)),
                getResourceLength(@r(app.float.padding_header))
            ).getValue(this.currentBreakpoint),
            right: BreakpointType(
                getResourceLength(@r(app.float.padding_small)),
                getResourceLength(@r(app.float.common_padding)),
                getResourceLength(@r(app.float.padding_header))
            ).getValue(this.currentBreakpoint)
        )
        .width(CommonConstants.FULL_PERCENT)
        .height(getResourceLength(@r(app.float.title_height)))
    }
}
