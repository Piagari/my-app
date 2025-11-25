package ohos_app_cangjie_entry.view

internal import kit.UIKit.*
internal import ohos.component.*
internal import ohos.resource_manager.*
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.Consume
import ohos.state_macro_manage.Prop
import ohos.state_macro_manage.r
internal import ohos.state_manage.*
internal import ohos_app_cangjie_entry.constants.CommonConstants
internal import ohos_app_cangjie_entry.viewmodel.FoodData

extend ViewBase {
    public func orangeText(): ViewBase {
        this
            .backgroundColor(getResourceColor(@r(app.color.orange_background)))
            .padding(getResourceLength(@r(app.float.orange_padding)))
            .borderRadius(getResourceLength(@r(app.float.orange_border)))
    }
}

@Component
public class FoodItem {

    @Consume["ifShowSides"] var ifShowSides: Bool
    @Prop var foodData: FoodData
    @Prop var chooseIndex: Int64
    var listIndex: Int64 = 0

    func build() {
        Row {
            Image(this.foodData.getImage())
                .width(getResourceLength(@r(app.float.food_data_image)))
                .aspectRatio(1)
            Column {
                Row {
                    Text(this.foodData.getName())
                        .fontWeight(CommonConstants.FONT_WEIGHT_700)
                        .fontSize(getResourceLength(@r(app.float.food_data_font)))
                    Blank()
                    Text(@r(app.string.booked_text))
                        .fontWeight(CommonConstants.FONT_WEIGHT_400)
                        .fontColor(getResourceColor(@r(app.color.currency_symbol)))
                        .fontSize(getResourceLength(@r(app.float.filtering_font)))
                        .orangeText()
                        .visibility(if (this.foodData.getReservation()) {
                            Visibility.Visible
                        } else {
                            Visibility.None
                        })
                        .margin(right: getResourceLength(@r(app.float.filtering_margin_right)))
                    Text(@r(app.string.takeaway_text))
                        .fontWeight(CommonConstants.FONT_WEIGHT_400)
                        .fontColor(getResourceColor(@r(app.color.currency_symbol)))
                        .fontSize(getResourceLength(@r(app.float.filtering_font)))
                        .orangeText()
                }
                .width(CommonConstants.FULL_PERCENT)
                .margin(bottom: getResourceLength(@r(app.float.food_data_bottom)))

                Row {
                    Rating(rating: this.foodData.getRating(), indicator: true)
                        .height(getResourceLength(@r(app.float.rating_height)))
                        .margin(right: getResourceLength(@r(app.float.rating_margin_right)))
                    Text(this.foodData.getRating().toString())  // TODO: toFixed(1)
                        .fontWeight(CommonConstants.FONT_WEIGHT_700)
                        .fontColor(getResourceColor(@r(app.color.currency_symbol)))
                        .fontSize(getResourceLength(@r(app.float.reviews_font)))
                        .margin(right: getResourceLength(@r(app.float.filtering_margin_right)))
                    Text(CommonConstants.CURRENCY_SYMBOL + this.foodData.getPricePerPerson().toString() + CommonConstants.CURRENCY_UNIT)
                        .fontWeight(CommonConstants.FONT_WEIGHT_400)
                        .fontSize(getResourceLength(@r(app.float.delivery_font)))
                        .textAlign(TextAlign.Center)
                }
                .alignItems(VerticalAlign.Center)
                .width(CommonConstants.FULL_PERCENT)
                .margin(bottom: getResourceLength(@r(app.float.food_margin_bottom)))

                Row {
                    Text(this.foodData.getLocation())
                        .fontWeight(CommonConstants.FONT_WEIGHT_500)
                        .fontColor(getResourceColor(@r(app.color.sixty_black)))
                        .fontSize(getResourceLength(@r(app.float.delivery_font)))
                    Blank()
                    Text(this.foodData.getDistance())
                        .fontWeight(CommonConstants.FONT_WEIGHT_500)
                        .fontSize(getResourceLength(@r(app.float.delivery_font)))
                }
                .width(CommonConstants.FULL_PERCENT)
                .margin(bottom: getResourceLength(@r(app.float.text_margin_bottom)))

                Row {
                    ForEach(this.foodData.getRankings(), { item: String, _: Int64 =>
                        Text(item)
                            .fontWeight(CommonConstants.FONT_WEIGHT_400)
                            .fontColor(getResourceColor(@r(app.color.filtering_font)))
                            .fontSize(getResourceLength(@r(app.float.filtering_font)))
                            .orangeText()
                            .margin(right: getResourceLength(@r(app.float.filtering_margin_right)))
                    })
                }
                .width(CommonConstants.FULL_PERCENT)
                .margin(bottom: getResourceLength(@r(app.float.text_margin_bottom)))

                Row {
                    Text(@r(app.string.preference_flag))
                        .fontWeight(CommonConstants.FONT_WEIGHT_400)
                        .fontColor(getResourceColor(@r(app.color.filtering_font)))
                        .fontSize(getResourceLength(@r(app.float.filtering_font)))
                        .orangeText()
                        .margin(right: getResourceLength(@r(app.float.flag_margin_right)))
                    Text(CommonConstants.CURRENCY_SYMBOL + this.foodData.getPrice().toString())
                        .fontWeight(CommonConstants.FONT_WEIGHT_500)
                        .fontColor(getResourceColor(@r(app.color.filtering_font)))
                        .fontSize(getResourceLength(@r(app.float.delivery_font)))
                        .margin(right: getResourceLength(@r(app.float.symbol_margin_right)))
                    Text(CommonConstants.CURRENCY_SYMBOL + " " + this.foodData.getOriginalPrice().toString())
                        .fontWeight(CommonConstants.FONT_WEIGHT_400)
                        .fontColor(getResourceColor(@r(app.color.forty_black)))
                        .fontSize(getResourceLength(@r(app.float.filtering_font)))
                        .decoration(decorationType: TextDecorationType.LineThrough,
                                    color: @r(app.color.forty_black))
                    Text(this.foodData.getRecommended())
                        .fontWeight(CommonConstants.FONT_WEIGHT_500)
                        .fontSize(getResourceLength(@r(app.float.filtering_font)))
                        .layoutWeight(1)
                        .maxLines(1)
                        .textOverflow(TextOverflow.Ellipsis)
                }
                .width(CommonConstants.FULL_PERCENT)
            }
            .padding(left: getResourceLength(@r(app.float.twelves_padding)))
            .layoutWeight(1)
        }
        .alignItems(VerticalAlign.Top)
        .width(CommonConstants.FULL_PERCENT)
        .padding(getResourceLength(@r(app.float.twelves_padding)))
        .borderRadius(getResourceLength(@r(app.float.dish_border)))
        .backgroundColor(if (this.listIndex == this.chooseIndex && this.ifShowSides)
            {@r(app.color.food_background)} else {@r(app.color.three_black)})
    }

}
