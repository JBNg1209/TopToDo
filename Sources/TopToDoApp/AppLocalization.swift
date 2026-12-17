import Foundation
import TopToDoCore

enum AppLanguage: String, CaseIterable, Identifiable {
    case english = "en"
    case simplifiedChinese = "zh-Hans"
    case traditionalChinese = "zh-Hant"

    var id: String {
        rawValue
    }

    var displayName: String {
        switch self {
        case .english:
            "English"
        case .simplifiedChinese:
            "简体中文"
        case .traditionalChinese:
            "繁體中文"
        }
    }
}

struct AppStrings {
    let language: AppLanguage

    /// Brand slogan — kept identical across all supported languages on purpose.
    var slogan: String {
        "LESS IS MORE"
    }

    var todayTag: String {
        switch language {
        case .english:
            "Today Top5"
        case .simplifiedChinese:
            "今日 Top5"
        case .traditionalChinese:
            "今日 Top5"
        }
    }

    var taskPoolTag: String {
        switch language {
        case .english:
            "Task Pool"
        case .simplifiedChinese:
            "任务池"
        case .traditionalChinese:
            "任務池"
        }
    }

    var searchTasksPlaceholder: String {
        switch language {
        case .english: "Search tasks"
        case .simplifiedChinese: "搜索任务"
        case .traditionalChinese: "搜尋任務"
        }
    }

    var clearSearchHelp: String {
        switch language {
        case .english: "Clear search"
        case .simplifiedChinese: "清除搜索"
        case .traditionalChinese: "清除搜尋"
        }
    }

    var noMatchingTasksTitle: String {
        switch language {
        case .english: "No matching tasks"
        case .simplifiedChinese: "没有匹配的任务"
        case .traditionalChinese: "沒有符合的任務"
        }
    }

    var noMatchingTasksDescription: String {
        switch language {
        case .english: "Try a different search"
        case .simplifiedChinese: "请尝试其他关键词"
        case .traditionalChinese: "請嘗試其他關鍵字"
        }
    }

    var languageLabel: String {
        switch language {
        case .english:
            "Language"
        case .simplifiedChinese:
            "语言"
        case .traditionalChinese:
            "語言"
        }
    }

    var fontSizeLabel: String {
        switch language {
        case .english:
            "Font Size"
        case .simplifiedChinese:
            "字体大小"
        case .traditionalChinese:
            "字體大小"
        }
    }

    var fontSizeSmall: String {
        switch language {
        case .english:
            "Small"
        case .simplifiedChinese:
            "小"
        case .traditionalChinese:
            "小"
        }
    }

    var fontSizeMedium: String {
        switch language {
        case .english:
            "Medium"
        case .simplifiedChinese:
            "中"
        case .traditionalChinese:
            "中"
        }
    }

    var fontSizeLarge: String {
        switch language {
        case .english:
            "Large"
        case .simplifiedChinese:
            "大"
        case .traditionalChinese:
            "大"
        }
    }

    var fontSizeExtraLarge: String {
        switch language {
        case .english:
            "Extra Large"
        case .simplifiedChinese:
            "特大"
        case .traditionalChinese:
            "特大"
        }
    }

    var okButton: String {
        switch language {
        case .english:
            "OK"
        case .simplifiedChinese:
            "好的"
        case .traditionalChinese:
            "好的"
        }
    }

    var todayLimitTitle: String {
        switch language {
        case .english:
            "Today is Full"
        case .simplifiedChinese:
            "今日已满"
        case .traditionalChinese:
            "今日已滿"
        }
    }

    var todayLimitMessage: String {
        switch language {
        case .english:
            "Complete or clear a task in Today Top5 to make room."
        case .simplifiedChinese:
            "请先完成或清空一个今日任务再继续。"
        case .traditionalChinese:
            "請先完成或清空一個今日任務再繼續。"
        }
    }

    var taskPoolLimitTitle: String {
        switch language {
        case .english:
            "Task Pool is Full"
        case .simplifiedChinese:
            "任务池已满"
        case .traditionalChinese:
            "任務池已滿"
        }
    }

    var taskPoolLimitMessage: String {
        switch language {
        case .english:
            "Remove a task from Task Pool to make room."
        case .simplifiedChinese:
            "请先从任务池删除一个任务再继续。"
        case .traditionalChinese:
            "請先從任務池刪除一個任務再繼續。"
        }
    }

    var emptyTitleAlertTitle: String {
        switch language {
        case .english:
            "Title Required"
        case .simplifiedChinese:
            "需要标题"
        case .traditionalChinese:
            "需要標題"
        }
    }

    var emptyTitleAlertMessage: String {
        switch language {
        case .english:
            "A task can't be saved without a title. Add some text, or use the trash button to remove it."
        case .simplifiedChinese:
            "任务不能保存为空标题。请添加文字，或用删除按钮移除。"
        case .traditionalChinese:
            "任務不能保存為空標題。請添加文字，或用刪除按鈕移除。"
        }
    }

    var newTodayTaskPlaceholder: String {
        switch language {
        case .english:
            "New today task"
        case .simplifiedChinese:
            "新增今日任务"
        case .traditionalChinese:
            "新增今日任務"
        }
    }

    var newTaskPoolTaskPlaceholder: String {
        switch language {
        case .english:
            "New task pool task"
        case .simplifiedChinese:
            "新增任务池任务"
        case .traditionalChinese:
            "新增任務池任務"
        }
    }

    var newButton: String {
        switch language {
        case .english:
            "New"
        case .simplifiedChinese:
            "新增"
        case .traditionalChinese:
            "新增"
        }
    }

    var noTodayTasksTitle: String {
        switch language {
        case .english:
            "No Today tasks"
        case .simplifiedChinese:
            "暂无今日任务"
        case .traditionalChinese:
            "暫無今日任務"
        }
    }

    var noTodayTasksDescription: String {
        switch language {
        case .english:
            "Create a today task above."
        case .simplifiedChinese:
            "在上方创建今日任务。"
        case .traditionalChinese:
            "在上方建立今日任務。"
        }
    }

    var noTaskPoolTasksTitle: String {
        switch language {
        case .english:
            "No Task Pool tasks"
        case .simplifiedChinese:
            "暂无任务池任务"
        case .traditionalChinese:
            "暫無任務池任務"
        }
    }

    var noTaskPoolTasksDescription: String {
        switch language {
        case .english:
            "Create a task pool task above."
        case .simplifiedChinese:
            "在上方创建任务池任务。"
        case .traditionalChinese:
            "在上方建立任務池任務。"
        }
    }

    var taskPlaceholder: String {
        switch language {
        case .english:
            "Task"
        case .simplifiedChinese:
            "任务"
        case .traditionalChinese:
            "任務"
        }
    }

    var markAsOpenHelp: String {
        switch language {
        case .english:
            "Mark as open"
        case .simplifiedChinese:
            "标记为未完成"
        case .traditionalChinese:
            "標記為未完成"
        }
    }

    var completeTaskHelp: String {
        switch language {
        case .english:
            "Complete task"
        case .simplifiedChinese:
            "完成任务"
        case .traditionalChinese:
            "完成任務"
        }
    }

    var deleteTaskHelp: String {
        switch language {
        case .english:
            "Delete task"
        case .simplifiedChinese:
            "删除任务"
        case .traditionalChinese:
            "刪除任務"
        }
    }

    var highlightTaskHelp: String {
        switch language {
        case .english:
            "Highlight task"
        case .simplifiedChinese:
            "高亮任务"
        case .traditionalChinese:
            "高亮任務"
        }
    }

    var removeHighlightHelp: String {
        switch language {
        case .english:
            "Remove highlight"
        case .simplifiedChinese:
            "取消高亮"
        case .traditionalChinese:
            "取消高亮"
        }
    }

    func highlightName(_ highlight: TodoHighlight) -> String {
        switch (language, highlight) {
        case (.english, .none): "No highlight"
        case (.english, .red): "Red"
        case (.english, .gray): "Gray"
        case (.english, .blue): "Blue"
        case (.simplifiedChinese, .none): "无高亮"
        case (.simplifiedChinese, .red): "红色"
        case (.simplifiedChinese, .gray): "灰色"
        case (.simplifiedChinese, .blue): "蓝色"
        case (.traditionalChinese, .none): "無高亮"
        case (.traditionalChinese, .red): "紅色"
        case (.traditionalChinese, .gray): "灰色"
        case (.traditionalChinese, .blue): "藍色"
        }
    }

    var pinTaskHelp: String {
        switch language {
        case .english:
            "Move task to top"
        case .simplifiedChinese:
            "置顶任务"
        case .traditionalChinese:
            "置頂任務"
        }
    }

    var moreActionsHelp: String {
        switch language {
        case .english:
            "More actions"
        case .simplifiedChinese:
            "更多操作"
        case .traditionalChinese:
            "更多操作"
        }
    }

    var moveUpAction: String {
        switch language {
        case .english:
            "Move Up"
        case .simplifiedChinese:
            "上移"
        case .traditionalChinese:
            "上移"
        }
    }

    var moveDownAction: String {
        switch language {
        case .english:
            "Move Down"
        case .simplifiedChinese:
            "下移"
        case .traditionalChinese:
            "下移"
        }
    }

    var setReminderAction: String {
        switch language {
        case .english:
            "Set Reminder..."
        case .simplifiedChinese:
            "设置提醒..."
        case .traditionalChinese:
            "設定提醒..."
        }
    }

    var clearReminderAction: String {
        switch language {
        case .english:
            "Clear Reminder"
        case .simplifiedChinese:
            "清除提醒"
        case .traditionalChinese:
            "清除提醒"
        }
    }

    var reminderSetHelp: String {
        switch language {
        case .english:
            "Reminder set"
        case .simplifiedChinese:
            "已设置提醒"
        case .traditionalChinese:
            "已設定提醒"
        }
    }

    var reminderEditorTitle: String {
        switch language {
        case .english:
            "Reminder"
        case .simplifiedChinese:
            "提醒"
        case .traditionalChinese:
            "提醒"
        }
    }

    var reminderDateLabel: String {
        switch language {
        case .english:
            "Date and Time"
        case .simplifiedChinese:
            "日期和时间"
        case .traditionalChinese:
            "日期和時間"
        }
    }

    var reminderYearLabel: String {
        switch language {
        case .english:
            "Year"
        case .simplifiedChinese:
            "年"
        case .traditionalChinese:
            "年"
        }
    }

    var reminderMonthLabel: String {
        switch language {
        case .english:
            "Month"
        case .simplifiedChinese:
            "月"
        case .traditionalChinese:
            "月"
        }
    }

    var reminderDayLabel: String {
        switch language {
        case .english:
            "Day"
        case .simplifiedChinese:
            "日"
        case .traditionalChinese:
            "日"
        }
    }

    var reminderHourLabel: String {
        switch language {
        case .english:
            "Hour"
        case .simplifiedChinese:
            "时"
        case .traditionalChinese:
            "時"
        }
    }

    var reminderMinuteLabel: String {
        switch language {
        case .english:
            "Minute"
        case .simplifiedChinese:
            "分"
        case .traditionalChinese:
            "分"
        }
    }

    var saveButton: String {
        switch language {
        case .english:
            "Save"
        case .simplifiedChinese:
            "保存"
        case .traditionalChinese:
            "保存"
        }
    }

    var cancelButton: String {
        switch language {
        case .english:
            "Cancel"
        case .simplifiedChinese:
            "取消"
        case .traditionalChinese:
            "取消"
        }
    }

    var reminderMustBeFutureMessage: String {
        switch language {
        case .english:
            "Choose a future date and time."
        case .simplifiedChinese:
            "请选择未来的日期和时间。"
        case .traditionalChinese:
            "請選擇未來的日期和時間。"
        }
    }

    var reminderAlertTitle: String {
        switch language {
        case .english:
            "Reminder"
        case .simplifiedChinese:
            "提醒"
        case .traditionalChinese:
            "提醒"
        }
    }

    func reminderAlertMessage(taskTitle: String) -> String {
        switch language {
        case .english:
            "It's time for \"\(taskTitle)\"."
        case .simplifiedChinese:
            "“\(taskTitle)” 到时间了。"
        case .traditionalChinese:
            "「\(taskTitle)」到時間了。"
        }
    }

    var moveToTaskPoolHelp: String {
        switch language {
        case .english:
            "Move to Task Pool"
        case .simplifiedChinese:
            "移至任务池"
        case .traditionalChinese:
            "移至任務池"
        }
    }

    var moveToTodayHelp: String {
        switch language {
        case .english:
            "Move to Today"
        case .simplifiedChinese:
            "移至今日"
        case .traditionalChinese:
            "移至今日"
        }
    }

    var todayFullForMoveHelp: String {
        switch language {
        case .english:
            "Today Top5 is full"
        case .simplifiedChinese:
            "今日任务（5个）已满"
        case .traditionalChinese:
            "今日任務（5個）已滿"
        }
    }

    var taskPoolFullHelp: String {
        switch language {
        case .english:
            "Task Pool (30 tasks) is full"
        case .simplifiedChinese:
            "任务池（30个）已满"
        case .traditionalChinese:
            "任務池（30個）已滿"
        }
    }

    func todaySummary(open: Int, completed: Int) -> String {
        switch language {
        case .english:
            "\(open) open, \(completed) completed today"
        case .simplifiedChinese:
            "\(open) 个未完成，\(completed) 个今日已完成"
        case .traditionalChinese:
            "\(open) 個未完成，\(completed) 個今日已完成"
        }
    }

    func taskPoolSummary(count: Int, limit: Int) -> String {
        switch language {
        case .english:
            "\(count)/\(limit) task pool tasks"
        case .simplifiedChinese:
            "\(count)/\(limit) 个任务池任务"
        case .traditionalChinese:
            "\(count)/\(limit) 個任務池任務"
        }
    }

    func todayTaskPlaceholder(index: Int) -> String {
        switch language {
        case .english:
            "Task \(index)"
        case .simplifiedChinese:
            "任务 \(index)"
        case .traditionalChinese:
            "任務 \(index)"
        }
    }
}

extension AppStrings {
    var clearDraft: String { noteText("Clear task draft", "清空新增任务", "清空新增任務") }
    var noteSpacing: String { noteText("Line Spacing", "行距", "行距") }
    var taskNote: String { noteText("Task Note", "备注", "備註") }
    var addNote: String { noteText("Add a note…", "添加备注…", "新增備註…") }
    var showNote: String { noteText("Show Task Note", "展开备注", "展開備註") }
    var hideNote: String { noteText("Hide Task Note", "收起备注", "收合備註") }
    var hasNote: String { noteText("Has Note", "已有备注", "已有備註") }
    var emptyNote: String { noteText("Empty Note", "无备注", "無備註") }
    var noteColor: String { noteText("Text Color", "文字颜色", "文字顏色") }
    var noteBold: String { noteText("Bold", "加粗", "粗體") }
    var noteItalic: String { noteText("Italic", "斜体", "斜體") }
    var noteStrikethrough: String { noteText("Strikethrough", "删除线", "刪除線") }

    func noteColorName(_ color: TodoNoteColor) -> String {
        switch color {
        case .standard: noteText("Default Color", "默认颜色", "預設顏色")
        case .red: highlightName(.red)
        case .blue: highlightName(.blue)
        case .gray: highlightName(.gray)
        }
    }

    private func noteText(_ english: String, _ simplified: String, _ traditional: String) -> String {
        switch language {
        case .english: english
        case .simplifiedChinese: simplified
        case .traditionalChinese: traditional
        }
    }
}
