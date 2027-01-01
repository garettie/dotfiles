import QtQuick
import "drawing.js" as Drawing
import "jump.js" as Jump

// The Charm wallpaper as a live drawing. At the start and the end of an animation it looks exactly like the two wallpapers.
// Set from and to ("green", "purple-raw", ...), then move "now" from 0 to "length" (milliseconds).
Item {
    id: root
    width: 1920
    height: 1080

    property string from: "green"
    property string to: "green"
    property real now: 0
    readonly property bool wasRaw: from.endsWith("-raw")
    readonly property bool isRaw: to.endsWith("-raw")
    readonly property bool leaves: !wasRaw && isRaw // the cat hops off the line, or back onto it
    readonly property bool returns: wasRaw && !isRaw
    readonly property int length: Jump.times(from, to).length
    readonly property int landing: Jump.times(from, to).landing // when the cat touches down
    readonly property var oldInk: Drawing.colours[from.replace("-raw", "")]
    readonly property var newInk: Drawing.colours[to.replace("-raw", "")]
    readonly property bool ready: text.status === Image.Ready && cat.status === Image.Ready

    function part(start, end) { return Math.max(0, Math.min(1, (now - start) / (end - start))); }
    function smooth(t) { return t * t * (3 - 2 * t); }
    function lerp(a, b, t) { return a + (b - a) * t; }

    readonly property real flow: 1 - Math.pow(1 - part(0, length), 1.7) // quick start, soft end

    // The writing goes away behind the cat, and is written again from the left when it comes back.
    readonly property real shown: {
        const gone = 445 / 1920, full = 1490 / 1920;
        if (leaves) return lerp(full, gone, smooth(part(150, 860)));
        if (returns) return lerp(gone, full, smooth(part(180, 920)));
        return isRaw ? gone : full;
    }

    // ------------------------------------------------------------ the cat
    readonly property real air: leaves ? part(160, landing) : returns ? part(250, landing) : 1
    readonly property real after: leaves || returns ? part(landing, length) : 1
    readonly property real place: { // 0 is sitting on the line, 1 is the middle of the screen
        if (leaves) return air;
        if (returns) return 1 - air;
        return isRaw ? 1 : 0;
    }
    readonly property real grown: smooth(place)
    readonly property real lift: leaves || returns ? 250 * 4 * air * (1 - air) : 0
    readonly property real stretch: {
        if (!leaves && !returns) return 1;
        if (air <= 0) return 1 - .17 * smooth(part(leaves ? 0 : 90, leaves ? 160 : 250)); // crouch
        if (air < 1) return lerp(.83, 1.1, smooth(Math.min(1, air * 7))) - .1 * smooth(Math.max(0, air * 2 - 1)); // push off, then get ready to land
        return 1 - .36 * Math.sin(after * Math.PI * 2.6) * Math.exp(-3.6 * after) * (1 - after); // bounce
    }
    readonly property real tilt: (leaves || returns) && air > 0 && air < 1 ? 15 * Math.cos(Math.PI * air) * Math.min(1, air * 8, (1 - air) * 8) : 0 // nose up, then down
    readonly property real facing: returns ? Math.cos(Math.PI * (smooth(part(0, 130)) - smooth(part(landing + 190, landing + 330)))) : 1 // it turns around to go home
    readonly property real sway: {
        if (!leaves && !returns) return 0;
        if (air <= 0) return 0;
        if (air < 1) return .16 * Math.sin(Math.PI * Math.min(1, air * 1.15)); // the tail trails behind
        return -.13 * Math.sin(after * Math.PI * 4) * Math.exp(-2.2 * after) * (1 - after);
    }

    Rectangle {
        anchors.fill: parent
        color: Drawing.back
    }

    component Ink: ShaderEffect {
        property var source
        property real gradStart
        property real gradSpan
        property real flow: root.flow
        property real shown: 2
        property real edge: .001
        property real sway: 0
        property real swayFrom: 0
        property color oldA: root.oldInk[0]
        property color oldB: root.oldInk[1]
        property color oldC: root.oldInk[2]
        property color newA: root.newInk[0]
        property color newB: root.newInk[1]
        property color newC: root.newInk[2]
        fragmentShader: "ink.frag.qsb"
    }

    function gradient(look, x, width) { // start and span for a picture that wide at x
        const [left, right] = Drawing.spread[look];
        return [(x - .5 - left) / (right - left), width / (right - left)];
    }

    Image {
        id: text
        source: "text.png"
        visible: false
    }
    Ink {
        readonly property var place: root.gradient("polished", 0, 1920)
        width: 1920
        height: 1080
        visible: shown > 446 / 1920
        source: text
        gradStart: place[0]
        gradSpan: place[1]
        shown: root.shown
        edge: 45 / 1920
    }

    Image {
        id: cat
        source: "cat.png"
        visible: false
    }
    Ink {
        id: drawnCat
        readonly property var size: Drawing.cat.size
        readonly property var seated: root.gradient("polished", Drawing.cat.seat[0], size[0] / 2)
        readonly property var alone: root.gradient("raw", Drawing.cat.middle[0], size[0])
        readonly property real zoom: root.lerp(.5, 1, root.grown)
        width: size[0]
        height: size[1]
        // placed by the middle of the picture, which is where it turns and grows
        x: root.lerp(Drawing.cat.seat[0] + size[0] / 4, Drawing.cat.middle[0] + size[0] / 2, root.place) - size[0] / 2
        y: root.lerp(Drawing.cat.seat[1] + size[1] / 4, Drawing.cat.middle[1] + size[1] / 2, root.place) - size[1] / 2 - root.lift
        source: cat
        gradStart: root.lerp(seated[0], alone[0], root.grown) // on the line it only has the end of the gradient, alone it has all of it
        gradSpan: root.lerp(seated[1], alone[1], root.grown)
        sway: root.sway
        swayFrom: .72
        transform: [
            Scale { origin.x: 85; origin.y: 200; xScale: 1 / Math.sqrt(root.stretch); yScale: root.stretch }, // from its feet
            Rotation { origin.x: 109; origin.y: 138; angle: root.tilt },
            Scale { origin.x: 109; origin.y: 138; xScale: root.facing * drawnCat.zoom; yScale: drawnCat.zoom }
        ]
    }
}
