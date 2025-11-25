package ohos_app_cangjie_entry.viewmodel

internal import kit.UIKit.*
internal import ohos.component.*
internal import ohos.resource_manager.*
internal import ohos.state_manage.*
internal import ohos_app_cangjie_entry.constants.DishDetailConstants
internal import std.collection.ArrayList
import ohos.state_macro_manage.r

public class DishDetailList {
    private var dishDetailList: ArrayList<DishDetail> = ArrayList()

    public init() {
        for (index in 0..DishDetailConstants.DISH_DETAILS_COLUMN.size) {
            this.dishDetailList.add(
                DishDetail(DishDetailConstants.DISH_DETAILS_COLUMN[index],
                           DishDetailConstants.DISH_DETAILS_COLUMN_VALUE[index]))
        }
    }

    public func getDishDetailList(): Array<DishDetail> {
        return Array<DishDetail>(dishDetailList.size, { i => 
            match (dishDetailList.get(i)) {
                case Some(value) => value
                case None => DishDetail("", "")
            }
        })
    }
}

public class DishDetail {
    private var key: String
    private var value: String

    public init(key: String, value: String) {
        this.key = key
        this.value = value
    }

    public func getKey(): String {
        return this.key
    }

    public func getValue(): String {
        return this.value
    }
}

public class RecommendedCombinationList {
    private var recommendedCombinationList: ArrayList<RecommendedCombination> = ArrayList()

    public init() {
        for (combinationIndex in 0..DishDetailConstants.RECOMMENDED_PAIRING_COMBINATION_PRICE.size) {
            var tmpRecommendedDishes: ArrayList<RecommendedDishes> = ArrayList()
            for (index in 0..DishDetailConstants.RECOMMENDED_PAIRING_NAME[combinationIndex].size) {
                tmpRecommendedDishes.add(RecommendedDishes(
                    DishDetailConstants.RECOMMENDED_PAIRING_IMAGE[combinationIndex][index],
                    DishDetailConstants.RECOMMENDED_PAIRING_NAME[combinationIndex][index],
                    DishDetailConstants.RECOMMENDED_PAIRING_PRICE[combinationIndex][index]
                ))
            }
            this.recommendedCombinationList.add(RecommendedCombination(
                tmpRecommendedDishes,
                DishDetailConstants.RECOMMENDED_PAIRING_COMBINATION_PRICE[combinationIndex],
                DishDetailConstants.RECOMMENDED_PAIRING_COMBINATION_ORIGINAL_PRICE[combinationIndex]
            ))
        }
    }

    public func getRecommendedCombinationList(): Array<RecommendedCombination> {
        return Array<RecommendedCombination>(this.recommendedCombinationList.size, { i => 
            match (this.recommendedCombinationList.get(i)) {
                case Some(value) => value
                case None => RecommendedCombination(ArrayList<RecommendedDishes>(), 0.0, 0.0)
            }
        })
    }
}

public class RecommendedCombination {
    private var recommendedDishes: ArrayList<RecommendedDishes>
    private var price: Float64
    private var originalPrice: Float64

    public init(recommendedDishes: ArrayList<RecommendedDishes>, price: Float64, originalPrice: Float64) {
        this.recommendedDishes = recommendedDishes
        this.price = price
        this.originalPrice = originalPrice
    }

    public func getRecommendedDishes(): Array<RecommendedDishes> {
        return Array<RecommendedDishes>(this.recommendedDishes.size, { i => 
            match (this.recommendedDishes.get(i)) {
                case Some(value) => value
                case None => RecommendedDishes(@r(app.media.recommended1), "", 0.0)
            }
        })
    }

    public func getPrice(): Float64 {
        return this.price
    }

    public func getOriginalPrice(): Float64 {
        return this.originalPrice
    }
}

public class RecommendedDishes {
    private var image: AppResource
    private var name: String
    private var price: Float64

    public init(image: AppResource, name: String, price: Float64) {
        this.image = image
        this.name = name
        this.price = price
    }

    public func getImage(): AppResource {
        return this.image
    }

    public func getName(): String {
        return this.name
    }

    public func getPrice(): Float64 {
        return this.price
    }
}
public class CommentsDataList {
    private var commentsDataList: ArrayList<CommentsData> = ArrayList()
    private var commentsDataNumber: Int64 = 16

    public init() {
        for (index in 0..commentsDataNumber:1) {
            let i: Int64 = index % 4
            commentsDataList.add(CommentsData(
                DishDetailConstants.COMMENT_AVATAR_IMAGE[i],
                DishDetailConstants.COMMENT_NAME_LIST[i],
                DishDetailConstants.COMMENT_VALUE_LIST[i],
                DishDetailConstants.COMMENT_DATE_LIST[i]
            ))
        }
    }

    public func getCommentsDataList(): Array<CommentsData> {
        return Array<CommentsData>(commentsDataList.size, { i => 
            match (commentsDataList.get(i)) {
                case Some(value) => value
                case None => CommentsData(@r(app.media.commentAvatar1), "", "", "")
            }
        })
    }
}

public class CommentsData {
    private var avatar: AppResource
    private var name: String
    private var value: String
    private var date: String

    public init(avatar: AppResource, name: String, value: String, date: String) {
        this.avatar = avatar
        this.name = name
        this.value = value
        this.date = date
    }

    public func getAvatar(): AppResource {
        return avatar
    }

    public func getName(): String {
        return name
    }

    public func getValue(): String {
        return value
    }

    public func getDate(): String {
        return date
    }
}
