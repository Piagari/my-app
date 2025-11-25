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
internal import ohos_app_cangjie_entry.utils.BreakpointType

// @Reusable  // TODO: support for Reusable
@Component
public class GraphicTextSwiper {

    @StorageLink["currentBreakpoint"] var currentBreakpoint: String = BreakpointConstants.BREAKPOINT_LG
    @Consume["upDownStructure"] var upDownStructure: Bool
    @Consume["showSideBar"] var showSideBar: Bool
    @Consume["isFullScreen"] var isFullScreen: Bool
    @Consume["fullImageIndex"] var fullImageIndex: Int64
    @Consume["imgList"] var imgList: Array<AppResource>
    @Consume["swiperHeight"] var swiperHeight: Int64
    @Consume["swiperMargin"] var swiperMargin: Int64
    @Consume["swiperItemSpace"] var swiperItemSpace: Int64
    let swiperController: SwiperController = SwiperController()

    public override func aboutToAppear() {
        // this.swiperController.changeIndex(this.fullImageIndex)  // TODO: changeIndex
    }

//    public override func aboutToReuse() {
//        // this.swiperController.changeIndex(this.fullImageIndex)  // TODO: changeIndex
//    }


    func build() {
        Column {
            Swiper(this.swiperController) {
                ForEach(this.imgList, { item: AppResource, index: Int64 =>
                    Column {
                        Image(item)
                            .width(100.percent)
                            .borderRadius(if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_SM) {
                                0.vp
                            } else {
                                getResourceLength(@r(app.float.image_border))
                            })
                            .height(CommonConstants.FULL_PERCENT)
                            .onClick({ _: ClickEvent =>
                                animateTo(AnimateParam(duration: Int32(CommonConstants.ANIMATE_DURATION),
                                                        curve: Curve.Friction), { =>
                                    this.isFullScreen = true
                                    this.fullImageIndex = index
                                })
                            })
//                            .gesture(
//                                PinchGesture(fingers: 2)
//                                    .onActionUpdate({ event: GestureEvent =>
//                                        animateTo(duration: CommonConstants.ANIMATE_DURATION, curve: Curve.Friction, { =>
//                                            this.isFullScreen = true
//                                            this.fullImageIndex = index
//                                        })
//                                    })
//                            )
                    }
                })
            }
            .layoutWeight(if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_SM ||
                (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_MD && this.upDownStructure)) {
                0
            } else {
                1
            })
            .height((if (this.upDownStructure) {
                BreakpointType(CommonConstants.TEXT_SWIPER_HEIGHT, this.swiperHeight.vp,
                    this.swiperHeight.vp).getValue(this.currentBreakpoint)
            } else {
                BreakpointType(CommonConstants.TEXT_SWIPER_HEIGHT, this.swiperHeight.vp,
                    this.swiperHeight.vp).getValue(this.currentBreakpoint) // Length auto
            }))
            .width(if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG && !this.showSideBar) {
                400.vp
            } else if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_MD && this.upDownStructure) {
                CommonConstants.FULL_PERCENT
            } else {
                CommonConstants.FULL_PERCENT
            })
            .displayCount(1)
            .displayMode(SwiperDisplayMode.Stretch)
//            .prevMargin(if (this.upDownStructure && this.currentBreakpoint == BreakpointConstants.BREAKPOINT_MD) {
//                this.swiperMargin
//            } else {
//                0
//            })
//            .nextMargin(if (this.upDownStructure && this.currentBreakpoint == BreakpointConstants.BREAKPOINT_MD) {
//                this.swiperMargin
//            } else {
//                0
//            })
            .itemSpace(if (this.upDownStructure && this.currentBreakpoint == BreakpointConstants.BREAKPOINT_MD) {
                this.swiperItemSpace
            } else {
                0
            })
            .cachedCount(4)
            .indicator(false)
            .index(UInt32(this.fullImageIndex))
            .geometryTransition("picture")
            .transition(TransitionEffect.OPACITY)
            .onChange({ index: Int32 =>
                this.fullImageIndex = Int64(index)
            })

            Row {
                ForEach(this.imgList, { item: AppResource, index: Int64 =>
                    Row {
                    }
                    .width(if (this.fullImageIndex == index) {
                        getResourceLength(@r(app.float.img_list_width))
                    } else {
                        getResourceLength(@r(app.float.img_choose_width))
                    })
                    .height(8)
                    .backgroundColor(if (this.fullImageIndex == index) {
                        getResourceColor(@r(app.color.swiper_img_background))
                    } else {
                        getResourceColor(@r(app.color.swiper_choose_background))
                    })
                    .margin(
                        left: getResourceLength(@r(app.float.five_margin)),
                        right: getResourceLength(@r(app.float.five_margin))
                    )
                    .borderRadius(getResourceLength(@r(app.float.add_cart_border)))
                })
            }
            .margin(
                top: getResourceLength(@r(app.float.swiper_margin_top)),
                bottom: getResourceLength(@r(app.float.swiper_margin_bottom))
            )
            .justifyContent(FlexAlign.Center)
        }
        .padding(
            top: if (this.upDownStructure) {
                getResourceLength(@r(app.float.padding_small))
            } else {
                getResourceLength(BreakpointType(@r(app.float.padding_small), @r(app.float.swiper_padding_md),
                    @r(app.float.padding_small)).getValue(this.currentBreakpoint))
            },
            left: if (this.upDownStructure) {
                getResourceLength(BreakpointType(@r(app.float.zero_padding), @r(app.float.zero_padding),
                    @r(app.float.padding_header)).getValue(this.currentBreakpoint))
            } else {
                getResourceLength(BreakpointType(@r(app.float.zero_padding), @r(app.float.common_padding),
                    @r(app.float.padding_header)).getValue(this.currentBreakpoint))
            },
            right: if (this.upDownStructure) {
                getResourceLength(BreakpointType(@r(app.float.zero_padding), @r(app.float.zero_padding),
                    @r(app.float.padding_header)).getValue(this.currentBreakpoint))
            } else {
                getResourceLength(BreakpointType(@r(app.float.zero_padding), @r(app.float.common_padding),
                    @r(app.float.padding_header)).getValue(this.currentBreakpoint))
            }
        )
        .width(if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG && !this.showSideBar) {
            CommonConstants.SEVENTY_PERCENT
        } else {
            CommonConstants.FULL_PERCENT
        })
    }

}
