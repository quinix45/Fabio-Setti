#import "@preview/cetz:0.5.2": *

#set page(width: 490pt, height: 410pt, margin: 5pt)

// custom function for text size of label
#let labelCustom(body, tsize: 12pt, font: "Times New Roman") = {
  set text(size: tsize, font: font)
  body
}

// Standard frame for regular tables (like alpha1)
#let frame(stroke) = (x, y) => (
  left: if x > 1 { 0pt } else { stroke },
  right: stroke,
  top: if y < 2 { stroke } else { 0pt },
  bottom: stroke,
)



// Special frame that removes top/left stroke on top-left corner for CPT tables
#let cpt-frame(stroke) = (x, y) => (
  left: if x == 0 and y == 0 { 0pt } else if x > 1 { 0pt } else { stroke },
  right: stroke,
  top: if x == 0 and y == 0 { 0pt } else if y < 2 { stroke } else { 0pt },
  bottom: stroke,
)

#set table(
  stroke: frame(1pt + rgb("21222C")),
)

#canvas({
  import draw: *
  import decorations: *

  // Node alpha1 (uses global frame, so top-left keeps its border)
  circle((0, 0), radius: 0.65, name: "alpha1")
  content("alpha1", labelCustom($alpha_1$, tsize: 16pt))

  content((0, 2), table(
    columns: 2,
    inset: 5pt,
    [$alpha_1 = 0$], [0.60],
    [$alpha_1 = 1$], [0.40],
  ))
  // Add a curly brace
  brace((1.5, 2.8), (1.5, 1.3), label: "width", anchor: "south")
  content((2.5, 2), [$P(alpha_1)$])

  // Node alpha2 (uses cpt-frame to clear top-left corner)
  circle((-2, -3.5), radius: 0.65, name: "alpha2")
  content("alpha2", labelCustom($alpha_2$, tsize: 16pt))

  brace((-8.25, -2), (-3.5, -2), label: "width", anchor: "south", flip: false)
  content((-6, -1.3), [$P(alpha_2 | alpha_1)$])

  content((-6, -3.5), table(
    columns: 3,
    inset: 5pt,
    stroke: cpt-frame(1pt + rgb("21222C")),
    [], [$alpha_1 = 0$], [$alpha_1 = 1$],
    [$alpha_2 = 0$], [0.80], [0.30],
    [$alpha_2 = 1$], [0.20], [0.70],
    align: center,
  ))

  // Node alpha3 (uses cpt-frame to clear top-left corner)
  circle((2, -3.5), radius: 0.65, name: "alpha3")
  content("alpha3", labelCustom($alpha_3$, tsize: 16pt))

  brace((3.5, -2), (8.5, -2), label: "width", anchor: "south", flip: false)
  content((5.85, -1.3), [$P(alpha_3 | alpha_1)$])

  content((6, -3.5), table(
    columns: 3,
    inset: 5pt,
    stroke: cpt-frame(1pt + rgb("21222C")),
    [], [$alpha_1 = 0$], [$alpha_1 = 1$],
    [$alpha_3 = 0$], [0.70], [0.40],
    [$alpha_3 = 1$], [0.30], [0.60],
    align: center,
  ))

  // Node alpha4 (uses cpt-frame to clear top-left corner)
  circle((0, -6.5), radius: 0.65, name: "alpha4")
  content("alpha4", labelCustom($alpha_4$, tsize: 16pt))

  brace((4.25, -8), (4.25, -10.8), label: "width", anchor: "south")
  content((5.8, -9.45), [$P(alpha_4 | alpha_2, alpha_3)$])

  content((0, -9.5), table(
    columns: 5,
    inset: 5pt,
    stroke: cpt-frame(1pt + rgb("21222C")),
    [],
    [$alpha_2 = 0$,\ $alpha_3 = 0$],
    [$alpha_2 = 1$,\ $alpha_3 = 0$],
    [$alpha_2 = 0$,\ $alpha_3 = 1$],
    [$alpha_2 = 1$,\ $alpha_3 = 1$],

    [$alpha_4 = 0$], [0.90], [0.40], [0.50], [0.10],
    [$alpha_4 = 1$], [0.10], [0.60], [0.50], [0.90],
    align: center,
  ))

  // Edges
  line("alpha1", "alpha2", mark: (end: ">", fill: black))
  line("alpha1", "alpha3", mark: (end: ">", fill: black))
  line("alpha2", "alpha4", mark: (end: ">", fill: black))
  line("alpha3", "alpha4", mark: (end: ">", fill: black))
})
