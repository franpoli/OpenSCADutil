# Repository Overview

This is an independent git repository where you'll find [OpenSCAD](http://www.openscad.org/) utilities.
Each directory contains a small project with examples or instructions if necessary.

If you are looking for the official OpenSCAD git repository, please visit
[https://github.com/openscad/openscad/](https://github.com/openscad/openscad/).

---

# libraries
## ikea_skadis.scad

Description: Generates Ikea Skådis pegboard accessories

Updated: 2026-11-01T13:35:32+01:00 (99764cc add plier slot count (n) (#14))

[Project Directory](./libraries/ikea_skadis_pegboard_accessories)

## kitaboshi.scad

Description: Barrel generator for the Kita-Boshi 2mm mechanical pencil

Updated: 2025-09-30T18:11:19+02:00 (00b530e Adjust tolerance to 0.25mm for 0.05mm customizer steps for kita-boshi barrel project)

[Project Directory](./libraries/kitaboshi)

## floor_drain_filter.scad

Description: Generates floor drain filters

Updated: 2025-09-11T06:09:21+02:00 (c2f4ced Added floor drain filter generator)

[Project Directory](./libraries/floor_drain_filter)

## grinder_handel.scad

Description: generates a grinder handel

Updated: 2025-08-19T18:16:13+02:00 (8f1fe8e Grinder Handle fixed bolt lenth issue.)

[Project Directory](./libraries/grinder_handle)

## Apple AirTag Accessories

Description: OpenSCAD modules for designing Apple AirTag-compatible accessories

Updated: 2025-05-04T20:01:19+02:00 (d2a32f1 Added Apple AirTag utility and accessories.)

[Project Directory](./libraries/apple_airtag_accessories)

## extra.scad

Description: OpenSCAD Reusable Modules and Function Library

Updated: 2025-05-04T20:01:19+02:00 (d2a32f1 Added Apple AirTag utility and accessories.)

[Project Directory](./libraries/extra)

## knurled_knob.scad

Description: Knurled knobs generator for bolts and nuts

Updated: 2025-01-08T14:49:03+01:00 (eb868b5 * Updated defaul values for the knureld knob generator.)

[Project Directory](./libraries/knurled_knob)

## magnetic_card_display_holder.scad

Description: Generates a customizable stand designed to hold cards securely using magnets.

Updated: 2024-12-15T09:00:21+01:00 (893bc4c * Replaced a photograph with a sharper one * Refactord variable names and structure for clarity and consistency)

[Project Directory](./libraries/magnetic_card_display_holder)

## time_out_card.scad

Updated: 2024-12-15T09:00:21+01:00 (893bc4c * Replaced a photograph with a sharper one * Refactord variable names and structure for clarity and consistency)

[Project Directory](./libraries/time_out_cards)

## pipe_locks_generator.scad

Description: generates customizable locking mechanisms for pipes and tubes

Updated: 2024-09-05T16:44:41+02:00 (64753a1 Updated illustration)

[Project Directory](./libraries/pipe_locks_generator)

## hakko_fx_888d_magnetic_tips_holder.scad

Description: Hakko FX-888D Magnetic Tips Holder

Updated: 2024-09-05T08:01:12+02:00 (9c07ccf * Fixed typo * Removal of unnecessary comments displayed in the Customizer * Updated curl module options * Added illustrations for the pipe locks generator)

[Project Directory](./libraries/hakko_fx_888d_magnetic_tips_holder)

## cabletie.scad

Description: Generates simple, quick and easy to print TPU cable ties

Updated: 2024-06-28T01:58:25+02:00 (000dd76 * Updated Milka Radius Gauge with lighter preview settings)

[Project Directory](./libraries/cabletie)

## milka_s_radius_gauge.scad

Description: This is an OpenSCAD script to generate Milka's radius gauge with slight variations

Updated: 2024-06-28T01:58:25+02:00 (000dd76 * Updated Milka Radius Gauge with lighter preview settings)

[Project Directory](./libraries/milka_s_radius_gauge)

## escutcheon.scad

Description: Parametric escutcheon generator

Updated: 2024-06-09T16:58:24+02:00 (e58018a Changed directory structure)

[Project Directory](./libraries/escutcheon)

## hakko_fx_888_sponge_template.scad

Description: Hakko soldering sponge template

Updated: 2024-06-09T16:58:24+02:00 (e58018a Changed directory structure)

[Project Directory](./libraries/hakko_fx_888_soldering_sponge_template)

## thumbdrive_housing.scad

Description: Generates customizable USB drive cases

Updated: 2024-06-09T16:58:24+02:00 (e58018a Changed directory structure)

[Project Directory](./libraries/thumb_drive_housing)

## parametric_trolley_token.scad

Description: Parametric trolley token generator

Updated: 2024-06-09T16:58:24+02:00 (e58018a Changed directory structure)

[Project Directory](./libraries/trolley_token)
# utilities
## svg_to_scad.py

Description: A python script to convert simple SVG files into a list of coordinates

Updated: 2025-02-01T03:38:28+01:00 (4fdf0f6 Strip Inkscape-specific metadata from SVG files)

[Project Directory](./utilities/svg_to_scad)

---

## Updating README.md

To update the README.md file with the latest information from the README.org files in the
repository, run the following command in the root directory of the repository:

```bash
bash update_readme.sh
```

This will generate a new README.md file with the updated information.

Alternatively, you can copy the `update_readme.sh` script to your git hooks directory to
automatically update the README.md file every time you commit changes. To do this, run the
following commands:

```bash
cp update_readme.sh .git/hooks/pre-commit
chmod u+x .git/hooks/pre-commit
```


