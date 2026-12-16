# Sekiro PopTracker

## Table of Contents
- [Sekiro PopTracker](#sekiro-poptracker)
    - [Overview](#overview)
    - [Installation](#Installation)
    - [Connect to AP](#connect-to-ap)
    - [Location Marker Meanings](#location-marker-meanings)
    - [Getting Help](#getting-help)
    - [Credits](#credits)


## Overview

> **Please note:** This Pack is still WiP and currently does not contain all maps. Additional maps will be added in future [Releases][SPT]. You can check what is available through our [Changelog][CL].

This is a Poptracker pack for the game `Sekiro: Shadows Die Twice` that supports Archipelago tracking.

"PopTracker (short for Powerful Open Progress Tracker) is a tracker program that connects to both the multiworld and to your local game. This allows it to guide a player to locations by auto-updating a map with the latest received items and also auto-track certain games to always show nearby locations. 

A PopTracker Pack is a community created add-on that is designed for a certain game implementation. A pack is needed for each game that a player wishes to track, and the PopTracker software does little on its own without the relevant packs." [¹]

![Ex-1](/docs/images/Ex-1.png)
![Ex-2](/docs/images/Ex-2.png)


## Installation

1. Download the [PopTracker][PT] from the official Website.
2. Download the latest Sekiro PopTracker Pack from our [Release][SPT] Page.
3. Drag and drop the `.zip` file directly into the open PopTracker window to install the pack.


## Connect to AP

1. In the top left of the PopTracker, press the grey `AP` symbol.
2. This opens a window where you have to enter your AP room's address and port. (e.g. `archipelago.gg:12345`).
3. Now enter your slotname that you've set in your .yaml.
4. If you set a password for your room, enter it now. Otherwise, leave it blank and confirm.
5. Now the `AP` Symbol in the top left of the PopTracker should be green and you are good to go.


## Location Marker Meanings

| Color  | Meaning |
|--------|---------|
| Red    | Checks are not currently accessible. |
| Yellow | Checks can be accessed out of logic. |
| Green  | Checks are accessible. |
| Grey   | Checks have already been collected |
| Mixed  | Several checks exist under this marker with different levels of accessibility |

| Shape     | Meaning |
|-----------|---------|
| Rectangle | Accessible before triggering either invasion of Ashina. |
| Diamond   | Accessible only after triggering the first invasion (by the Interior Ministry). |
| Triangle  | Accessible only after triggering the second invasion (by the Central Forces). |

N.B. locations with multiple sections use the shape of the earliest accessible section within them. 

Missable locations can be hidden at any time by turning off the "Show Missable Locations" setting. Note that some missable locations will be hidden automatically once they are no longer accessible, regardless of this setting.

## Getting Help

**Questions about the Sekiro Archipelago mod?**

Please use the Archipelago Discord Server [AP After Dark][AP-AD].
There you find the [Sekiro AP Channel][S-AP].

**Questions or bugs about this PopTracker pack?**

Please use our [Issue][I] page and give us as much detail as you can about your question or problem.


## Credits

- [Sekiro AP-Mod Team][S-AP]: Thanks for providing valuable information, item lists, testing support and assistance throughout development.





[¹]: https://archipelago.miraheze.org/wiki/PopTracker#:~:text=it%2E-,PopTracker,packs%2E
[PT]: https://poptracker.github.io/
[SPT]: https://github.com/vonTungsten/Sekiro-Poptracker/releases
[AP-AD]: https://discord.gg/CqxTjXbrQ
[S-AP]: https://discord.com/channels/1085716850370957462/1530388679074513037
[I]: https://github.com/vonTungsten/Sekiro-Poptracker/issues
[CL]: /docs/CHANGELOG.md
