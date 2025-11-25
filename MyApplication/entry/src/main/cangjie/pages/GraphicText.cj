package ohos_app_cangjie_entry.pages

internal import kit.UIKit.*
internal import ohos.base.Color
internal import ohos.component.*
internal import ohos.resource_manager.*
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.Entry
import ohos.state_macro_manage.Provide
import ohos.state_macro_manage.State
import ohos.state_macro_manage.StorageLink
import ohos.state_macro_manage.r
internal import ohos.state_manage.*
internal import ohos_app_cangjie_entry.constants.BreakpointConstants
internal import ohos_app_cangjie_entry.constants.CommonConstants
internal import ohos_app_cangjie_entry.utils.BreakpointType
import ohos_app_cangjie_entry.view.GraphicTextComments
import ohos_app_cangjie_entry.view.GraphicTextDescriptions
import ohos_app_cangjie_entry.view.GraphicTextFooter
import ohos_app_cangjie_entry.view.GraphicTextHeader
import ohos_app_cangjie_entry.view.GraphicTextSwiper
import ohos.window.Window

@Entry
@Component
class GraphicText {

    @StorageLink["currentBreakpoint"] var currentBreakpoint: String = BreakpointConstants.BREAKPOINT_LG
    @StorageLink["windowTop"] var windowTop: Float64 = 0.0
    @StorageLink["windowBottom"] var windowBottom: Float64 = 0.0
    @State var headerColor: AppResource = @r(app.color.graphic_background)
    @State var isShowHeader: Bool = true
    @Provide["upDownStructure"] var upDownStructure: Bool = true
    @Provide["showSideBar"] var showSideBar: Bool = false
    @Provide["immersivePreview"] var immersivePreview: Bool = false
    @Provide["isFullScreen"] var isFullScreen: Bool = false
    @Provide["fullImageIndex"] var fullImageIndex: Int64 = 0
    @Provide["swiperIndex"] var swiperIndex: Int64 = 0
    @Provide["imgList"] var imgList: Array<AppResource> = [@r(app.media.xq1_img), @r(app.media.xq2_img), @r(app.media.xq3_img), @r(app.media.xq4_img)]
    @Provide["swiperHeight"] var swiperHeight: Int64 = CommonConstants.SWIPER_HEIGHT
    @Provide["swiperMargin"] var swiperMargin: Int64 = CommonConstants.SWIPER_MARGIN
    @Provide["swiperItemSpace"] var swiperItemSpace: Int64 = CommonConstants.SWIPER_ITEM_SPACE
    @State var isSliding: Bool = false
    @Provide["pageInfo"] var pageInfo: NavPathStack = NavPathStack()
    let mainScroller: Scroller = Scroller()

    func isFullScreenChange() {
        // window 调用需要在组件上下文中，已在 build() 方法的回调中处理
        // if (this.isFullScreen) {
        //     window.getLastWindow(getContext(this)).then({ windowStage: Window => 
        //         windowStage.setWindowSystemBarEnable([])
        //     })
        // } else {
        //     window.getLastWindow(getContext(this)).then({ windowStage: Window => 
        //         windowStage.setWindowSystemBarEnable(["status", "navigation"])
        //     })
        // }
    }

    func breakpointChange() {
        if (this.isFullScreen) {
            this.isFullScreen = false
        }
    }

    func build() {
        SideBarContainer(if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG) {
            SideBarContainerType.Embed
        } else {
            SideBarContainerType.Overlay
        }) {
            Column {
                GraphicTextComments()
            }

            Stack {
                if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_MD) {
                    Column {
                        Stack {
                            Scroll(this.mainScroller) {
                                GridRow(columns: GridRowColumnOption(
                                    sm: Int32(BreakpointConstants.GRID_ROW_COLUMNS[5]),
                                    md: Int32(BreakpointConstants.GRID_ROW_COLUMNS[6]),
                                    lg: Int32(BreakpointConstants.GRID_ROW_COLUMNS[0])
                                )) {
                                    GridCol(span: if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_SM) {
                                        Int32(BreakpointConstants.GRID_COLUMN_SPANS[0])
                                    } else if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_MD) {
                                        if (this.upDownStructure) {
                                            Int32(BreakpointConstants.GRID_COLUMN_SPANS[5])
                                        } else {
                                            Int32(BreakpointConstants.GRID_COLUMN_SPANS[1])
                                        }
                                    } else {
                                        Int32(BreakpointConstants.GRID_COLUMN_SPANS[0])
                                    }) {
                                        Column {
                                            Swiper {
                                                ForEach(this.imgList, { item: AppResource, _: Int64 =>
                                                    Image(item)
                                                        .aspectRatio(CommonConstants.GRAPHIC_ASPECT_RATIO)
                                                })
                                            }
                                            // 将可见性作用到外层容器
                                            Column {
                                                Row { Text("") }
                                            }
                                            .visibility(if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG ||
                                                (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_MD && !this.upDownStructure)) {
                                                Visibility.Visible
                                            } else {
                                                Visibility.None
                                            })
                                        }
                                        // 将权重作用到外层容器
                                        .layoutWeight(if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG ||
                                            (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_MD && !this.upDownStructure)) {
                                            Int32(1)
                                        } else {
                                            Int32(0)
                                        })
                                        .height(if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_SM ||
                                            this.currentBreakpoint == BreakpointConstants.BREAKPOINT_MD) {
                                            CommonConstants.FULL_PERCENT
                                        } else {
                                            CommonConstants.FULL_PERCENT
                                        })
                                    }

                                    GridCol(span: if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_SM) {
                                        Int32(BreakpointConstants.GRID_COLUMN_SPANS[0])
                                    } else if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_MD) {
                                        if (this.upDownStructure) {
                                            Int32(BreakpointConstants.GRID_COLUMN_SPANS[5])
                                        } else {
                                            Int32(BreakpointConstants.GRID_COLUMN_SPANS[0])
                                        }
                                    } else {
                                        Int32(BreakpointConstants.GRID_COLUMN_SPANS[0])
                                    }) {
                                        Scroll {
                                            GraphicTextDescriptions()
                                        }
                                        .align(Alignment.Top)
                                        .layoutWeight(Int32(1))
                                        .width(CommonConstants.FULL_PERCENT)
                                        .nestedScroll(NestedScrollOptions(NestedScrollMode.PARENT_FIRST, NestedScrollMode.SELF_FIRST))
                                        .onScrollFrameBegin { offset: Float64, state: ScrollState =>
                                            offset
                                        }
                                    }
                                    .padding(top: if (this.upDownStructure) {
                                        0
                                    } else {
                                        getResourceLength(@r(app.float.not_up_down_padding))
                                    })
                                }
                                .height(CommonConstants.FULL_PERCENT)
                                .margin(top: getResourceLength(@r(app.float.title_height)))
                            }
                            .scrollBarWidth(0)
                            .layoutWeight(Int32(1))
                            .onScrollFrameBegin { offset: Float64, state: ScrollState =>
                                let yOffset: Float64 = offset
                                if (yOffset > Float64(CommonConstants.OFFSET_ARRAY[0])) {
                                    this.isSliding = true
                                } else {
                                    this.isSliding = false
                                }
                                if (yOffset < Float64(CommonConstants.OFFSET_ARRAY[0])) {
                                    this.headerColor = @r(app.color.graphic_background)
                                } else if (yOffset < Float64(CommonConstants.OFFSET_ARRAY[1])) {
                                    this.headerColor = @r(app.color.eighty_graphic_background)
                                    this.isShowHeader = true
                                } else if (yOffset < Float64(CommonConstants.OFFSET_ARRAY[2])) {
                                    this.headerColor = @r(app.color.sixty_graphic_background)
                                    this.isShowHeader = true
                                } else if (yOffset < Float64(CommonConstants.OFFSET_ARRAY[3])) {
                                    this.headerColor = @r(app.color.forty_graphic_background)
                                    this.isShowHeader = true
                                } else if (yOffset < Float64(CommonConstants.OFFSET_ARRAY[4])) {
                                    this.headerColor = @r(app.color.twenty_graphic_background)
                                    this.isShowHeader = true
                                } else if (yOffset < Float64(CommonConstants.OFFSET_ARRAY[5])) {
                                    this.headerColor = @r(app.color.ten_graphic_background)
                                    this.isShowHeader = true
                                } else {
                                    this.isShowHeader = false
                                }
                                this.swiperHeight = Int64(Float64(CommonConstants.SWIPER_HEIGHT) - yOffset * CommonConstants.HEIGHT_COEFFICIENTS)
                                this.swiperMargin = Int64(Float64(CommonConstants.SWIPER_MARGIN) + yOffset * CommonConstants.MARGIN_COEFFICIENTS)
                                this.swiperItemSpace = Int64(Float64(CommonConstants.SWIPER_ITEM_SPACE) - yOffset * CommonConstants.MARGIN_COEFFICIENTS)
                                offset
                            }

                            // 自定义组件外包容器以应用修饰符
                            Column {
                                GraphicTextHeader()
                            }
                            .backgroundColor(this.headerColor)
                            .visibility(if (this.isShowHeader) {
                                Visibility.Visible
                            } else {
                                Visibility.Hidden
                            })
                        }
                        .layoutWeight(Int32(1))
                        .alignContent(Alignment.Top)
                        .margin(top: if (this.showSideBar) {
                            this.windowTop
                        } else {
                            0
                        })

                        Column { Row { Text("") } }
                        .visibility(if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_SM ||
                            (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_MD && this.upDownStructure)) {
                            Visibility.Visible
                        } else {
                            Visibility.None
                        })
                    }
                } else {
                    Column {
                        Column {
                            GraphicTextHeader()
                        }
                        Scroll(mainScroller) {
                            GridRow(columns: GridRowColumnOption(
                                sm: Int32(BreakpointConstants.GRID_ROW_COLUMNS[5]),
                                md: Int32(BreakpointConstants.GRID_ROW_COLUMNS[0]),
                                lg: Int32(BreakpointConstants.GRID_ROW_COLUMNS[0])
                            )) {
                                GridCol(span: if (currentBreakpoint == BreakpointConstants.BREAKPOINT_SM) {
                                    Int32(BreakpointConstants.GRID_COLUMN_SPANS[0])
                                } else if (currentBreakpoint == BreakpointConstants.BREAKPOINT_MD) {
                                    if (upDownStructure) {
                                        Int32(BreakpointConstants.GRID_COLUMN_SPANS[2])
                                    } else {
                                        Int32(BreakpointConstants.GRID_COLUMN_SPANS[0])
                                    }
                                } else {
                                    Int32(BreakpointConstants.GRID_COLUMN_SPANS[0])
                                }) {
                                    Column {
                                        Swiper {
                                            ForEach(imgList, { item: AppResource, _: Int64 =>
                                                Image(item)
                                                    .aspectRatio(CommonConstants.GRAPHIC_ASPECT_RATIO)
                                            })
                                        }
                                        Column { Row { Text("") } }
                                        .visibility(
                                            if (currentBreakpoint == BreakpointConstants.BREAKPOINT_LG ||
                                                (currentBreakpoint == BreakpointConstants.BREAKPOINT_MD && !upDownStructure)) {
                                                Visibility.Visible
                                            } else {
                                                Visibility.None
                                            }
                                        )
                                    }
                                    .layoutWeight(Int32(
                                        if (currentBreakpoint == BreakpointConstants.BREAKPOINT_LG ||
                                            (currentBreakpoint == BreakpointConstants.BREAKPOINT_MD && !upDownStructure)) {
                                            1
                                        } else {
                                            0
                                        }
                                    ))
                                    .height(
                                        if (currentBreakpoint == BreakpointConstants.BREAKPOINT_SM ||
                                            (currentBreakpoint == BreakpointConstants.BREAKPOINT_MD && upDownStructure)) {
                                            CommonConstants.FULL_PERCENT
                                        } else {
                                            CommonConstants.FULL_PERCENT
                                        }
                                    )
                                }

                                GridCol(span: if (currentBreakpoint == BreakpointConstants.BREAKPOINT_SM) {
                                    Int32(BreakpointConstants.GRID_COLUMN_SPANS[0])
                                } else if (currentBreakpoint == BreakpointConstants.BREAKPOINT_MD) {
                                    if (upDownStructure) {
                                        Int32(BreakpointConstants.GRID_COLUMN_SPANS[2])
                                    } else {
                                        Int32(BreakpointConstants.GRID_COLUMN_SPANS[0])
                                    }
                                } else {
                                    Int32(BreakpointConstants.GRID_COLUMN_SPANS[0])
                                }) {
                                    Scroll {
                                        GraphicTextDescriptions()
                                    }
                                    .scrollBarWidth(0)
                                    .align(Alignment.Top)
                                    .height(
                                        if (currentBreakpoint != BreakpointConstants.BREAKPOINT_SM) {
                                            CommonConstants.FULL_PERCENT
                                        } else {
                                            CommonConstants.FULL_PERCENT
                                        }
                                    )
                                    .width(CommonConstants.FULL_PERCENT)
                                    .nestedScroll(NestedScrollOptions(NestedScrollMode.SELF_FIRST, NestedScrollMode.SELF_FIRST))
                                }
                            }
                        }
                        .scrollBarWidth(0)
                        .layoutWeight(1)

                        Column { Row { Text("") } }
                        .visibility(
                            if (currentBreakpoint == BreakpointConstants.BREAKPOINT_SM ||
                                (currentBreakpoint == BreakpointConstants.BREAKPOINT_MD && upDownStructure)) {
                                Visibility.Visible
                            } else {
                                Visibility.None
                            }
                        )
                    }
                    .margin(top: if (showSideBar) {
                        windowTop
                    } else {
                        0
                    })                    
                }
                if (this.isFullScreen) {
                    Swiper {
                        ForEach(this.imgList, { item: AppResource, index: Int64 =>
                            Column {
                                Image(item)
                                    .aspectRatio(CommonConstants.GRAPHIC_ASPECT_RATIO)
                                    .geometryTransition(CommonConstants.GRAPHIC_GEOMETRY_ID)
                                    .transition(TransitionEffect.OPACITY)
                                    .id(CommonConstants.GRAPHIC_IMAGE_ID)
                                    .onClick({ _ =>
                                        this.isFullScreen = false
                                        this.fullImageIndex = index
                                    })
                                    .gesture(
                                        PinchGesture(fingers: 2)
                                            .onActionUpdate({ evt: GestureEvent =>
                                                this.isFullScreen = false
                                                this.fullImageIndex = index
                                            })
                                    )
                            }
                            .justifyContent(FlexAlign.Center)
                            .alignItems(HorizontalAlign.Center)
                            .onClick({ _ =>
                                this.isFullScreen = false
                            })
                            .backgroundColor(Color.BLACK)
                            .height(CommonConstants.FULL_PERCENT)
                            .width(CommonConstants.FULL_PERCENT)
                        })
                    }
                    .backgroundColor(Color.BLACK)
                    .index(UInt32(this.fullImageIndex))
                    .height(CommonConstants.FULL_PERCENT)
                    .width(CommonConstants.FULL_PERCENT)
                }
            }
            .height(CommonConstants.FULL_PERCENT)
        }
        .backgroundColor(@r(app.color.graphic_background))
        .showSideBar(this.showSideBar)
        .sideBarPosition(SideBarPosition.End)
        .showControlButton(false)
        .minSideBarWidth(BreakpointType(CommonConstants.FULL_PERCENT, CommonConstants.FORTY_PERCENT_STRING, CommonConstants.THIRTY_THREE_PERCENT).getValue(this.currentBreakpoint))
        .padding(top: if (this.isSliding || this.showSideBar || this.isFullScreen) {
            0
        } else {
            this.windowTop
        }, bottom: if (this.isFullScreen) {
            0
        } else {
            this.windowBottom
        })
    }
}
