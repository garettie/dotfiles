.pragma library
// How long the change from one Charm wallpaper to another takes, in milliseconds, and when the cat lands (0 if it stays where it is).
function times(from, to) {
    const wasRaw = from.endsWith("-raw"), isRaw = to.endsWith("-raw");
    if (wasRaw === isRaw)
        return { length: 950, landing: 0 };
    return isRaw ? { length: 1200, landing: 760 } : { length: 1400, landing: 900 };
}
