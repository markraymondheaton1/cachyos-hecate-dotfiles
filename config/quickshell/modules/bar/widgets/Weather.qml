import QtQuick
import Quickshell
import qs.config
import qs.components

Pill {
    id: root
    widget: "weather"

    property real tempF: NaN
    property real feelsF: NaN
    property int code: -1
    property int isDay: 1
    property string desc: "Loading…"

    readonly property bool ready: !isNaN(tempF)
    icon: ready ? weatherIcon(code, isDay) : Theme.icon.partly
    label: ready ? Math.round(tempF) + "°F" : "…"
    tooltip: ready
        ? `Avis, PA: ${Math.round(tempF)}°F (Feels ${Math.round(feelsF)}°F) · ${desc}\nLeft-click: Live Radar · Right-click: 3-Day Forecast`
        : "Fetching weather for Avis, PA…"

    onClicked: Quickshell.execDetached([
        "sh", "-c",
        "uwsm app -- google-chrome-stable --app='https://www.windy.com/41.185/-77.314?radar,41.185,-77.314,9'"
    ])

    onRightClicked: Quickshell.execDetached([
        "sh", "-c",
        "uwsm app -- kitty --hold -e curl -s 'wttr.in/Avis,PA?u'"
    ])

    function weatherIcon(c, day) {
        const i = Theme.icon
        if (c <= 1) return day ? i.sunny : i.night
        if (c === 2) return day ? i.partly : i.partlyNight
        if (c === 3) return i.cloudy
        if (c <= 48) return i.fog
        if (c === 65 || c === 82) return i.pouring
        if (c === 66 || c === 67) return i.sleet
        if (c <= 82) return i.rainy
        if (c <= 86) return i.snowy
        return c === 95 ? i.storm : i.hail
    }

    function describe(c) {
        return ({
            0: "Clear", 1: "Mostly clear", 2: "Partly cloudy", 3: "Overcast",
            45: "Fog", 48: "Freezing fog", 51: "Light drizzle", 53: "Drizzle",
            55: "Heavy drizzle", 61: "Light rain", 63: "Rain", 65: "Heavy rain",
            66: "Freezing rain", 67: "Freezing rain", 71: "Light snow", 73: "Snow",
            75: "Heavy snow", 77: "Snow grains", 80: "Light showers", 81: "Showers",
            82: "Heavy showers", 85: "Snow showers", 86: "Snow showers",
            95: "Thunderstorm", 96: "Thunderstorm + hail", 99: "Severe thunderstorm"
        })[c] ?? "Active"
    }

    function refresh() {
        const xhr = new XMLHttpRequest()
        xhr.onreadystatechange = () => {
            if (xhr.readyState !== XMLHttpRequest.DONE || xhr.status !== 200) return
            try {
                const cur = JSON.parse(xhr.responseText).current
                root.tempF = cur.temperature_2m
                root.feelsF = cur.apparent_temperature
                root.code = cur.weather_code
                root.isDay = cur.is_day
                root.desc = root.describe(cur.weather_code)
            } catch (e) {}
        }
        xhr.open("GET", "https://api." + "open-meteo.com" + "/v1/forecast" + "?latitude=41.1848&longitude=-77.3139" + "&current=temperature_2m,apparent_temperature,weather_code,is_day" + "&temperature_unit=fahrenheit&timezone=America%2FNew_York")
        xhr.send()
    }

    Component.onCompleted: refresh()
    Timer { running: true; repeat: true; interval: 15 * 60000; onTriggered: root.refresh() }
}
