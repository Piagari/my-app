package ohos_app_cangjie_entry.view

internal import kit.UIKit.*
internal import ohos.base.Color
internal import ohos.component.*
internal import ohos.resource_manager.*
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.Consume
import ohos.state_macro_manage.StorageLink
import ohos.state_macro_manage.r
internal import ohos.state_manage.*
internal import ohos_app_cangjie_entry.constants.BreakpointConstants
internal import ohos_app_cangjie_entry.constants.CommonConstants
internal import ohos_app_cangjie_entry.constants.FoodListConstants
internal import ohos_app_cangjie_entry.utils.BreakpointType
internal import ohos.router.*

@Component
public class FoodListHeader {
    @StorageLink["currentBreakpoint"] var currentBreakpoint: String = BreakpointConstants.BREAKPOINT_LG
    @StorageLink["pageShow"] var pageShow: String = "button"
    @Consume["ifShowSides"] var ifShowSides: Bool

    func build() {
        Row {
            Image(@r(app.media.icon_back))
                .width(@r(app.float.common_image))
                .aspectRatio(1)
                .margin(right: getResourceLength(@r(app.float.back_image_right)))
                .onClick { _: ClickEvent =>
                    Router.back()
                }
            Blank()
            Stack(Alignment.End) {
                TextInput(placeholder: @r(app.string.food_name))
                    .height(@r(app.float.food_name_height))
                    .placeholderFont(size: @r(app.float.food_data_font), weight: FontWeight.Normal)
                    .backgroundColor(Color.WHITE)
                    .width(CommonConstants.FULL_PERCENT)
                    .border(width: getResourceLength(@r(app.float.food_border_width)),
                            color: @r(app.color.food_border_color),
                            radius: getResourceLength(@r(app.float.food_border_radius)))
                    .padding(left: @r(app.float.food_padding_left),
                            right: @r(app.float.food_padding_right),
                            top: @r(app.float.food_padding_tb),
                            bottom: @r(app.float.food_padding_tb))
                    // .enableKeyboardOnFocus(false)
                Image(@r(app.media.icon_search))
                    .width(@r(app.float.search_width))
                    .aspectRatio(1)
                    .position(x: @r(app.float.search_position_x), y: @r(app.float.search_position_y))
                Image(@r(app.media.icon_voice))
                    .width(@r(app.float.voice_width))
                    .offset(x: @r(app.float.voice_offset), y: @r(app.float.voice_offset)) // TODO: remove y
            }
            .height(@r(app.float.food_height))
            .width(@r(app.float.food_width))
            .layoutWeight(Int32(if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_SM || this.ifShowSides)  {1} else {0}))
        }
        .height(@r(app.float.food_stack_height))
        .width(CommonConstants.FULL_PERCENT)
    }
}
@Component
public class FoodListTab {
    @StorageLink["currentBreakpoint"] var currentBreakpoint: String = BreakpointConstants.BREAKPOINT_LG

    func build() {
        List() {
            ForEach(FoodListConstants.TABS_LIST, { item: String, _: Int64 =>
                ListItem {
                    Text(item)
                        .fontSize(@r(app.float.tabs_font))
                        .fontWeight(FontWeight.Normal)
                        .padding(top: getResourceLength(@r(app.float.tabs_padding_tb)),
                                bottom: getResourceLength(@r(app.float.tabs_padding_tb)),
                                left: getResourceLength(@r(app.float.twelves_padding)),
                                right: getResourceLength(@r(app.float.twelves_padding)))
                        .margin(right: getResourceLength(@r(app.float.tabs_margin_right)))
                        .backgroundColor(@r(app.color.five_white))
                        .height(@r(app.float.tabs_list_height))
                        .borderRadius(@r(app.float.tabs_list_radius))
                }
            })
        }
        .width(CommonConstants.FULL_PERCENT)
        .listDirection(Axis.Horizontal)
        .height(@r(app.float.tabs_height))
        .padding(top: getResourceLength(@r(app.float.twelves_padding)),
                 bottom: getResourceLength(@r(app.float.twelves_padding)),
                 left: getResourceLength(BreakpointType(@r(app.float.padding_small), @r(app.float.tabs_list_padding_left), @r(app.float.common_padding)).getValue(this.currentBreakpoint)))
        // .scrollBarWidth(0)
    }

}
