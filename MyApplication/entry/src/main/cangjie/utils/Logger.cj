package ohos_app_cangjie_entry.utils

internal import kit.UIKit.*
internal import ohos.component.*
internal import ohos.hilog.*
internal import ohos.resource_manager.*
internal import ohos.state_manage.*

public class InternalLogger {
    private var domain: UInt32
    private var prefix: String
    private var format: String = "%{public}s, %{public}s"

    public init(prefix: String) {
        this.prefix = prefix
        this.domain = 0xFF00
    }

    public func debug(args: Array<String>) {
        Hilog.debug(this.domain, this.prefix, "${args[0]}, ${args[1]}")
    }

    public func info(args: Array<String>) {
        Hilog.info(this.domain, this.prefix, "${args[0]}, ${args[1]}")
    }

    public func warn(args: Array<String>) {
        Hilog.warn(this.domain, this.prefix, "${args[0]}, ${args[1]}")
    }

    public func error(args: Array<String>) {
        Hilog.error(this.domain, this.prefix, "${args[0]}, ${args[1]}")
    }
}

public let Logger = InternalLogger("MultiConvenientLife")
