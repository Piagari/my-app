package ohos_app_cangjie_entry.constants

internal import kit.UIKit.*
internal import ohos.component.*
internal import ohos.resource_manager.*
import ohos.state_macro_manage.r
internal import ohos.state_manage.*

public class DishDetailConstants {
    public static let DISH_DETAILS_COLUMN: Array<String> = ["商品描述", "原料", "分量", "荤素", "制作方法"]
    public static let DISH_DETAILS_COLUMN_VALUE: Array<String> = ["口感微辣，现烤现卖，让您品尝到美味的炸鸡", "鸡肉", "1人份", "荤素", "烤"]
    public static let RECOMMENDED_PAIRING_IMAGE: Array<Array<AppResource>> = [
        [@r(app.media.recommended1), @r(app.media.recommended2), @r(app.media.recommended3)],
        [@r(app.media.recommended1), @r(app.media.recommended4), @r(app.media.recommended5)],
        [@r(app.media.recommended1), @r(app.media.recommended2), @r(app.media.recommended3)]
    ]
    public static let RECOMMENDED_PAIRING_NAME: Array<Array<String>> = [
        ["美味炸鸡", "沙拉健康饮食", "糕点"],
        ["美味炸鸡", "曲奇饼干", "小点心糕点"],
        ["美味炸鸡", "沙拉健康饮食", "糕点"]
    ]
    public static let RECOMMENDED_PAIRING_PRICE: Array<Array<Float64>> = [
        [45.98, 12.0, 20.0],
        [45.98, 12.0, 30.0],
        [45.98, 12.0, 20.0]
    ]
    public static let RECOMMENDED_PAIRING_COMBINATION_PRICE: Array<Float64> = [60.0, 70.0, 60.0]
    public static let RECOMMENDED_PAIRING_COMBINATION_ORIGINAL_PRICE: Array<Float64> = [77.98, 87.98, 77.98]
    public static let COMMENT_AVATAR_IMAGE: Array<AppResource> = [
        @r(app.media.commentAvatar1),
        @r(app.media.commentAvatar2),
        @r(app.media.commentAvatar3),
        @r(app.media.commentAvatar4)
    ]
    public static let COMMENT_NAME_LIST: Array<String> = ["Sanger", "北冰洋", "蓝莓小子", "会飞的鱼儿"]
    public static let COMMENT_VALUE_LIST: Array<String> = [
        "包装很不错，打开里面看到的体积比一般的烤鸡大，咬下去第一口有汁水，很棒！",
        "味道很不错！值得一吃.",
        "肉质绝了，一个人吃它满足了.",
        "大吉大利，今晚吃鸡."
    ]
    public static let COMMENT_DATE_LIST: Array<String> = ["2023.12.05", "2023.12.01", "2023.12.01", "2023.12.01"]
    public static let COMMENT_FILTERING_LIST: Array<String> = ["有图/视频", "好评", "差评", "其他"]
    public static let PRODUCT_TAG_LIST: Array<String> = ["美味回味无穷", "5位回头客推荐", "近期500+人下单", "其他"]
}
