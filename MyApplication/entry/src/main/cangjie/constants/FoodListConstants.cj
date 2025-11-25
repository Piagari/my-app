package ohos_app_cangjie_entry.constants

internal import kit.UIKit.*
internal import ohos.component.*
internal import ohos.resource_manager.*
import ohos.state_macro_manage.r
internal import ohos.state_manage.*
internal import ohos.ability.*

public func ResourceToString(resource: AppResource): String {
    return getResourceString(resource)
}

public class FoodListConstants {
    public static let TABS_LIST: Array<String> = [ResourceToString(@r(app.string.tab_one)), ResourceToString(@r(app.string.tab_two)),
        ResourceToString(@r(app.string.tab_three)), ResourceToString(@r(app.string.tab_four)),
        ResourceToString(@r(app.string.tab_five)), ResourceToString(@r(app.string.tab_six)),
        ResourceToString(@r(app.string.tab_seven)), ResourceToString(@r(app.string.tab_eight))]
    
    public static let FOOD_ITEM_IMAGE: Array<AppResource> = [@r(app.media.ShopGoods1), @r(app.media.ShopGoods2),
        @r(app.media.ShopGoods3), @r(app.media.ShopGoods4), @r(app.media.ShopGoods5)]
    
    public static let FOOD_ITEM_NAME: Array<String> = ["美味精品餐厅", "家常菜", "烘焙蛋糕店•甜点", "素食餐厅", "老师傅美味炒饭"]

    public static let FOOD_ITEM_RESERVATION: Array<Bool> = [false, false, true, true, true]

    public static let FOOD_ITEM_RATING: Array<Float64> = [4.0, 5.0, 4.0, 4.0, 4.0]

    public static let FOOD_ITEM_PRICE_PERSON: Array<Int64> = [60, 45, 130, 130, 130]

    public static let FOOD_ITEM_LOCATION_LABEL: Array<String> = ["汉堡", "湘菜馆", "甜点/蛋糕", "粤菜馆", "粤菜馆"]

    public static let FOOD_ITEM_DISTANCE: Array<String> = ["3.3km", "<500m", "1.3km", "3.3km"]

    public static let FOOD_ITEM_RAKING: Array<Array<String>> = [["当地西餐榜第3名", "当地炸鸡榜第5名"], ["当地湘菜榜第5名", "新中式风格"],
        ["当地甜点榜第2名"], ["当地粤菜榜第6名"], ["当地粤菜榜第6名"]]

    public static let FOOD_ITEM_PRICE: Array<Int64> = [78, 78, 68, 78, 78]

    public static let FOOD_ITEM_ORIGINAL_PRICE: Array<Int64> = [90, 90, 80, 90, 90]

    public static let FOOD_ITEM_RECOMMENDED: Array<String> = ["【牛肉汉堡】双人套餐含可乐+薯条", "【进店必吃】辣椒炒肉3人份套餐（不含米饭）",
        "送男友、女友，情侣暴富女神蛋糕，6英寸，3公里内免费配送", "美味专属双人套餐", "经典美味套餐，饱肚子"]
}
