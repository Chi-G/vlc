/*****************************************************************************
 * Copyright (C) 2026 VLC authors and VideoLAN
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * ( at your option ) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, write to the Free Software
 * Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston MA 02110-1301, USA.
 *****************************************************************************/
import QtQuick
import QtQuick.Controls

import VLC.Style
import VLC.Widgets as Widgets

Popup {
    id: root

    property var model: null

    width: 280
    height: contentColumn.height + padding * 2
    padding: VLCStyle.margin_normal

    background: Rectangle {
        color: VLCStyle.colors.bg
        border.color: VLCStyle.colors.border
        border.width: 1
        radius: VLCStyle.margin_small
    }

    Column {
        id: contentColumn
        width: parent.width - root.padding * 2
        spacing: VLCStyle.margin_small

        Label {
            text: qsTr("Filter Search Results")
            font.pixelSize: VLCStyle.fontSize_normal
            font.bold: true
            color: VLCStyle.colors.text
        }

        Item { width: 1; height: VLCStyle.margin_xsmall }

        Label {
            text: qsTr("Media Type")
            font.pixelSize: VLCStyle.fontSize_small
            color: VLCStyle.colors.textSecondary
        }

        Row {
            spacing: VLCStyle.margin_xsmall
            width: parent.width

            Button {
                text: qsTr("All")
                highlighted: root.model && root.model.typeFilter === 0
                onClicked: if (root.model) root.model.typeFilter = 0
            }
            Button {
                text: qsTr("Video")
                highlighted: root.model && root.model.typeFilter === 1
                onClicked: if (root.model) root.model.typeFilter = 1
            }
            Button {
                text: qsTr("Audio")
                highlighted: root.model && root.model.typeFilter === 2
                onClicked: if (root.model) root.model.typeFilter = 2
            }
        }

        Item { width: 1; height: VLCStyle.margin_xsmall }

        Label {
            text: qsTr("File Size (MB)")
            font.pixelSize: VLCStyle.fontSize_small
            color: VLCStyle.colors.textSecondary
        }

        Row {
            spacing: VLCStyle.margin_small
            width: parent.width

            TextField {
                id: minSizeInput
                width: (parent.width - VLCStyle.margin_small) / 2
                placeholderText: qsTr("Min MB")
                inputMethodHints: Qt.ImhDigitsOnly
                text: root.model && root.model.sizeFilterMin > 0 ? (root.model.sizeFilterMin / (1024 * 1024)).toString() : ""
                onEditingFinished: {
                    if (root.model) {
                        let mb = parseFloat(text) || 0
                        root.model.sizeFilterMin = Math.floor(mb * 1024 * 1024)
                    }
                }
            }

            TextField {
                id: maxSizeInput
                width: (parent.width - VLCStyle.margin_small) / 2
                placeholderText: qsTr("Max MB")
                inputMethodHints: Qt.ImhDigitsOnly
                text: root.model && root.model.sizeFilterMax > 0 ? (root.model.sizeFilterMax / (1024 * 1024)).toString() : ""
                onEditingFinished: {
                    if (root.model) {
                        let mb = parseFloat(text) || 0
                        root.model.sizeFilterMax = Math.floor(mb * 1024 * 1024)
                    }
                }
            }
        }

        Item { width: 1; height: VLCStyle.margin_small }

        Row {
            spacing: VLCStyle.margin_small
            anchors.right: parent.right

            Button {
                text: qsTr("Reset Filters")
                onClicked: {
                    if (root.model) {
                        root.model.typeFilter = 0
                        root.model.sizeFilterMin = 0
                        root.model.sizeFilterMax = 0
                        root.model.dateFilterStart = 0
                        root.model.dateFilterEnd = 0
                    }
                    minSizeInput.text = ""
                    maxSizeInput.text = ""
                }
            }

            Button {
                text: qsTr("Close")
                onClicked: root.close()
            }
        }
    }
}
