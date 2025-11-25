package ohos_app_cangjie_entry

internal import ohos.ability.Ability
internal import ohos.ability.LaunchParam
internal import ohos.ability.Want
internal import kit.UIKit.*
internal import ohos.base.BusinessException
internal import ohos.component.*
internal import ohos.hilog.*
internal import ohos.resource_manager.*
internal import ohos.state_manage.*
internal import ohos.window.WindowStage
import ohos.window.*
internal import ohos_app_cangjie_entry.constants.BreakpointConstants
import ohos.window.Window

public class EntryAbility <: Ability {
    private var windowObj: Option<Window> = None<Window>

    public override func onCreate(want: Want, launchParam: LaunchParam): Unit {
        Hilog.info(0x0000, "testTag", "Ability onCreate")
    }

    public override func onDestroy(): Unit {
        Hilog.info(0x0000, "testTag", "Ability onDestroy")
    }

    public func updateBreakpoint(windowWidth: Float64): Unit {
        let windowWidthVp = windowWidth
        let curBp: String
        if (windowWidthVp < 600.0) {
            curBp = BreakpointConstants.BREAKPOINT_SM
        } else if (windowWidthVp < 840.0) {
            curBp = BreakpointConstants.BREAKPOINT_MD
        } else {
            curBp = BreakpointConstants.BREAKPOINT_LG
        }
        AppStorage.setOrCreate("currentBreakpoint", curBp)
    }

    public override func onWindowStageCreate(windowStage: WindowStage): Unit {
        Hilog.info(0x0000, "testTag", "Ability onWindowStageCreate")

        let mainWindow: Window = windowStage.getMainWindow()
        this.windowObj = Some<Window>(mainWindow)
        this.updateBreakpoint(Float64(mainWindow.getWindowProperties().windowRect.width))
        mainWindow.on("windowSizeChange", WindowSizeChangeCallback(this))

        let contentResult = try {
            windowStage.loadContent("Index")
        } catch (err: BusinessException) {
            Hilog.error(0x0000, "testTag", "Failed to load the content. Cause: ${err.toString()}")
        }
        Hilog.info(0x0000, "testTag", "Succeeded in loading the content.")
        let windowClass = windowStage.getMainWindow()
        var avoidAreaType = AvoidAreaType.TYPE_NAVIGATION_INDICATOR
        var avoidArea = windowClass.getWindowAvoidArea(avoidAreaType)
        let bottomRectHeight = avoidArea.bottomRect.height
        AppStorage.setOrCreate<Float64>("bottomRectHeightPx", Float64(bottomRectHeight))
        avoidAreaType = AvoidAreaType.TYPE_CUTOUT
        avoidArea = windowClass.getWindowAvoidArea(avoidAreaType)
        let topRectHeight = avoidArea.topRect.height
        AppStorage.setOrCreate<Float64>("topRectHeightPx", Float64(topRectHeight))
    }

    public override func onWindowStageDestroy(): Unit {
        Hilog.info(0x0000, "testTag", "Ability onWindowStageDestroy")
    }

    public override func onForeground(): Unit {
        Hilog.info(0x0000, "testTag", "Ability onForeground")
    }

    public override func onBackground(): Unit {
        Hilog.info(0x0000, "testTag", "Ability onBackground")
    }
}

class WindowSizeChangeCallback <: Callback1Argument<UInt32> {
    public var ability: EntryAbility
    public init(ability: EntryAbility) {
        this.ability = ability
    }
    public open func invoke(windowSize: UInt32): Unit {
        this.ability.updateBreakpoint(Float64(windowSize))
    }
}
