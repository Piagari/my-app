package ohos_app_cangjie_entry.view

internal import kit.UIKit.*
internal import ohos.component.*
internal import ohos.resource_manager.*
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.Provide
import ohos.state_macro_manage.Consume
import ohos.state_macro_manage.State
import ohos.state_macro_manage.StorageLink
import ohos.state_macro_manage.r
internal import ohos.state_manage.*
internal import ohos_app_cangjie_entry.constants.BreakpointConstants
internal import ohos_app_cangjie_entry.constants.CommonConstants
internal import ohos_app_cangjie_entry.utils.BreakpointType

@Component
public class ShopOrderList {
    @StorageLink["currentBreakpoint"] var currentBreakpoint: String = BreakpointConstants.BREAKPOINT_LG
    @StorageLink["windowTop"] var windowTop: Float64 = 0.0
    @StorageLink["windowBottom"] var windowBottom: Float64 = 0.0
    @Provide["ifScroll"] var ifScroll: Bool = false
    @Consume["ifShowSides"] var ifShowSides: Bool
    @Consume["shopPageInfo"] var shopPageInfo: NavPathStack = NavPathStack()
    @State var topTabsIndex: Int64 = 0
    let topTabsController: TabsController = TabsController()
    let tabsList: Array<String> = [
        getResourceString(@r(app.string.order)), getResourceString(@r(app.string.appraise)),
        getResourceString(@r(app.string.preferential)), getResourceString(@r(app.string.business))]

    func build() {
        Column {
            Row {
                ForEach(this.tabsList, { item: String, index: Int64 =>
                    Column {
                        Stack(Alignment.Bottom) {
                            Text(item)
                                .fontSize(getResourceLength(@r(app.float.food_data_font)))
                                .fontWeight(CommonConstants.FONT_WEIGHT_600)
                                .margin(bottom: getResourceLength(@r(app.float.eight_padding)))
                            Divider()
                                .vertical(false)
                                .color(getResourceColor(@r(app.color.currency_symbol)))
                                .width(getResourceLength(@r(app.float.dish_lg)))
                                .strokeWidth(2)
                                .visibility(if (this.topTabsIndex == index) { Visibility.Visible } else { Visibility.None })
                        }
                    }
                    .onClick({ _: ClickEvent =>
                        this.topTabsIndex = index
                        this.topTabsController.changeIndex(Int32(index))
                    })
                    .padding(right: getResourceLength(@r(app.float.padding_small)))
                })
            }
            .padding(left: if (this.ifShowSides) {
                BreakpointType(getResourceLength(@r(app.float.padding_small)), getResourceLength(@r(app.float.padding_small)), getResourceLength(@r(app.float.common_padding))).getValue(this.currentBreakpoint)
            } else {
                BreakpointType(getResourceLength(@r(app.float.padding_small)), getResourceLength(@r(app.float.common_padding)), getResourceLength(@r(app.float.common_padding))).getValue(this.currentBreakpoint)
            })

            Tabs(this.topTabsController) {
                ForEach(this.tabsList, { item: String, index: Int64 =>
                    TabContent {
                        ShopMenu()
                    }
                })
            }
            .layoutWeight(1)
            .barHeight(0)
            .vertical(false)
            .onChange({ index: Int32 =>
                this.topTabsIndex = Int64(index)
            })
            .barMode(BarMode.Scrollable)
        }
        .alignItems(HorizontalAlign.Start)
        .margin(top: if (this.ifScroll) { this.windowTop } else { getResourceLength(@r(app.float.tabs_padding)) })
    }
}
