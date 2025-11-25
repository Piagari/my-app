package ohos_app_cangjie_entry.pages

internal import kit.UIKit.*
internal import ohos.component.*
internal import ohos.resource_manager.*
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.StorageLink
import ohos.state_macro_manage.Provide
import ohos.state_macro_manage.r
internal import ohos.state_manage.*
internal import ohos_app_cangjie_entry.constants.BreakpointConstants
internal import ohos_app_cangjie_entry.constants.CommonConstants
import ohos_app_cangjie_entry.view.LivingComments
import ohos_app_cangjie_entry.view.LivingHome

@Entry
@Component
class Living {
    @StorageLink["currentBreakpoint"] var currentBreakpoint: String = BreakpointConstants.BREAKPOINT_LG
    @Provide["pageInfo"] var pageInfo: NavPathStack = NavPathStack()

    public override func onBackPress(): Bool {
        this.pageInfo.pop()
        return false
    }

    func build() {
        SideBarContainer(SideBarContainerType.Embed) {
            Column {
                LivingComments()
            }
            .width(if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG) {
                CommonConstants.FORTY_PERCENT_STRING
            } else {
                CommonConstants.THIRTY_SEVEN_PERCENT
            })
            LivingHome()
        }
        .width(CommonConstants.FULL_PERCENT)
        .backgroundImage(src: @r(app.media.fm2_img), repeat: ImageRepeat.NoRepeat)
        .backgroundBlurStyle(value: BlurStyle.BACKGROUND_THICK, options: None<BackgroundBlurStyleOptions>)
        .backgroundImageSize(width: CommonConstants.FULL_PERCENT, height: CommonConstants.FULL_PERCENT)
        .sideBarPosition(SideBarPosition.End)
        .sideBarWidth(if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG) {
            CommonConstants.THIRTY_SEVEN_PERCENT
        } else {
            CommonConstants.FORTY_PERCENT_STRING
        })
        .showControlButton(false)
    }
}
