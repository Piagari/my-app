package ohos_app_cangjie_entry.viewmodel

internal import kit.UIKit.*
internal import ohos.component.*
internal import ohos.resource_manager.*
internal import ohos.state_manage.*
internal import ohos_app_cangjie_entry.constants.FoodListConstants
internal import std.collection.ArrayList
import ohos.state_macro_manage.r

public class FoodDataList {
    private var foodDataNumber: Int64 = 16
    private var foodDataList: ArrayList<FoodData> = ArrayList()

    public init() {
        for (index in 0..foodDataNumber:1) {
            let i: Int64 = index % 5
            foodDataList.add(FoodData(
                FoodListConstants.FOOD_ITEM_IMAGE[i],
                FoodListConstants.FOOD_ITEM_NAME[i],
                FoodListConstants.FOOD_ITEM_RESERVATION[i],
                FoodListConstants.FOOD_ITEM_RATING[i],
                Float64(FoodListConstants.FOOD_ITEM_PRICE_PERSON[i]),
                FoodListConstants.FOOD_ITEM_LOCATION_LABEL[i],
                FoodListConstants.FOOD_ITEM_DISTANCE[i],
                FoodListConstants.FOOD_ITEM_RAKING[i],
                Float64(FoodListConstants.FOOD_ITEM_PRICE[i]),
                Float64(FoodListConstants.FOOD_ITEM_ORIGINAL_PRICE[i]),
                FoodListConstants.FOOD_ITEM_RECOMMENDED[i]
            ))
        }
    }

    public func getFoodDataList(): Array<FoodData> {
        return Array<FoodData>(foodDataList.size, { i => 
            match (foodDataList.get(i)) {
                case Some(value) => value
                case None => FoodData(@r(app.media.ShopGoods1), "", false, 0.0, 0.0, "", "", [], 0.0, 0.0, "")
            }
        })
    }
}

public class FoodData {
    private var image: AppResource
    private var name: String
    private var reservation: Bool
    private var rating: Float64
    private var price_per_person: Float64
    private var location: String
    private var distance: String
    private var rankings: Array<String>
    private var price: Float64
    private var original_price: Float64
    private var recommended: String

    public init(image: AppResource, name: String, reservation: Bool, rating: Float64, price_per_person: Float64, location: String,
               distance: String, rankings: Array<String>, price: Float64, original_price: Float64, recommended: String) {
        this.image = image
        this.name = name
        this.reservation = reservation
        this.rating = rating
        this.price_per_person = price_per_person
        this.location = location
        this.distance = distance
        this.rankings = rankings
        this.price = price
        this.original_price = original_price
        this.recommended = recommended
    }

    public func getImage(): AppResource {
        return image
    }

    public func getName(): String {
        return name
    }

    public func getReservation(): Bool {
        return reservation
    }

    public func getRating(): Float64 {
        return rating
    }

    public func getPricePerPerson(): Float64 {
        return price_per_person
    }

    public func getLocation(): String {
        return location
    }

    public func getDistance(): String {
        return distance
    }

    public func getRankings(): Array<String> {
        return rankings
    }

    public func getPrice(): Float64 {
        return price
    }

    public func getOriginalPrice(): Float64 {
        return original_price
    }

    public func getRecommended(): String {
        return recommended
    }
}
