package ohos_app_cangjie_entry.viewmodel

internal import kit.UIKit.*
internal import ohos.component.*
internal import ohos.resource_manager.*
import ohos.state_macro_manage.r
internal import ohos.state_manage.*
internal import ohos_app_cangjie_entry.constants.ShopDisplayConstants
internal import std.collection.ArrayList

public class ShopInformation {
    private var shopName: String = ShopDisplayConstants.SHOP_NAME
    private var shopRating: Float64 = ShopDisplayConstants.SHOP_RATING
    private var shopProfile: String = ShopDisplayConstants.SHOP_PROFILE
    private var shopRanking: String = ShopDisplayConstants.SHOP_RANKING
    private var shopAnnouncements: String = ShopDisplayConstants.SHOP_ANNOUNCEMENTS
    private var shopTags: Array<String> = ShopDisplayConstants.SHOP_TAGS
    private var shopImages: AppResource = @r(app.media.shopPicture)

    public func getShopName(): String {
        return this.shopName
    }

    public func getShopRating(): Float64 {
        return this.shopRating
    }

    public func getShopProfile(): String {
        return this.shopProfile
    }

    public func getShopRanking(): String {
        return this.shopRanking
    }

    public func getShopAnnouncements(): String {
        return this.shopAnnouncements
    }

    public func getShopTags(): Array<String> {
        return this.shopTags
    }

    public func getShopImages(): AppResource {
        return this.shopImages
    }
}

public class ShopMenuData {
    private var menuList: ArrayList<ShopMenuItem> = ArrayList()

    public init() {
        for (index in 0..ShopDisplayConstants.DISH_NAME_LIST.size) {
            this.menuList.add(ShopMenuItem(ShopDisplayConstants.DISH_NAME_LIST[index],
                ShopDisplayConstants.DISH_TAG_LIST[index],
                ShopDisplayConstants.DISH_PROFILE_LIST[index], ShopDisplayConstants.DISH_PRICE_LIST[index],
                ShopDisplayConstants.DISH_ORIGINAL_PRICE_LIST[index], ShopDisplayConstants.DISH_ADD_OR_CHOICE[index],
                ShopDisplayConstants.DISH_IMAGE_LIST[index]))
        }
    }

    public func getMenuList(): ArrayList<ShopMenuItem> {
        return this.menuList
    }
}

public class ShopMenuItem {
    private var dishName: String
    private var dishTag: String
    private var dishProfile: String
    private var dishPrice: String
    private var dishOriginalPrice: String
    private var dishAddOrChoice: Int64
    private var dishImage: AppResource

    public init(dishName: String, dishTag: String, dishProfile: String, dishPrice: String, dishOriginalPrice: String,
                dishAddOrChoice: Int64, dishImage: AppResource) {
        this.dishName = dishName
        this.dishTag = dishTag
        this.dishProfile = dishProfile
        this.dishPrice = dishPrice
        this.dishOriginalPrice = dishOriginalPrice
        this.dishAddOrChoice = dishAddOrChoice
        this.dishImage = dishImage
    }

    public func getDishName(): String {
        return this.dishName
    }

    public func getDishTag(): String {
        return this.dishTag
    }

    public func getDishProfile(): String {
        return this.dishProfile
    }

    public func getDishPrice(): String {
        return this.dishPrice
    }

    public func getDishOriginalPrice(): String {
        return this.dishOriginalPrice
    }

    public func getDishAddOrChoice(): Int64 {
        return this.dishAddOrChoice
    }

    public func getDishImage(): AppResource {
        return this.dishImage
    }
}
