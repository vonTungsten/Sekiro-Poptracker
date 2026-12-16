
## Versioning

Releases follow semantic versioning:

- **vX.Y.Z**
  - X = Major update (new systems, major reworks)
  - Y = Minor update (new maps, UI changes, feature additions)
  - Z = Hotfix (bug fixes, logic corrections)

<<<<<<< HEAD
---

## Unreleased

<details>
  <summary>Expand</summary>
  
  >All changes currently in development must be documented here.
  >Before each release, this section is moved into the corresponding version entry.

  ### Added
  - Reworked poptracker layout(s):
    - Added all items that either give story progress or can unlock new location checks.
    - Added apworld/poptracker settings.
    - Added vertical and horizontal layouts, with and without maps.
    - Hide elements of the layout based on settings.

  - Maps:
    - ST map

  ### Changed
  - Added support for Sekiro APWorld 1.1.0
	- Updated locations / items to reflect the new APWorld
	- Changed existing settings / layouts / trackers to reflect new logic
	- Fixed location_mapping not lining up with locations.json
	- Added access/visibility rules to all regions (including adding helper functions in logic.lua)
  - Changed shapes of location marker to differentiate the checks accessible by invasion state

  ### Fixed
  -

  ### Removed
  - Obsolete image and location files
  - Unused pack builder remnants

</details>

---
=======
>>>>>>> origin/main

## v0.2.0 - 2026-12-16

<details>
  <summary>Expand</summary>

  ### Added
  - Reworked poptracker layout(s):
    - Added all items that either give story progress or can unlock new location checks.
    - Added apworld/poptracker settings.
    - Added vertical and horizontal layouts, with and without maps.
    - Hide elements of the layout based on settings.

  - Maps:
    - ST map

  ### Changed
  - Added support for Sekiro APWorld 1.1.0
	- Updated locations / items to reflect the new APWorld
	- Changed existing settings / layouts / trackers to reflect new logic
	- Fixed location_mapping not lining up with locations.json
	- Added access/visibility rules to all regions (including adding helper functions in logic.lua)
  - Changed shapes of location marker to differentiate the checks accessible by invasion state

  ### Removed
  - Obsolete image and location files
  - Unused pack builder remnants

</details>

## v0.1.0 - 2026-08-19

<details>
  <summary>Expand</summary>

  ### Added
  - Initial alpha release
  - Maps:
    - AR map
    - DT map
    - AO map
    - AC map
    - HE map
  - `/docs` directory with:
    - CHANGELOG
    - dev-notes
    
  ### Changed
  -

  ### Fixed
  -

  ### Removed
  -
  
</details>
