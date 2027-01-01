import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.kcmutils as KCM

KCM.SimpleKCM {
    id: page

    property alias cfg_maxTabs: maxTabsBox.value
    property alias cfg_storedTabs: storedTabsBox.value
    property alias cfg_saveInterval: saveIntervalBox.value
    property alias cfg_writeHistory: writeHistoryBox.checked
    property string cfg_historyDateFormat
    property alias cfg_browsers: browsersField.text
    property alias cfg_boldPanelText: boldBox.checked

    Kirigami.FormLayout {
        RowLayout {
            Kirigami.FormData.label: "Options:"
            spacing: Kirigami.Units.largeSpacing

            QQC2.CheckBox {
                id: boldBox
                text: "Show time in bold"
            }
            QQC2.CheckBox {
                id: writeHistoryBox
                text: "Write daily history files"
            }
        }

        QQC2.ComboBox {
            id: formatBox
            Kirigami.FormData.label: "History file name:"
            enabled: writeHistoryBox.checked
            textRole: "text"
            valueRole: "value"
            model: [
                { text: "YYYY-MM-DD.json", value: "yyyy-MM-dd" },
                { text: "MM-DD-YYYY.json", value: "MM-dd-yyyy" },
                { text: "DD-MM-YYYY.json", value: "dd-MM-yyyy" }
            ]
            Component.onCompleted: currentIndex = Math.max(0, indexOfValue(page.cfg_historyDateFormat))
            onActivated: page.cfg_historyDateFormat = formatBox.currentValue
        }

        QQC2.Label {
            Layout.fillWidth: true
            wrapMode: Text.Wrap
            opacity: 0.6
            text: "Saved in ~/.local/share/screentime/history and never deleted automatically. Includes page titles from private windows."
        }

        Item { Kirigami.FormData.isSection: true }

        QQC2.SpinBox {
            id: maxTabsBox
            Kirigami.FormData.label: "Pages shown per browser:"
            from: 1
            to: 100
        }

        QQC2.SpinBox {
            id: storedTabsBox
            Kirigami.FormData.label: "Pages saved per browser:"
            from: 20
            to: 200
        }

        RowLayout {
            Kirigami.FormData.label: "Save every:"
            QQC2.SpinBox {
                id: saveIntervalBox
                from: 5
                to: 600
            }
            QQC2.Label { text: "seconds" }
        }

        Item { Kirigami.FormData.isSection: true }

        QQC2.TextField {
            id: browsersField
            Kirigami.FormData.label: "Browsers:"
            Layout.fillWidth: true
        }

        QQC2.Label {
            Layout.fillWidth: true
            wrapMode: Text.Wrap
            opacity: 0.6
            text: "Comma-separated. Matching apps get a per-page breakdown."
        }
    }
}
