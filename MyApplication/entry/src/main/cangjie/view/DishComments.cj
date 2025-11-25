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
internal import ohos_app_cangjie_entry.constants.DishDetailConstants
internal import ohos_app_cangjie_entry.utils.BreakpointType
internal import ohos_app_cangjie_entry.viewmodel.CommentsData
internal import ohos_app_cangjie_entry.viewmodel.CommentsDataList

@Component
public class DishComments {

    @StorageLink["currentBreakpoint"] var currentBreakpoint: String = BreakpointConstants.BREAKPOINT_LG
    @Consume["ifShowSides"] var ifShowSides: Bool
    let commentsDataList: Array<CommentsData> = CommentsDataList().getCommentsDataList()


    func build() {
        Column {
            Row {
                Text(@r(app.string.product_evaluation))
                    .fontSize(@r(app.float.amounts_font))
                    .fontWeight(CommonConstants.FONT_WEIGHT_700)
                Blank()
                Text(@r(app.string.reviews_string))
                    .fontColor(@r(app.color.sixty_black))
                    .fontSize(@r(app.float.reviews_font))
                Image(@r(app.media.icon_more))
                    .width(@r(app.float.more_width))
            }
            .width(CommonConstants.FULL_PERCENT)
            .justifyContent(FlexAlign.Start)
            .padding(
                left: getResourceLength(if (this.ifShowSides) {
                    BreakpointType(
                        @r(app.float.twelves_padding),
                        @r(app.float.twelves_padding),
                        @r(app.float.dish_lg)).getValue(this.currentBreakpoint)
                } else {
                    BreakpointType(
                        @r(app.float.twelves_padding),
                        @r(app.float.padding_small),
                        @r(app.float.twelves_padding)).getValue(this.currentBreakpoint)
                }),
                right: getResourceLength(if (this.ifShowSides) {
                    BreakpointType(
                        @r(app.float.twelves_padding),
                        @r(app.float.twelves_padding),
                        @r(app.float.dish_lg)).getValue(this.currentBreakpoint)
                    } else {
                        BreakpointType(
                            @r(app.float.twelves_padding),
                            @r(app.float.padding_small),
                            @r(app.float.twelves_padding)).getValue(this.currentBreakpoint)
                    }),
                top: getResourceLength(@r(app.float.twelves_padding)),
                bottom: getResourceLength(@r(app.float.dish_bottom))
            )
//            .border(
//                color: getResourceColor(@r(app.color.five_white))
//                width: JsonObject(HashMap<String, JsonValue>([("bottom", JsonInt(@r(app.float.dish_border_bottom)))]))
//            )
            Row {
                ForEach(DishDetailConstants.COMMENT_FILTERING_LIST, { item: String, _: Int64 =>
                    Text(item)
                        .backgroundColor(@r(app.color.background_filtering))
                        .fontColor(@r(app.color.filtering_font))
                        .fontSize(@r(app.float.filtering_font))
                        .padding(
                            top: @r(app.float.filtering_padding_tb),
                            bottom: @r(app.float.filtering_padding_tb),
                            left: @r(app.float.filtering_padding_lr),
                            right: @r(app.float.filtering_padding_lr)
                        )
                        .margin(
                            right: getResourceLength(@r(app.float.filtering_margin_right))
                        )
                }, keyGeneratorFunc: { item: String, _: Int64 => item })
            }
            .width(CommonConstants.FULL_PERCENT)
            .justifyContent(FlexAlign.Start)
            .padding(
                left: getResourceLength(if (this.ifShowSides) {
                    BreakpointType(@r(app.float.twelves_padding),
                        @r(app.float.twelves_padding),
                        @r(app.float.dish_lg)).getValue(this.currentBreakpoint)
                    } else {
                        BreakpointType(
                            @r(app.float.twelves_padding), @r(app.float.padding_small),
                        @r(app.float.twelves_padding)).getValue(this.currentBreakpoint)
                    }),
                bottom: getResourceLength(@r(app.float.twelves_padding)),
                top: getResourceLength(@r(app.float.twelves_padding))
            )
            List {
                ForEach(this.commentsDataList, { item: CommentsData, index: Int64 =>
                    if (index < (if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG && !this.ifShowSides)  {CommonConstants.DISH_LG_INDEX} else {CommonConstants.DISH_INDEX})) {
                        ListItem {
                            Row {
                                Image(item.getAvatar())
                                    .width(@r(app.float.avatar_width))
                                    .borderRadius(@r(app.float.avatar_border))
                                    .aspectRatio(1)
                                Column {
                                    Text(item.getName())
                                        .fontColor(@r(app.color.sixty_black))
                                        .fontSize(@r(app.float.reviews_font))
                                        .margin(
                                            bottom: getResourceLength(@r(app.float.avatar_margin_bottom))
                                        )
                                    Text(item.getValue())
                                        .fontSize(@r(app.float.reviews_font))
                                        .margin(
                                            bottom: getResourceLength(@r(app.float.text_margin_bottom))
                                        )
                                        .width(CommonConstants.FULL_PERCENT)
                                    Text(item.getDate())
                                        .fontColor(@r(app.color.forty_black))
                                        .fontSize(@r(app.float.reviews_font))
                                        .margin(
                                            bottom: getResourceLength(@r(app.float.date_margin_bottom))
                                        )
                                }
                                .layoutWeight(1)
                                .padding(
                                    left: getResourceLength(@r(app.float.avatar_padding_left))
                                )
                                .alignItems(HorizontalAlign.Start)
                            }
                            .alignItems(VerticalAlign.Top)
                        }
                    }
                }, keyGeneratorFunc: { item: CommentsData, index: Int64 => item.getName() })
            }
            // .scrollBarWidth(0)
            .layoutWeight(Int32(if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG && !this.ifShowSides) {1} else {0}))
            .padding(
                left: getResourceLength(if (this.ifShowSides) {
                    BreakpointType(@r(app.float.twelves_padding), @r(app.float.twelves_padding),
                        @r(app.float.dish_lg)).getValue(this.currentBreakpoint)
                    } else {
                    BreakpointType(@r(app.float.twelves_padding), @r(app.float.padding_small),
                        @r(app.float.twelves_padding)).getValue(this.currentBreakpoint)
                    }),
                bottom: getResourceLength(@r(app.float.dish_bottom)),
                top: getResourceLength(@r(app.float.twelves_padding))
            )
            Row {
                Text(@r(app.string.view_all_reviews))
                    .fontColor(@r(app.color.sixty_black))
                    .fontSize(@r(app.float.reviews_font))
                Image(@r(app.media.icon_more))
                    .width(@r(app.float.more_width))
            }
            .height(@r(app.float.view_height))
            .padding(
                left: getResourceLength(if (this.ifShowSides) {
                    BreakpointType(@r(app.float.twelves_padding), @r(app.float.twelves_padding),
                        @r(app.float.dish_lg)).getValue(this.currentBreakpoint)
                    } else {
                    BreakpointType(@r(app.float.twelves_padding), @r(app.float.padding_small),
                        @r(app.float.twelves_padding)).getValue(this.currentBreakpoint)
                    }),
                right: getResourceLength(if (this.ifShowSides) {
                    BreakpointType(@r(app.float.twelves_padding), @r(app.float.twelves_padding),
                        @r(app.float.dish_lg)).getValue(this.currentBreakpoint)
                    } else {
                        BreakpointType(@r(app.float.twelves_padding), @r(app.float.padding_small),
                        @r(app.float.twelves_padding)).getValue(this.currentBreakpoint)
                    }),
                top: getResourceLength(@r(app.float.twelves_padding)),
                bottom: getResourceLength(@r(app.float.twelves_padding))
            )
        }
        .margin(
            left: getResourceLength(if (this.ifShowSides) {
                BreakpointType(@r(app.float.margin_small), @r(app.float.margin_small),
                    @r(app.float.common_margin)).getValue(this.currentBreakpoint)
                } else {
                BreakpointType(@r(app.float.margin_small), @r(app.float.common_margin),
                    @r(app.float.zero_margin)).getValue(this.currentBreakpoint)
                }),
            right: getResourceLength(if (this.ifShowSides) {
                BreakpointType(@r(app.float.margin_small), @r(app.float.margin_small),
                    @r(app.float.common_margin)).getValue(this.currentBreakpoint)
                } else {
                    BreakpointType(@r(app.float.margin_small), @r(app.float.common_margin),
                    @r(app.float.common_margin)).getValue(this.currentBreakpoint)
                }),
            bottom: getResourceLength(@r(app.float.margin_twelves))
        )
        .borderRadius(@r(app.float.dish_border))
        .backgroundColor(Color.WHITE)
    }

}
