package ohos_app_cangjie_entry.pages

internal import kit.UIKit.*
internal import ohos.component.*
internal import ohos.resource_manager.*
import ohos.state_macro_manage.*
import ohos.state_manage.*
import ohos.router.Router
import ohos_app_cangjie_entry.constants.BreakpointConstants
import ohos_app_cangjie_entry.constants.CommonConstants
import std.collection.ArrayList

@Entry
@Component
class Index {
    @StorageLink["currentBreakpoint"] var currentBreakpoint: String = BreakpointConstants.BREAKPOINT_LG
    @StorageLink["pageShow"] var pageShow: String = CommonConstants.PAGE_ROUTER_INDEX
    @StorageLink["windowTop"] var windowTop: Float64 = 0.0
    @StorageLink["windowBottom"] var windowBottom: Float64 = 0.0

    let highlights: ArrayList<(String, String)> = ArrayList(
        [
            ("全景直播", "实时体验门店氛围，互动参与感十足"),
            ("智能动效", "沉浸式 3D 菜品展示，细节一览无遗"),
            ("闪送到家", "覆盖 180+ 城市，平均 30 分钟送达"),
            ("会员礼遇", "专属折扣与积分福利，尊享礼遇")
        ]
    )

    public override func aboutToAppear(): Unit {
        this.windowTop = 0.0
        this.windowBottom = 0.0
    }

    private func heroHeight(): Length {
        if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_SM) {
            return 320.vp
        }
        if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_MD) {
            return 360.vp
        }
        return 420.vp
    }

    private func featureCardWidth(): Length {
        if (this.currentBreakpoint == BreakpointConstants.BREAKPOINT_LG) {
            return 48.percent
        }
        return CommonConstants.FULL_PERCENT
    }

    @Builder
    func heroSection() {
        Stack {
            Image(@r(app.media.shopHeaderImage))
                .width(CommonConstants.FULL_PERCENT)
                .height(this.heroHeight())
                .objectFit(ImageFit.Cover)
                .borderRadius(36)
            Column(14) {
                Row(10) {
                    Text("会员礼遇")
                        .fontSize(14)
                        .fontWeight(CommonConstants.FONT_WEIGHT_600)
                        .fontColor(Color.WHITE)
                    Row(6) {
                        Text("尊享福利")
                            .fontSize(12)
                            .fontColor(Color.WHITE)
                    }
                    .padding(
                        left: 14.vp,
                        right: 14.vp,
                        top: 6.vp,
                        bottom: 6.vp
                    )
                    .backgroundColor(Color(0x33FFFFFF))
                    .borderRadius(20)
                }
                Text(@r(app.string.shop_information_title))
                    .fontSize(34)
                    .fontWeight(CommonConstants.FONT_WEIGHT_700)
                    .fontColor(Color.WHITE)
                Text(@r(app.string.shop_information_subtitle))
                    .fontSize(16)
                    .fontColor(@r(app.color.sixty_white))
                Row(12) {
                    Row {
                        Text("立即探索")
                            .fontSize(16)
                            .fontWeight(CommonConstants.FONT_WEIGHT_600)
                            .fontColor(Color(0xFF1B1C20))
                    }
                    .padding(
                        left: 22.vp,
                        right: 22.vp,
                        top: 10.vp,
                        bottom: 10.vp
                    )
                    .backgroundColor(Color.WHITE)
                    .borderRadius(24)
                    .onClick { _ => Router.push(url: CommonConstants.PAGE_ROUTER_FOOD_LIST) }
                    Blank()
                    Column(4) {
                        Text("4.8")
                            .fontSize(34)
                            .fontWeight(CommonConstants.FONT_WEIGHT_700)
                            .fontColor(Color.WHITE)
                        Text("综合评分")
                            .fontSize(12)
                            .fontColor(Color(0xFFE0E4F8))
                    }
                }
            }
            .padding(28)
            .align(Alignment.BottomStart)
            .width(CommonConstants.FULL_PERCENT)
            .backgroundColor(Color(0x55000000))
            .borderRadius(36)
        }
        .width(CommonConstants.FULL_PERCENT)
        .height(this.heroHeight())
        .clip(true)
    }

    private func featureCardData(): Array<(String, String, String, UInt32)> {
        [
            (getResourceString(@r(app.string.food_list)), "精选餐单", CommonConstants.PAGE_ROUTER_FOOD_LIST, 0xFF2B2E5B),
            (getResourceString(@r(app.string.graphic_text)), "沉浸式图文笔记", CommonConstants.PAGE_ROUTER_GRAPHIC_TEXT, 0xFF1E1F3B),
            (getResourceString(@r(app.string.living_page)), "直播带你探店", CommonConstants.PAGE_ROUTER_LIVING, 0xFF2B1C40),
            (getResourceString(@r(app.string.shop_information_tab_recommend)), "热力单品推荐", CommonConstants.PAGE_ROUTER_FOOD_LIST, 0xFF3D2D26)
        ]
    }

    @Builder
    func featureSection() {
        Column(CommonConstants.COLUMN_SPACE) {
            Row {
                Text("智能灵感卡片")
                    .fontSize(24)
                    .fontWeight(CommonConstants.FONT_WEIGHT_700)
                    .fontColor(Color(0xFF22242E))
                Blank()
                Text("实时推荐")
                    .fontSize(14)
                    .fontColor(Color(0xFF8B8EA3))
            }
            Flex(FlexParams(wrap: FlexWrap.Wrap, justifyContent: FlexAlign.SpaceBetween)) {
                ForEach(this.featureCardData(), itemGeneratorFunc: { item: (String, String, String, UInt32), _: Int64 =>
                    Column(12) {
                        Row {
                            Text(item[0])
                                .fontSize(22)
                                .fontWeight(CommonConstants.FONT_WEIGHT_700)
                                .fontColor(Color.WHITE)
                            Blank()
                            Image(@r(app.media.icon_more))
                                .width(20)
                                .height(20)
                                .opacity(0.7)
                        }
                        Text(item[1])
                            .fontSize(15)
                            .fontColor(Color(0xFFE4E8FF))
                        Row(10) {
                            Row {
                                Text("立即探索")
                                    .fontSize(14)
                                    .fontWeight(CommonConstants.FONT_WEIGHT_600)
                                    .fontColor(Color.WHITE)
                            }
                            .padding(left: 18.vp, right: 18.vp, top: 8.vp, bottom: 8.vp)
                            .backgroundColor(Color(0x33FFFFFF))
                            .borderRadius(20)
                            Blank()
                            Text("GO")
                                .fontSize(14)
                                .fontWeight(CommonConstants.FONT_WEIGHT_600)
                                .fontColor(Color(0xFFE4E8FF))
                                .padding(left: 8.vp, right: 8.vp, top: 4.vp, bottom: 4.vp)
                        }
                    }
                    .padding(24)
                    .backgroundColor(Color(item[3]))
                    .borderRadius(32)
                    .shadow(radius: 32, color: Color(0x25000000))
                    .width(this.featureCardWidth())
                    .margin(bottom: 16.vp)
                    .onClick({ e: ClickEvent => Router.push(url: item[2]) })
                })
            }
        }
        .width(CommonConstants.FULL_PERCENT)
    }

    @Builder
    func storySection() {
        Column(10) {
            Text("店铺故事")
                .fontSize(24)
                .fontWeight(CommonConstants.FONT_WEIGHT_700)
                .fontColor(Color(0xFF22242E))
            Text("走近美食背后的匠心与温度")
                .fontSize(15)
                .fontColor(Color(0xFF7C8190))
            Row(10) {
                Text("超 180+ 城市同步上线")
                    .fontSize(13)
                    .fontColor(Color(0xFF4E4F53))
                Text("30min 送达")
                    .fontSize(13)
                    .fontColor(Color(0xFF4E4F53))
            }
        }
        .padding(24)
        .backgroundColor(Color(0xFFF7F8FC))
        .borderRadius(32)
        .width(CommonConstants.FULL_PERCENT)
    }

    @Builder
    func highlightsSection() {
        Column(CommonConstants.COLUMN_SPACE) {
            Text("体验亮点")
                .fontSize(24)
                .fontWeight(CommonConstants.FONT_WEIGHT_700)
                .fontColor(Color(0xFF22242E))
            Column(12) {
                ForEach(this.highlights, itemGeneratorFunc: { item: (String, String), index: Int64 =>
                    Row(14) {
                        Column(4) {
                            Text(if ((index + 1) < 10) { "0${index + 1}" } else { "${index + 1}" })
                                .fontSize(16)
                                .fontWeight(CommonConstants.FONT_WEIGHT_600)
                                .fontColor(Color(0xFF9FA3B4))
                            Text("亮点")
                                .fontSize(12)
                                .fontColor(Color(0xFFCBCFE3))
                        }
                        Column {
                            Text(item[0])
                                .fontSize(18)
                                .fontWeight(CommonConstants.FONT_WEIGHT_700)
                                .fontColor(Color(0xFF1B1C20))
                            Text(item[1])
                                .fontSize(14)
                                .fontColor(Color(0xFF8B8EA3))
                        }
                        .layoutWeight(1)
                        Image(@r(app.media.icon_more))
                            .width(20)
                            .height(20)
                            .opacity(0.6)
                    }
                    .padding(18)
                    .borderRadius(24)
                    .backgroundColor(Color(0xFFFDFDFE))
                    .shadow(radius: 30, color: Color(0x15000000))
                })
            }
        }
        .width(CommonConstants.FULL_PERCENT)
    }

    @Builder
    func shopShowcaseSection() {
        Column(CommonConstants.COLUMN_SPACE) {
            Row {
                Column(6) {
                    Text("实时互动点餐")
                        .fontSize(24)
                        .fontWeight(CommonConstants.FONT_WEIGHT_700)
                        .fontColor(Color(0xFF22242E))
                    Text("多端同步，随时掌握店铺动态")
                        .fontSize(14)
                        .fontColor(Color(0xFF7C8190))
                }
                Blank()
                Text("LIVE")
                    .fontSize(12)
                    .fontWeight(CommonConstants.FONT_WEIGHT_600)
                    .fontColor(Color(0xFF5A5CF5))
                    .padding(left: 14.vp, right: 14.vp, top: 6.vp, bottom: 6.vp)
                    .backgroundColor(Color(0x205A5CF5))
                    .borderRadius(18)
            }
            Column {
                ShopDisplayHost()
            }
            .borderRadius(36)
            .clip(true)
            .backgroundColor(Color.WHITE)
            .shadow(radius: 40, color: Color(0x14000000))
        }
        .padding(24)
        .backgroundColor(Color(0xFFEFF2FF))
        .borderRadius(36)
        .width(CommonConstants.FULL_PERCENT)
    }

    func build() {
        Scroll() {
            Column(CommonConstants.COLUMN_SPACE) {
                this.heroSection()
                this.featureSection()
                this.storySection()
                this.highlightsSection()
                this.shopShowcaseSection()
            }
            .padding(24)
            .width(CommonConstants.FULL_PERCENT)
            .padding(bottom: this.windowBottom)
        }
        .width(CommonConstants.FULL_PERCENT)
        .height(CommonConstants.FULL_PERCENT)
        .backgroundColor(@r(app.color.page_background))
    }
}

@Component
class ShopDisplayHost {
    @Provide["pageInfo"] var pageInfo: NavPathStack = NavPathStack()
    @Provide["ifShowSides"] var ifShowSides: Bool = false
    @Provide["ifShowShopDisplay"] var ifShowShopDisplay: Bool = true

    func build() {
        ShopDisplay()
    }
}


