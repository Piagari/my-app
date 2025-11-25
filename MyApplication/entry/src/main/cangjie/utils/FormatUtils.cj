package ohos_app_cangjie_entry.utils

public func formatRating(rating: Float64): String {
    let ratingInt: Int64 = Int64(rating * 100.0)
    let integerPart: Int64 = ratingInt / 100
    let decimalPart: Int64 = ratingInt % 100
    return "${integerPart}.${if (decimalPart < 10) { "0" } else { "" }}${decimalPart}"
}

