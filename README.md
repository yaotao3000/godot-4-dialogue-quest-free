# Godot 4 Dialogue and Quest System (Free Project)
A runnable MIT-licensed Godot 4.6 branching dialogue and quest journal example with geometric placeholder art.
For the illustrated edition, see [Dialogue & Quest Flow ($2.94 during the launch sale, $4.90 regular)](https://yaotao3000.itch.io/dialogue-choice-icons) or [all eight Godot systems ($14.90 through Dec 19 at 4 PM UTC)](https://itch.io/s/230500/small-hours-godot-46-systems-launch-sale).

![Godot 4.6 gameplay showing the lantern and daylight branches and the field journal updating](docs/demo.gif)

Download the [v1.0.0 project ZIP](https://github.com/yaotao3000/godot-4-dialogue-quest-free/releases/download/v1.0.0/godot-4-dialogue-quest-free-v1.0.0.zip), extract it, and import `project.godot` in Godot 4.6. Press F5 to run Ferry Dispatch.

1. Offer a lantern signal or wait for daylight. The field journal records the chosen route.
2. Choose **Deliver the post** to finish the route. The journal now names the route used.
3. Choose **Restart conversation** and try the other branch.

`sample.gd` stores the conversation state and selected route. Each confirmed choice updates the text and journal together. The example starts fresh when reopened. `sample.tscn` provides the interface and `geometry_chart.gd` draws the map using Godot polygons, rectangles, circles and lines.

**AI disclosure.** AI assisted the original sample’s GDScript, UI and documentation and helped write the geometric drawing code and this README. The chart is drawn with Godot primitives. The GIF records the Godot 4.6 project running with scripted input.

The scripts, scenes, theme and geometric placeholders are available under the [MIT License](LICENSE).
