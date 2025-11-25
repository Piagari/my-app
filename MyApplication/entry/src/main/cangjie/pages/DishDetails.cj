package ohos_app_cangjie_entry.pages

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
internal import ohos_app_cangjie_entry.viewmodel.CommentsData
import ohos_app_cangjie_entry.view.DishComments
import ohos_app_cangjie_entry.view.DishDetailsView
import ohos_app_cangjie_entry.view.DishHead
import ohos_app_cangjie_entry.view.DishSideBar

@Component
class DishDetails {

    @StorageLink["currentBreakpoint"] var currentBreakpoint: String = BreakpointConstants.BREAKPOINT_LG
    @StorageLink["windowTop"] var windowTop: Float64 = 0.0
    @StorageLink["windowBottom"] var windowBottom: Float64 = 0.0
    @Consume["ifShowSides"] var ifShowSides: Bool
    @State var ifPictureExpansion: Bool = false
    @State var imageHeightExtension: Float64 = 0.0
    @State var imageHeightFold: Float64 = 0.0
    @State var imageHeight: Float64 = 0.0
    let informationScroller: Scroller = Scroller()
    let detailScroller: Scroller = Scroller()

    func build() {
        NavDestination {
            Scroll(this.informationScroller) {
                GridRow(columns: if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG && !this.ifShowSides) {
                    Int32(BreakpointConstants.GRID_ROW_COLUMNS[2])
                } else {
                    1
                }) {
                    GridCol(span: if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG && !this.ifShowSides) {
                        Int32(BreakpointConstants.GRID_COLUMN_SPANS[7])
                    } else {
                        1
                    }) {
                        if (this.currentBreakpoint != BreakpointConstants.BREAKPOINT_LG || this.ifShowSides) {
                            DishHead(
                                ifPictureExpansion: this.ifPictureExpansion,
                                imageHeightExtension: this.imageHeightExtension,
                                imageHeightFold: this.imageHeightFold,
                                imageHeight: this.imageHeight
                            )
                        } else {
                            DishSideBar()
                        }
                    }

                    GridCol(span: if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG && !this.ifShowSides) {
                        Int32(BreakpointConstants.GRID_COLUMN_SPANS[7])
                    } else {
                        1
                    }) {
                        Scroll(this.detailScroller) {
                            DishDetailsView()
                        }
                        .height(if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG && !this.ifShowSides) {
                            CommonConstants.FULL_PERCENT
                        } else {
                            CommonConstants.FULL_PERCENT
                        })
                        .width(CommonConstants.FULL_PERCENT)
                        .nestedScroll(NestedScrollOptions(NestedScrollMode.PARENT_FIRST, NestedScrollMode.PARENT_FIRST))
                        .scrollBar(BarState.Off)
                        .padding(bottom: if (this.windowBottom > 0.0) {
                            Int64(this.windowBottom).vp
                        } else {
                            0.vp
                        })
                    }

                    if (this.currentBreakpoint != BreakpointConstants.BREAKPOINT_LG) {
                        GridCol(span: if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG && !this.ifShowSides) {
                            0
                        } else {
                            1
                        }) {
                            Column {
                                DishComments()
                            }
                            .height(if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG && !this.ifShowSides) {
                                CommonConstants.FULL_PERCENT
                            } else {
                                CommonConstants.FULL_PERCENT
                            })
                        }
                    }
                }
            }
            .scrollBar(BarState.Off)
            .scrollBarWidth(0)
            .height(CommonConstants.FULL_PERCENT)
            .backgroundColor(@r(app.color.dish_detail_background))
            .onScrollFrameBegin { offset: Float64, state: ScrollState =>
                if (!this.ifPictureExpansion && offset < 0.0) {
                    this.imageHeight = this.imageHeightExtension
                    this.ifPictureExpansion = true
                    0.0
                } else if (this.ifPictureExpansion && offset > 0.0) {
                    this.imageHeight = this.imageHeightFold
                    this.ifPictureExpansion = false
                    0.0
                } else {
                    offset
                }
            }
        }
        .width(CommonConstants.FULL_PERCENT)
        .height(CommonConstants.FULL_PERCENT)
        .hideTitleBar(true)
    }

}
