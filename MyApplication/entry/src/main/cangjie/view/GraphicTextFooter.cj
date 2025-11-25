package ohos_app_cangjie_entry.view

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

@Component
public class GraphicTextFooter {
    @StorageLink["currentBreakpoint"] var currentBreakpoint: String = BreakpointConstants.BREAKPOINT_LG
    @Consume["showSideBar"] var showSideBar: Bool
    let iconList: Array<AppResource> = [@r(app.media.v2_ic_public_edit), @r(app.media.v2_ic_public_favor), 
                                               @r(app.media.v2_ic_public_collect), @r(app.media.v2_ic_public_comments)]
    let textList: Array<String> = ["写评论", "267", "193", "1593"]

    func build() {
        Row {
            ForEach(this.iconList, { item: AppResource, index: Int64 =>
                Row {
                    Image(item)
                        .width(@r(app.float.common_image))
                        .aspectRatio(1)
                        .margin(right: getResourceLength(@r(app.float.filtering_padding_lr)))
                    Text(this.textList[index])
                        .fontSize(@r(app.float.delivery_font))
                        .fontWeight(CommonConstants.FONT_WEIGHT_500)
                }
                .alignItems(VerticalAlign.Center)
            })
        }
        .width(if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG && !this.showSideBar) {
            CommonConstants.FIFTY_PERCENT_STRING
        } else {
            CommonConstants.FULL_PERCENT
        })
        .justifyContent(if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG && !this.showSideBar) {
            FlexAlign.SpaceBetween
        } else {
            FlexAlign.SpaceAround
        })
        .height(@r(app.float.title_height))
    }
}
