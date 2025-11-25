package ohos_app_cangjie_entry.view

internal import std.collection.HashMap
internal import std.math.*
internal import kit.UIKit.*
internal import ohos.base.Color
internal import ohos.component.*
internal import ohos.resource_manager.*
import ohos.state_macro_manage.Component
import ohos.state_macro_manage.State
import ohos.state_macro_manage.r
internal import ohos.state_manage.*
internal import ohos_app_cangjie_entry.constants.CommonConstants

@Component
class TakeOutDetails {

    @State var ifPictureExpansion: Bool = false
    @State var imageRatio: Float64 = 0.0
    @State var imageWidth: Float64 = 0.0
    @State var speed: Float64 = 0.0
    @State var rotateAngle: Float64 = 0.0
    @State var imageHeightExtension: Float64 = 0.0
    @State var imageHeightFold: Float64 = 0.0
    @State var imageHeight: Float64 = 0.0
    let scroller: Scroller = Scroller()

    func resizeImage() {
        this.imageHeightExtension = this.imageWidth * this.imageRatio
        this.imageHeightFold = min(380.0, this.imageHeightExtension)
        if (this.ifPictureExpansion) {
            this.imageHeight = this.imageHeightExtension
        } else {
            this.imageHeight = this.imageHeightFold
        }
    }

    func build() {
        NavDestination {
            Stack {
                Scroll(scroller) {
                    Column {
                        Image(@r(app.media.merchandiseMap))
                            .width(CommonConstants.FULL_PERCENT)
                            .height(imageHeight)
                            .objectFit(ImageFit.Cover)
                            .onComplete { msg: CJImageComplete =>
                                imageRatio = msg.height / msg.width
                            }
                            .onAreaChange { oldArea: Area, newArea: Area =>
                                imageWidth = Float64(newArea.width)
                                if (ifPictureExpansion == false) {
                                    imageHeight = imageHeightFold
                                } else {
                                    imageHeight = imageHeightExtension
                                }
                            }
                        Column {
                            Text("this.ratio" + imageRatio.toString())
                            Text("this.imageWidth" + imageWidth.toString())
                            Text("this.imageHeightFold" + imageHeightFold.toString())
                            Text("this.imageHeightExtension" + imageHeightExtension.toString())
                            Text("this.ifPictureExpansion" + ifPictureExpansion.toString())
                        }
                        .height(@r(app.float.details_height))
                        .width(CommonConstants.FULL_PERCENT)
                        .backgroundColor(Color.GRAY)
                    }
                }
                .onScrollFrameBegin { offset: Float64, state: ScrollState =>
                    if (!ifPictureExpansion && offset < 0.0) {
                        imageHeight = imageHeightExtension
                        ifPictureExpansion = true
                        0.0
                    } else if (ifPictureExpansion && offset > 0.0) {
                        imageHeight = imageHeightFold
                        ifPictureExpansion = false
                        0.0
                    } else {
                        offset
                    }
                }

                Image(@r(app.media.icon_back))
                    .width(@r(app.float.common_image))
                    .aspectRatio(1)
                Row {
                    Column {
                        Text(@r(app.string.detail_text))
                        Text(@r(app.string.delivery_fee))
                    }
                    Blank()
                    Text(@r(app.string.send_from))
                }
                .width(CommonConstants.NINETY_PERCENT)
                .height(@r(app.float.send_height))
                .backgroundColor(@r(app.color.send_background))
                .borderRadius(@r(app.float.send_radius))
            }
            .width(CommonConstants.FULL_PERCENT)
            .height(CommonConstants.FULL_PERCENT)
        }
    }

}
