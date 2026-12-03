#import "@preview/cetz:0.5.2": *

#set page(width: 350pt, height: 175pt, margin: 5pt)

// custom function for text size of label
#let labelCustom(x: "text", tsize: 12pt) = {
  set text(size: tsize)
  x
}

// define coordinates as variables
#let top = 5
#let BLx = 0
#let BLy = 0
#let TRx = .85
#let TRy = .85
#let offset = 1.5
#let items = 5
#let totalLength = (items - 1) * offset + (TRx - BLx)

// 5 items (rows) x 3 attributes (columns)
#let Qmat = (
  (1, 0, 1),
  (0, 1, 1),
  (1, 0, 0),
  (0, 1, 0),
  (0, 1, 1),
)

#grid(
  columns: (1fr, 3fr),
  gutter: 2pt,
  align: horizon + center,

  // Left Side: Math Matrix
  text(
    size: 14pt,
    $
      bold(Q) = mat(
        1, 0, 1;
        0, 1, 1;
        1, 0, 0;
        0, 1, 0;
        0, 1, 1;
        delim: "["
      )
    $,
  ),

  canvas({
    import draw: *

    // Nodes
    circle(((totalLength / 2) - (totalLength / 3), top), radius: 0.65, name: "alpha1")
    content("alpha1", labelCustom(x: $alpha_1$, tsize: 16pt))

    circle((totalLength / 2, top), radius: 0.65, name: "alpha2")
    content("alpha2", labelCustom(x: $alpha_2$, tsize: 16pt))

    circle(((totalLength / 2) + (totalLength / 3), top), radius: 0.65, name: "alpha3")
    content("alpha3", labelCustom(x: $alpha_3$, tsize: 16pt))

    // Items and Connections
    for i in range(1, 6) {
      rect((BLx + offset * (i - 1), BLy), (TRx + offset * (i - 1), TRy), name: "y" + str(i))
      content("y" + str(i), labelCustom(x: $y_#i$, tsize: 14pt))

      for j in range(1, 4) {
        // add arrows based on Q matrix
        let q_entry = Qmat.at(i - 1).at(j - 1)

        if q_entry == 1 {
          line(
            "alpha" + str(j),
            "y" + str(i) + ".north",
            mark: (end: ">", fill: none),
          )
        }
      }
    }
  }),
)
