package ohos_app_cangjie_entry.constants

internal import kit.UIKit.*
internal import ohos.component.*
internal import ohos.resource_manager.*
import ohos.state_macro_manage.r
internal import ohos.state_manage.*

public class ShopDisplayConstants {
    public static let SHOP_NAME: String = "美味精品餐厅"
    public static let SHOP_RATING: Float64 = 4.8
    public static let SHOP_PROFILE: String = ResourceToString(@r(app.string.shop_profile))
    public static let SHOP_RANKING: String = "当地素食榜第2名"
    public static let SHOP_ANNOUNCEMENTS: String = "公告：来自南方独有的特质汤粉、炒粉、秘制慢火熬制汤底，欢迎新老顾客品尝."
    public static let SHOP_TAGS: Array<String> = [
        ResourceToString(@r(app.string.shop_tag_one)),
        ResourceToString(@r(app.string.shop_tag_two)),
        ResourceToString(@r(app.string.shop_tag_three))
    ]
    public static let DISH_NAME_LIST: Array<String> = [
        "辣椒炒肉", 
        "必点白切香油鸡+饭+配菜", 
        "老师傅美味炒饭", 
        "美味牛排", 
        "美味点心大厨精心制作"
    ]
    public static let DISH_TAG_LIST: Array<String> = [
        "本店销量热销菜系", 
        "本店销量热销菜系", 
        "本店销量热销菜系", 
        "本店销量热销菜系", 
        "本店销量热销菜系"
    ]
    public static let DISH_PROFILE_LIST: Array<String> = [
        "月售1000+  好评率91%", 
        "月售1000+  好评率91%", 
        "月售1000+  好评率91%", 
        "月售1000+  好评率91%", 
        "月售1000+  好评率91%"
    ]
    public static let DISH_PRICE_LIST: Array<String> = [
        "20.8", 
        "30.8", 
        "59.9", 
        "50.8", 
        "40.8"
    ]
    public static let DISH_ORIGINAL_PRICE_LIST: Array<String> = [
        "30", 
        "40", 
        "80", 
        "70", 
        "60"
    ]
    public static let DISH_IMAGE_LIST: Array<AppResource> = [
        @r(app.media.ShopGoods4), 
        @r(app.media.ShopGoods6), 
        @r(app.media.ShopGoods5), 
        @r(app.media.ShopGoods7), 
        @r(app.media.ShopGoods8)
    ]
    public static let DISH_ADD_OR_CHOICE: Array<Int64> = [1, 0, 1, 1, 1]

}
