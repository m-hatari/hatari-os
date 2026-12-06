/* HATARI : diaporama pendant l'installation (images en français) */
import QtQuick 2.0;
import calamares.slideshow 1.0;

Presentation
{
    id: presentation

    Timer {
        interval: 15000
        running: presentation.activatedInCalamares
        repeat: true
        onTriggered: presentation.goToNextSlide()
    }

    Rectangle { anchors.fill: parent; color: "#0f1d1a"; z: -1 }

    Slide { Image { source: "diapo1.png"; anchors.centerIn: parent; width: presentation.width; height: presentation.height; fillMode: Image.PreserveAspectFit; smooth: true } }
    Slide { Image { source: "diapo2.png"; anchors.centerIn: parent; width: presentation.width; height: presentation.height; fillMode: Image.PreserveAspectFit; smooth: true } }
    Slide { Image { source: "diapo3.png"; anchors.centerIn: parent; width: presentation.width; height: presentation.height; fillMode: Image.PreserveAspectFit; smooth: true } }
    Slide { Image { source: "diapo4.png"; anchors.centerIn: parent; width: presentation.width; height: presentation.height; fillMode: Image.PreserveAspectFit; smooth: true } }

    function onActivate() { presentation.currentSlide = 0; }
    function onLeave() { }
}
