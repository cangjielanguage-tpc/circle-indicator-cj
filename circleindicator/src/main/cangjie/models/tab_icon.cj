/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */
package circleindicator.models

public class  TabIcon {
    public var text: String = ""
    public var selectIcon: ?AppResource = Option<AppResource>.None
    public var normalIcon: ?AppResource = Option<AppResource>.None
    public init(text!: String, selectIcon!: AppResource, normalIcon!: AppResource) {
        this.text = text
        this.selectIcon = selectIcon
        this.normalIcon = normalIcon
    }
}