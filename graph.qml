import QtQuick 2.12
import QtQuick.Controls 2.12
import QtQuick.Window 2.12

Window {
    id: root
    visible: true
    width: 1350//900
    height: 600//500
    title: "Data Charts"

    property var modelData: []
    property var lineData: []

    Rectangle {
        anchors.fill: parent
        color: "#2b2b2b"

        Column {
            anchors.fill: parent
            spacing: 20
            padding: 20

            Text {
                text: "Data Charts from Python"
                font.pixelSize: 24
                font.bold: true
                color: "white"
                anchors.horizontalCenter: parent.horizontalCenter
            }

            Row {
                spacing: 70
                anchors.horizontalCenter: parent.horizontalCenter

                // Bar Chart
                Column {
                    spacing: 20

                    Text {
                        text: "Bar Chart"
                        font.pixelSize: 18
                        color: "#4CAF50"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Item {
                        width: 600
                        height: 400

                        Row {
                            spacing: 30
                            anchors.bottom: parent.bottom
                            anchors.bottomMargin: 30
                            anchors.horizontalCenter: parent.horizontalCenter
                            
                            Repeater {
                                model: root.modelData

                                Item {
                                    width: 70
                                    height: 250

                                    Rectangle {
                                        width: 50
                                        height: root.modelData[index].value * 2.5  // Scale percentage (0-100) to fit
                                        color: "#4CAF50"
                                        radius: 4
                                        anchors.bottom: parent.bottom
                                        anchors.bottomMargin: 20
                                    }

                                    Text {
                                        text: root.modelData[index].label
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        anchors.bottom: parent.bottom
                                        color: "white"
                                        font.pixelSize: 12
                                    }

                                    Text {
                                        text: root.modelData[index].value + "%"
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        anchors.bottom: parent.bottom
                                        color: "white"
                                        font.pixelSize: 12
                                        anchors.bottomMargin: root.modelData[index].value * 2.5 + 25
                                    }
                                }
                            }
                        }
                    }
                }

                // Line Chart
                Column {
                    spacing: 5

                    Text {
                        text: "Line Chart"
                        font.pixelSize: 18
                        color: "#2196F3"
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Item {
                        width: 600
                        height: 400

                        Canvas {
                            id: lineCanvas
                            anchors.fill: parent
                            anchors.margins: 5

                            onPaint: {
                                var ctx = getContext("2d");
                                ctx.clearRect(0, 0, width, height);

                                if (root.lineData.length === 0) return;

                                // Configure line style
                                ctx.strokeStyle = "#2196F3";
                                ctx.lineWidth = 3;
                                ctx.lineCap = "round";
                                ctx.lineJoin = "round";

                                // Calculate positions
                                var spacing = width / (root.lineData.length - 0.7);
                                var maxValue = 100;

                                // Draw the line
                                ctx.beginPath();
                                for (var i = 0; i < root.lineData.length; i++) {
                                    var x = i * spacing;
                                    var y = height - 30 - (root.lineData[i].value / maxValue * (height - 50));

                                    if (i === 0) {
                                        ctx.moveTo(x, y);
                                    } else {
                                        ctx.lineTo(x, y);
                                    }
                                }
                                ctx.stroke();

                                // Draw points
                                ctx.fillStyle = "#2196F3";
                                for (var j = 0; j < root.lineData.length; j++) {
                                    var px = j * spacing;
                                    var py = height - 30 - (root.lineData[j].value / maxValue * (height - 50));

                                    ctx.beginPath();
                                    ctx.arc(px, py, 5, 0, 2 * Math.PI);
                                    ctx.fill();
                                }
                            }

                            Connections {
                                target: root
                                function onLineDataChanged() {
                                    lineCanvas.requestPaint();
                                }
                            }
                        }

                        // X-axis labels
                        Row {
                            spacing: (parent.width - 40) / (root.lineData.length - 1) - 70
                            anchors.bottom: parent.bottom
                            anchors.left: parent.left
                            anchors.leftMargin: 5

                            Repeater {
                                model: root.lineData

                                Item {
                                    width: 60
                                    height: 20

                                    Text {
                                        text: root.lineData[index].label
                                        color: "white"
                                        font.pixelSize: 12
                                        width: 60
                                    }
                                    Text {
                                        text: root.modelData[index].value + "%"
                                        anchors.horizontalCenter: parent.horizontalCenter
                                        anchors.bottom: parent.bottom
                                        color: "white"
                                        font.pixelSize: 12
                                        anchors.bottomMargin: root.modelData[index].value * 3.7 + 35
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
