import Foundation

/// One of the 54 visual styles supported by ``Spinner``.
///
/// Names mirror the upstream `expo-agent-spinners` library so devs porting
/// from React Native to SwiftUI can grep by component name.
public enum SpinnerStyle: String, CaseIterable, Sendable {
    // Braille (32)
    case dots, dots2, dots3, dots4, dots5, dots6, dots7, dots8, dots9, dots10
    case dots11, dots12, dots13, dots14
    case sand, bounce
    case dotsCircle = "dots_circle"
    case wave, scan, rain, pulse, snake, sparkle, cascade, columns, orbit, breathe
    case waveRows = "waverows"
    case checkerboard, helix
    case fillSweep = "fillsweep"
    case diagSwipe = "diagswipe"

    // ASCII (15)
    case dqpb
    case rollingLine = "rolling_line"
    case simpleDots = "simple_dots"
    case simpleDotsScrolling = "simple_dots_scrolling"
    case arc, balloon
    case circleHalves = "circle_halves"
    case circleQuarters = "circle_quarters"
    case point
    case squareCorners = "square_corners"
    case toggle, triangle
    case growHorizontal = "grow_horizontal"
    case growVertical = "grow_vertical"
    case noise

    // Arrows (2)
    case arrow
    case doubleArrow = "double_arrow"

    // Emoji (6)
    case hearts, clock, earth, moon, speaker, weather

    /// Visual category — mirrors the four sections in the upstream README.
    public enum Category: Sendable { case braille, ascii, arrows, emoji }

    public var category: Category {
        switch self {
        case .dots, .dots2, .dots3, .dots4, .dots5, .dots6, .dots7, .dots8,
             .dots9, .dots10, .dots11, .dots12, .dots13, .dots14,
             .sand, .bounce, .dotsCircle, .wave, .scan, .rain, .pulse,
             .snake, .sparkle, .cascade, .columns, .orbit, .breathe,
             .waveRows, .checkerboard, .helix, .fillSweep, .diagSwipe:
            return .braille
        case .dqpb, .rollingLine, .simpleDots, .simpleDotsScrolling,
             .arc, .balloon, .circleHalves, .circleQuarters, .point,
             .squareCorners, .toggle, .triangle, .growHorizontal,
             .growVertical, .noise:
            return .ascii
        case .arrow, .doubleArrow:
            return .arrows
        case .hearts, .clock, .earth, .moon, .speaker, .weather:
            return .emoji
        }
    }
}

/// Frame data for a single spinner style.
struct SpinnerFrames {
    let frames: [String]
    let interval: TimeInterval
}

/// Internal registry mapping each `SpinnerStyle` to its frames + interval.
///
/// This is the only place where the actual animation data lives. Adding a
/// new spinner = new case in `SpinnerStyle`, new arm in this switch.
enum SpinnerRegistry {
    static func frames(for style: SpinnerStyle) -> SpinnerFrames {
        switch style {

        // ─── Braille (32) ─────────────────────────────────────────────────

        case .dots:
            return SpinnerFrames(
                frames: ["⠋","⠙","⠹","⠸","⠼","⠴","⠦","⠧","⠇","⠏"],
                interval: 0.080
            )
        case .dots2:
            return SpinnerFrames(
                frames: ["⣾","⣽","⣻","⢿","⡿","⣟","⣯","⣷"],
                interval: 0.080
            )
        case .dots3:
            return SpinnerFrames(
                frames: ["⠋","⠙","⠚","⠞","⠖","⠦","⠴","⠲","⠳","⠓"],
                interval: 0.080
            )
        case .dots4:
            return SpinnerFrames(
                frames: ["⠄","⠆","⠇","⠋","⠙","⠸","⠰","⠠","⠰","⠸","⠙","⠋","⠇","⠆"],
                interval: 0.080
            )
        case .dots5:
            return SpinnerFrames(
                frames: ["⠋","⠙","⠚","⠒","⠂","⠂","⠒","⠲","⠴","⠦","⠖","⠒","⠐","⠐","⠒","⠓","⠋"],
                interval: 0.080
            )
        case .dots6:
            return SpinnerFrames(
                frames: ["⠁","⠉","⠙","⠚","⠒","⠂","⠂","⠒","⠲","⠴","⠤","⠄","⠄","⠤","⠴","⠲","⠒","⠂","⠂","⠒","⠚","⠙","⠉","⠁"],
                interval: 0.080
            )
        case .dots7:
            return SpinnerFrames(
                frames: ["⠈","⠉","⠋","⠓","⠒","⠐","⠐","⠒","⠖","⠦","⠤","⠠","⠠","⠤","⠦","⠖","⠒","⠐","⠐","⠒","⠓","⠋","⠉","⠈"],
                interval: 0.080
            )
        case .dots8:
            return SpinnerFrames(
                frames: ["⠁","⠁","⠉","⠙","⠚","⠒","⠂","⠂","⠒","⠲","⠴","⠤","⠄","⠄","⠤","⠠","⠠","⠤","⠦","⠖","⠒","⠐","⠐","⠒","⠓","⠋","⠉","⠈","⠈"],
                interval: 0.080
            )
        case .dots9:
            return SpinnerFrames(
                frames: ["⢹","⢺","⢼","⣸","⣇","⡧","⡗","⡏"],
                interval: 0.080
            )
        case .dots10:
            return SpinnerFrames(
                frames: ["⢄","⢂","⢁","⡁","⡈","⡐","⡠"],
                interval: 0.080
            )
        case .dots11:
            return SpinnerFrames(
                frames: ["⠁","⠂","⠄","⡀","⢀","⠠","⠐","⠈"],
                interval: 0.100
            )
        case .dots12:
            return SpinnerFrames(
                frames: ["⢀⠀","⡀⠀","⠄⠀","⢂⠀","⡂⠀","⠅⠀","⢃⠀","⡃⠀","⠍⠀","⢋⠀","⡋⠀","⠍⠁","⢋⠁","⡋⠁","⠍⠉","⠋⠉","⠋⠉","⠉⠙","⠉⠙","⠉⠩","⠈⢙","⠈⡙","⢈⠩","⡀⢙","⠄⡙","⢂⠩","⡂⢘","⠅⡘","⢃⠨","⡃⢐","⠍⡐","⢋⠠","⡋⢀","⠍⡁","⢋⠁","⡋⠁","⠍⠉","⠋⠉","⠋⠉","⠉⠙","⠉⠙","⠉⠩","⠈⢙","⠈⡙","⠈⠩","⠀⢙","⠀⡙","⠀⠩","⠀⢘","⠀⡘","⠀⠨","⠀⢐","⠀⡐","⠀⠠","⠀⢀","⠀⡀"],
                interval: 0.080
            )
        case .dots13:
            return SpinnerFrames(
                frames: ["⣼","⣹","⢻","⠿","⡟","⣏","⣧","⣶"],
                interval: 0.080
            )
        case .dots14:
            return SpinnerFrames(
                frames: ["⠉⠉","⠈⠙","⠀⠹","⠀⢸","⠀⣰","⢀⣠","⣀⣀","⣄⡀","⣆⠀","⡇⠀","⠏⠀","⠋⠁"],
                interval: 0.080
            )
        case .sand:
            return SpinnerFrames(
                frames: ["⠁","⠂","⠄","⡀","⡈","⡐","⡠","⣀","⣁","⣂","⣄","⣌","⣔","⣤","⣥","⣦","⣮","⣶","⣷","⣿","⡿","⠿","⢟","⠟","⡛","⠛","⠫","⢋","⠋","⠍","⡉","⠉","⠑","⠡","⢁"],
                interval: 0.080
            )
        case .bounce:
            return SpinnerFrames(
                frames: ["⠁","⠂","⠄","⡀","⠄","⠂"],
                interval: 0.120
            )
        case .dotsCircle:
            return SpinnerFrames(
                frames: ["⢎⠀","⠎⠁","⠊⠑","⠈⠱","⠀⡱","⢀⡰","⢄⡠","⢆⡀"],
                interval: 0.080
            )
        case .wave:
            return SpinnerFrames(
                frames: ["⠁⠂⠄⡀","⠂⠄⡀⢀","⠄⡀⢀⠠","⡀⢀⠠⠐","⢀⠠⠐⠈","⠠⠐⠈⠁","⠐⠈⠁⠂","⠈⠁⠂⠄"],
                interval: 0.100
            )
        case .scan:
            return SpinnerFrames(
                frames: ["⠀⠀⠀⠀","⡇⠀⠀⠀","⣿⠀⠀⠀","⢸⡇⠀⠀","⠀⣿⠀⠀","⠀⢸⡇⠀","⠀⠀⣿⠀","⠀⠀⢸⡇","⠀⠀⠀⣿","⠀⠀⠀⢸"],
                interval: 0.070
            )
        case .rain:
            return SpinnerFrames(
                frames: ["⢁⠂⠔⠈","⠂⠌⡠⠐","⠄⡐⢀⠡","⡈⠠⠀⢂","⠐⢀⠁⠄","⠠⠁⠊⡀","⢁⠂⠔⠈","⠂⠌⡠⠐","⠄⡐⢀⠡","⡈⠠⠀⢂","⠐⢀⠁⠄","⠠⠁⠊⡀"],
                interval: 0.100
            )
        case .pulse:
            return SpinnerFrames(
                frames: ["⠀⠶⠀","⠰⣿⠆","⢾⣉⡷","⣏⠀⣹","⡁⠀⢈"],
                interval: 0.180
            )
        case .snake:
            return SpinnerFrames(
                frames: ["⣁⡀","⣉⠀","⡉⠁","⠉⠉","⠈⠙","⠀⠛","⠐⠚","⠒⠒","⠖⠂","⠶⠀","⠦⠄","⠤⠤","⠠⢤","⠀⣤","⢀⣠","⣀⣀"],
                interval: 0.080
            )
        case .sparkle:
            return SpinnerFrames(
                frames: ["⡡⠊⢔⠡","⠊⡰⡡⡘","⢔⢅⠈⢢","⡁⢂⠆⡍","⢔⠨⢑⢐","⠨⡑⡠⠊"],
                interval: 0.150
            )
        case .cascade:
            return SpinnerFrames(
                frames: ["⠀⠀⠀⠀","⠀⠀⠀⠀","⠁⠀⠀⠀","⠋⠀⠀⠀","⠞⠁⠀⠀","⡴⠋⠀⠀","⣠⠞⠁⠀","⢀⡴⠋⠀","⠀⣠⠞⠁","⠀⢀⡴⠋","⠀⠀⣠⠞","⠀⠀⢀⡴","⠀⠀⠀⣠","⠀⠀⠀⢀"],
                interval: 0.060
            )
        case .columns:
            return SpinnerFrames(
                frames: ["⡀⠀⠀","⡄⠀⠀","⡆⠀⠀","⡇⠀⠀","⣇⠀⠀","⣧⠀⠀","⣷⠀⠀","⣿⠀⠀","⣿⡀⠀","⣿⡄⠀","⣿⡆⠀","⣿⡇⠀","⣿⣇⠀","⣿⣧⠀","⣿⣷⠀","⣿⣿⠀","⣿⣿⡀","⣿⣿⡄","⣿⣿⡆","⣿⣿⡇","⣿⣿⣇","⣿⣿⣧","⣿⣿⣷","⣿⣿⣿","⣿⣿⣿","⠀⠀⠀"],
                interval: 0.060
            )
        case .orbit:
            return SpinnerFrames(
                frames: ["⠃","⠉","⠘","⠰","⢠","⣀","⡄","⠆"],
                interval: 0.100
            )
        case .breathe:
            return SpinnerFrames(
                frames: ["⠀","⠂","⠌","⡑","⢕","⢝","⣫","⣟","⣿","⣟","⣫","⢝","⢕","⡑","⠌","⠂","⠀"],
                interval: 0.100
            )
        case .waveRows:
            return SpinnerFrames(
                frames: ["⠖⠉⠉⠑","⡠⠖⠉⠉","⣠⡠⠖⠉","⣄⣠⡠⠖","⠢⣄⣠⡠","⠙⠢⣄⣠","⠉⠙⠢⣄","⠊⠉⠙⠢","⠜⠊⠉⠙","⡤⠜⠊⠉","⣀⡤⠜⠊","⢤⣀⡤⠜","⠣⢤⣀⡤","⠑⠣⢤⣀","⠉⠑⠣⢤","⠋⠉⠑⠣"],
                interval: 0.090
            )
        case .checkerboard:
            return SpinnerFrames(
                frames: ["⢕⢕⢕","⡪⡪⡪","⢊⠔⡡","⡡⢊⠔"],
                interval: 0.250
            )
        case .helix:
            return SpinnerFrames(
                frames: ["⢌⣉⢎⣉","⣉⡱⣉⡱","⣉⢎⣉⢎","⡱⣉⡱⣉","⢎⣉⢎⣉","⣉⡱⣉⡱","⣉⢎⣉⢎","⡱⣉⡱⣉","⢎⣉⢎⣉","⣉⡱⣉⡱","⣉⢎⣉⢎","⡱⣉⡱⣉","⢎⣉⢎⣉","⣉⡱⣉⡱","⣉⢎⣉⢎","⡱⣉⡱⣉"],
                interval: 0.080
            )
        case .fillSweep:
            return SpinnerFrames(
                frames: ["⣀⣀","⣤⣤","⣶⣶","⣿⣿","⣿⣿","⣿⣿","⣶⣶","⣤⣤","⣀⣀","⠀⠀","⠀⠀"],
                interval: 0.100
            )
        case .diagSwipe:
            return SpinnerFrames(
                frames: ["⠁⠀","⠋⠀","⠟⠁","⡿⠋","⣿⠟","⣿⡿","⣿⣿","⣿⣿","⣾⣿","⣴⣿","⣠⣾","⢀⣴","⠀⣠","⠀⢀","⠀⠀","⠀⠀"],
                interval: 0.060
            )

        // ─── ASCII (15) ───────────────────────────────────────────────────

        case .dqpb:
            return SpinnerFrames(
                frames: ["d","q","p","b"],
                interval: 0.100
            )
        case .rollingLine:
            return SpinnerFrames(
                frames: ["/","-","\\","|","\\","-"],
                interval: 0.080
            )
        case .simpleDots:
            return SpinnerFrames(
                frames: [".  ",".. ","...","   "],
                interval: 0.400
            )
        case .simpleDotsScrolling:
            return SpinnerFrames(
                frames: [".  ",".. ","..."," ..","  .","   "],
                interval: 0.200
            )
        case .arc:
            return SpinnerFrames(
                frames: ["◜","◠","◝","◞","◡","◟"],
                interval: 0.100
            )
        case .balloon:
            return SpinnerFrames(
                frames: [".","o","O","o","."],
                interval: 0.120
            )
        case .circleHalves:
            return SpinnerFrames(
                frames: ["◐","◓","◑","◒"],
                interval: 0.050
            )
        case .circleQuarters:
            return SpinnerFrames(
                frames: ["◴","◷","◶","◵"],
                interval: 0.120
            )
        case .point:
            return SpinnerFrames(
                frames: ["···","•··","·•·","··•","···"],
                interval: 0.200
            )
        case .squareCorners:
            return SpinnerFrames(
                frames: ["◰","◳","◲","◱"],
                interval: 0.180
            )
        case .toggle:
            return SpinnerFrames(
                frames: ["⊶","⊷"],
                interval: 0.250
            )
        case .triangle:
            return SpinnerFrames(
                frames: ["◢","◣","◤","◥"],
                interval: 0.050
            )
        case .growHorizontal:
            return SpinnerFrames(
                frames: ["▏","▎","▍","▌","▋","▊","▉","▊","▋","▌","▍","▎"],
                interval: 0.120
            )
        case .growVertical:
            return SpinnerFrames(
                frames: ["▁","▃","▄","▅","▆","▇","▆","▅","▄","▃"],
                interval: 0.120
            )
        case .noise:
            return SpinnerFrames(
                frames: ["▓","▒","░"," ","░","▒"],
                interval: 0.100
            )

        // ─── Arrows (2) ───────────────────────────────────────────────────

        case .arrow:
            return SpinnerFrames(
                frames: ["←","↖","↑","↗","→","↘","↓","↙"],
                interval: 0.100
            )
        case .doubleArrow:
            return SpinnerFrames(
                frames: ["⇐","⇖","⇑","⇗","⇒","⇘","⇓","⇙"],
                interval: 0.100
            )

        // ─── Emoji (6) ────────────────────────────────────────────────────

        case .hearts:
            return SpinnerFrames(
                frames: ["🩷","🧡","💛","💚","💙","🩵","💜","🤎","🖤","🩶","🤍"],
                interval: 0.120
            )
        case .clock:
            return SpinnerFrames(
                frames: ["🕛","🕐","🕑","🕒","🕓","🕔","🕕","🕖","🕗","🕘","🕙","🕚"],
                interval: 0.100
            )
        case .earth:
            return SpinnerFrames(
                frames: ["🌍","🌎","🌏"],
                interval: 0.180
            )
        case .moon:
            return SpinnerFrames(
                frames: ["🌑","🌒","🌓","🌔","🌕","🌖","🌗","🌘"],
                interval: 0.080
            )
        case .speaker:
            return SpinnerFrames(
                frames: ["🔈","🔉","🔊","🔉"],
                interval: 0.160
            )
        case .weather:
            return SpinnerFrames(
                frames: ["☀️","🌤","⛅️","🌥","☁️","🌧","🌨","⛈"],
                interval: 0.100
            )
        }
    }
}
