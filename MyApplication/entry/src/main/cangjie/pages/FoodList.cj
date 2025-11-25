package ohos_app_cangjie_entry.pages

internal import kit.UIKit.*
internal import ohos.component.*
internal import ohos.resource_manager.*
import ohos.state_macro_manage.*
import ohos.state_macro_manage.r
import ohos.state_manage.*
import ohos.router.Router
import ohos_app_cangjie_entry.constants.CommonConstants
internal import std.collection.ArrayList

@Entry
@Component
class FoodList {

    @StorageLink["windowBottom"] var windowBottom: Float64 = 0.0
    @State var activeCategory: Int64 = 0

    let categories: Array<(String, String)> = [
        ("热销推荐", "TOP"),
        ("本周新品", "NEW"),
        ("咖啡烘焙", "BREW"),
        ("甜品轻食", "SWEET")
    ]

    let menuCards: Array<(AppResource, String, String, String, String)> = [
        (@r(app.media.ShopGoods1), "柚香雪蟹沙拉", "鲜蟹+柚子酱·当天限量", "¥68", "TOP"),
        (@r(app.media.ShopGoods2), "迷迭香牛油果吐司", "超级食材能量配方", "¥42", "TOP"),
        (@r(app.media.ShopGoods3), "京都抹茶巴斯克", "低糖烧烤风味·双拼可选", "¥36", "SWEET"),
        (@r(app.media.ShopGoods4), "烟熏三文鱼便当", "轻卡主食约20kcal", "¥55", "NEW"),
        (@r(app.media.ShopGoods5), "南洋椰浆饭", "当季香料·限定口味", "¥48", "NEW"),
        (@r(app.media.ShopGoods6), "海盐焦糖拿铁", "冷萃基底·无负担", "¥32", "BREW")
    ]

    func convertArrayListToArray(list: ArrayList<(AppResource, String, String, String, String)>, size: Int64, menuCards: Array<(AppResource, String, String, String, String)>): Array<(AppResource, String, String, String, String)> {
        return Array<(AppResource, String, String, String, String)>(size, { i =>
            match (list.get(i)) {
                case Some(value) => value
                case None => menuCards[0]
            }
        })
    }

    func getFilteredMenuCards(): Array<(AppResource, String, String, String, String)> {
        let categoryTag: String = this.categories[this.activeCategory][1]
        var resultList: ArrayList<(AppResource, String, String, String, String)> = ArrayList()
        for (item in this.menuCards) {
            if (item[4] == categoryTag) {
                resultList.add(item)
            }
        }
        let size: Int64 = resultList.size
        let menuCardsRef: Array<(AppResource, String, String, String, String)> = this.menuCards
        return this.convertArrayListToArray(resultList, size, menuCardsRef)
    }

    @Builder
    func categoryChip(title: String, tag: String, index: Int64) {
        Column(6) {
            Text(tag)
                .fontSize(11)
                .fontColor(Color(0xFF9FA3B4))
            Text(title)
                .fontSize(18)
                .fontWeight(CommonConstants.FONT_WEIGHT_700)
                .fontColor(if (this.activeCategory == index) { Color(0xFF1F1F27) } else { Color(0xFF6B6F82) })
        }
        .padding(18)
        .backgroundColor(if (this.activeCategory == index) { Color(0xFFE9EBFF) } else { Color(0xFFF8F9FD) })
        .borderRadius(28)
        .onClick { _ => this.activeCategory = index }
    }

    @Builder
    func menuCard(item: (AppResource, String, String, String, String)) {
        Row(18) {
            Image(item[0])
                .width(84)
                .height(84)
                .borderRadius(24)
                .objectFit(ImageFit.Cover)
            Column(6) {
                Text(item[1])
                    .fontSize(18)
                    .fontWeight(CommonConstants.FONT_WEIGHT_700)
                    .fontColor(Color(0xFF1F1F27))
                Text(item[2])
                    .fontSize(13)
                    .fontColor(Color(0xFF7A7F92))
                Row(8) {
                    Text(item[3])
                        .fontSize(18)
                        .fontWeight(CommonConstants.FONT_WEIGHT_700)
                        .fontColor(Color(0xFF2C2E46))
                    Blank()
                    Text("加入心愿单")
                        .fontSize(12)
                        .fontColor(Color(0xFF5A5CF5))
                        .onClick { _ => Router.push(url: CommonConstants.PAGE_ROUTER_INDEX) }
                }
            }
        }
        .padding(20)
        .backgroundColor(Color.WHITE)
        .borderRadius(32)
        .shadow(radius: 28, color: Color(0x14000000))
        .margin(bottom: 18)
    }

    func build() {
        Scroll() {
            Column(20) {
                Row(12) {
                    Image(@r(app.media.v2_ic_public_back))
                        .width(36)
                        .height(36)
                        .onClick { _ => Router.back() }
                    Column {
                        Text("FoodList")
                            .fontSize(28)
                            .fontWeight(CommonConstants.FONT_WEIGHT_700)
                        Text("精选菜单")
                            .fontSize(14)
                            .fontColor(Color(0xFF7C8190))
                    }
                }

                Column(12) {
                    ForEach(this.categories, itemGeneratorFunc: { item: (String, String), index: Int64 =>
                        this.categoryChip(item[0], item[1], index)
                    })
                }
                .width(CommonConstants.FULL_PERCENT)

                Column {
                    ForEach(this.getFilteredMenuCards(), itemGeneratorFunc: { card: (AppResource, String, String, String, String), _: Int64 =>
                        this.menuCard(card)
                    })
                }
            }
            .padding(24)
            .width(CommonConstants.FULL_PERCENT)
            .padding(bottom: this.windowBottom + 24.0)
            .backgroundColor(Color(0xFFF3F4FB))
        }
        .backgroundColor(Color(0xFFF3F4FB))
    }
}
