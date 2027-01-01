import QtQuick
import Quickshell
import Quickshell.Io
import qs.config
import qs.components

// Live Open-Meteo weather in Fahrenheit (°F) for Avis, PA (41.1856, -77.3144).
// Left-click opens live Windy radar for Avis, PA; right-click refreshes immediately.
Pill {
    id: root
    widget: "weather"
    property string tempText: "--°F"
    property string weatherIcon: Theme.icon.cloudy
    property string tipText: "Avis, PA Weather — Click for Live Radar"

    icon: weatherIcon
    label: tempText
    fg: Config.color(widget, "color", Theme.primary)
    tooltip: tipText

    onClicked: Quickshell.execDetached(["google-chrome-stable", "--app=https://www.windy.com/41.186/-77.314?radar,41.186,-77.314,9"])
    onRightClicked: if (!fetchProc.running) fetchProc.running = true

    function mapWeather(code, isDay) {
        const i = Theme.icon
        if (code <= 1) return [isDay ? i.sunny : i.night, code === 0 ? "Clear" : "Mainly Clear"]
        if (code === 2) return [isDay ? i.partly : i.partlyNight, "Partly Cloudy"]
        if (code === 3) return [i.cloudy, "Overcast"]
        if (code === 45 || code === 48) return [i.fog ?? i.cloudy, "Fog"]
        if (code >= 51 && code <= 57) return [i.rain ?? i.cloudy, "Drizzle"]
        if ((code >= 61 && code <= 67) || (code >= 80 && code <= 82)) return [i.rain ?? i.cloudy, "Rain"]
        if ((code >= 71 && code <= 77) || code === 85 || code === 86) return [i.snow ?? i.cloudy, "Snow"]
        if (code >= 95) return [i.storm ?? i.rain ?? i.cloudy, "Thunderstorm"]
        return [i.cloudy, "Cloudy"]
    }

    Process {
        id: fetchProc
        command: [
            "curl", "-sf", "--max-time", "10",
            "https://api.open-meteo.com/v1/forecast?latitude=41.1856&longitude=-77.3144&current=temperature_2m,apparent_temperature,is_day,weather_code,wind_speed_10m&temperature_unit=fahrenheit&wind_speed_unit=mph"
        ]
        stdout: SplitParser {
            splitMarker: ""
            onRead: data => {
                try {
                    const j = JSON.parse(data)
                    const c = j.current
                    const t = Math.round(c.temperature_2m)
                    const fl = Math.round(c.apparent_temperature)
                    const w = Math.round(c.wind_speed_10m)
                    const mapped = root.mapWeather(c.weather_code, c.is_day === 1)
                    root.weatherIcon = mapped[0]
                    root.tempText = `${t}°F`
                    root.tipText = `Avis, PA: ${mapped[1]} (${t}°F, Feels like ${fl}°F, Wind ${w} mph)\nLeft-click: Live Radar  ·  Right-click: Refresh`
                } catch (e) {}
            }
        }
    }

    Timer {
        interval: 900000 // Refresh every 15 minutes
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: if (!fetchProc.running) fetchProc.running = true
    }
}
