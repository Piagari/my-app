package ohos_app_cangjie_entry.constants

internal import kit.UIKit.*
internal import ohos.component.*
internal import ohos.resource_manager.*
internal import ohos.state_manage.*

public class CommonConstants {

    public static let FULL_PERCENT: Length = 100.percent
    public static let FONT_WEIGHT_500: FontWeight = FontWeight.W500
    public static let TEXT_OPACITY: Array<Float64> = [1.0, 0.4, 0.6, 0.05]
    public static let WINDOW_UTIL: String = "windowUtil"
    public static let DEFAULT_WINDOW_WIDTH: Int64 = 331
    public static let LG_SIDEBAR_WIDTH: Int64 = 96
    public static let TWO: Int64 = 2
    public static let THREE: Int64 = 3
    public static let FOUR: Int64 = 4
    public static let FIVE: Int64 = 5
    public static let WIDTH_UNIT: String = "vp"
    public static let SCREEN_DPI_CONSTANT: Int64 = 160
    public static let DEVICE_TYPES: Array<String> = ["2in1"]
    public static let TAB_BAR_HEIGHT: Int64 = 56
    public static let BOTTOM_RECT_HEIGHT: Int64 = 24
    public static let SWIPER_HEIGHT: Int64 = 367
    public static let SWIPER_MARGIN: Int64 = 172
    public static let SWIPER_ITEM_SPACE: Int64 = 12
    public static let GRAPHIC_ASPECT_RATIO: Float64 = 0.74
    public static let DEFAULT_DURATION: Int64 = 500


    public static let HEIGHT_COEFFICIENTS: Float64 = 0.2
    public static let MARGIN_COEFFICIENTS: Float64 = 0.1
    public static let FONT_WEIGHT_700: FontWeight = FontWeight.W700
    public static let FONT_WEIGHT_400: FontWeight = FontWeight.W400
    public static let FONT_WEIGHT_600: FontWeight = FontWeight.W600
    public static let DISH_LG_INDEX: Int64 = 16
    public static let DISH_INDEX: Int64 = 4
    public static let ANGLE_IMAGE: Int64 = 180
    public static let LINEAR_GRADIENT_INDEX: Float64 = 0.16
    public static let OFFSET_ARRAY: Array<Int64> = [3, 10, 20, 30, 40, 50]
    public static let SELF_ADAPTING: String = "auto"
    public static let DEFAULT_ROUTE: String = "default"
    public static let GRAPHIC_GEOMETRY_ID: String = "picture"
    public static let GRAPHIC_IMAGE_ID: String = "image2"
    public static let PAGE_ROUTER_INDEX: String = "Index"
    public static let PAGE_ROUTER_FOOD_LIST: String = "FoodList"
    public static let PAGE_ROUTER_GRAPHIC_TEXT: String = "GraphicText"
    public static let PAGE_ROUTER_LIVING: String = "Living"
    public static let PAGE_ROUTER_SHOP_DISPLAY: String = "ShopDisplay"
    public static let ROUTE_DISH_DETAILS: String = "DishDetails"
    public static let DEFAULT_SPACE: Length = 12.vp
    public static let FIFTY_PERCENT: Length = 50.percent


    public static let TWENTY_FOUR_PERCENT: Length = 24.percent
    public static let FORTY_PERCENT: Length = 40.percent
    public static let THIRTY_THREE_PERCENT: Length = 33.33.percent
    public static let FIFTY_PERCENT_STRING: Length = 50.percent
    public static let FORTY_PERCENT_STRING: Length = 40.percent
    public static let THIRTY_SEVEN_PERCENT: Length = 37.5.percent
    public static let SIXTY_PERCENT: Length = 60.percent
    public static let SEVENTY_PERCENT: Length = 70.percent
    public static let NINETY_PERCENT: Length = 90.percent
    public static let EIGHTY_THREE_PERCENT: Length = 83.33.percent
    public static let LINEAR_GRADIENT_FIRST: Color = Color(0, 0, 0, alpha:0.0)
    public static let LINEAR_GRADIENT_SECOND: Color = Color(0, 0, 0, alpha:0.68)
    public static let CURRENCY_SYMBOL: String = "¥"
    public static let CURRENCY_UNIT: String = "/人"
    public static let TEXT_SWIPER_HEIGHT: Length = 480.vp
    public static let COLUMN_SPACE: Length = 16.vp
    public static let COLUMN_SPACE_LIVING: Length = 12.vp
    public static let COLUMN_SPACE_HOME: Length = 8.vp
    public static let FONT_FAMILY_BLACK: String = "HarmonyHeiTi"
    public static let ANIMATE_DURATION: Int64 = 500


    public static let ICON_IMAGE_POSITION: Int64 = 16
    public static let GRAPHIC_DESCRIPTIONS: String = "来自西伯利亚的海鸥\n每年冬天都会来到深圳湾公园\n-\n—封来自西伯利亚的蓝色情书公\n海鸥回来了，守约的是海鸥，失约的是人世海鸥不再眷恋大海，可以飞更远\n-\n📍：深圳湾公园D2出口\n📷:尼康Z6➕24-120mm\n🎨:Photoshop\n-\n-\n拍摄技巧：因为海鸥运动的非常快，建议优先使用快门优先模式，用快的快门速度可以清晰的拍到海鸥飞行时的姿态。\n海鸥需要抓拍需要开启高速连拍模式，要有一定的耐心~\n-\n拍摄时间：最好选择下午去"

}

public class NavPathStack {
    public func pushPath(info: NavPathInfo) {}
    public func pop(): Unit {}
}

public class NavPathInfo {
    public init(route: String, params: String, callback: Option<(PopInfo) -> Unit>) {}
}

public class PopInfo {}

public class NavDestination {
    public init(f: () -> ViewBase) {}
}

public enum NavigationMode {
    Stack
}

public class NavigationController {
    public func pushPath(name!: String) {}
    public func pop(): Unit {}
}