package ohos_app_cangjie_entry.utils

internal import kit.UIKit.*
internal import ohos.component.*
internal import ohos.resource_manager.*
internal import ohos.state_manage.*
internal import ohos_app_cangjie_entry.constants.BreakpointConstants

public class BreakpointType<T> {
    public var sm: T
    public var md: T
    public var lg: T

    public init(sm: T, md: T, lg: T) {
        this.sm = sm
        this.md = md
        this.lg = lg
    }

    public func getValue(currentBreakpoint: String): T {
        if (currentBreakpoint == BreakpointConstants.BREAKPOINT_MD) {
            return this.md
        }
        if (currentBreakpoint == BreakpointConstants.BREAKPOINT_LG) {
            return this.lg
        } else {
            return this.sm
        }
    }
}
