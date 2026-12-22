# Obelisk CAD states

Open Obelisk-06.step to inspect the six-Q configuration at coupled window 401, shown in the viewer preview. Use the corresponding DXF for editable 3D centerlines and point coordinates. Switch to an isometric view to see height. The full time sequence is in Obelisk.glb.

The index windows.csv covers both Esbiko runs at the default one-second width, 1° RMS threshold and 12 starts per second. Read each ten-letter code in meridian order. Only nine distinct geometric states occur, so repeated windows reference the same CAD file. All uncoupled windows use state 01.

## Coordinates and representation

The GLB uses Y up. CAD uses Z up and millimetres. The conversion maps (x, y, z) to (1000x, −1000z, 1000y), preserving handedness. The boundary has a reference radius of 1000 mm and an apex height of 1000 mm. This is a display scale. Marker tips and rod thickness extend past the reference dimensions.

STEP contains 129 separate solids per model. The eight depth rings are circular tori. Twenty meridian guides and forty arms use round rods. The forty setpoints, twenty exterior sites and apex use octahedral markers. Each arm group is named by meridian and pairing. Q is amber and P is violet. The markers and rods intentionally overlap. These are visualization assemblies and would require fabrication design before printing.

DXF contains eight circles, sixty lines and sixty-one points. The layers separate boundary guides, setpoints, apex and ten meridians. The GLB retains the original polygonal display geometry and animation. Only the pairing state is represented by the CAD files. The interactive HTML also displays the pendulum measurements.

## Reproduction

From the study folder, run CAD/export_cad.py with Python 3.12, cadquery-ocp-novtk 8.0.1.1.0, ezdxf 1.4.5 and NumPy 2.5.5. The script reads Obelisk.glb and windows/default.csv, checks every visibility track against the simulation, and reopens each output to check validity and entity counts.
