#import "@preview/cetz:0.5.2": *

#set page(width: 450pt, height: 375pt, margin: 5pt)

// custom function for text size of label
#let labelCustom(body, tsize: 12pt, font: "Times New Roman") = {
  set text(size: tsize, font: font)
  body
}

// square function
#let centered-rect(center, width: 2pt, height: none, ..args) = {
  let h = if height == none { width } else { height }
  let hw = width / 2
  let hh = h / 2
  draw.rect(
    (rel: (-hw, -hh), to: center),
    (rel: (hw, hh), to: center),
    ..args,
  )
}


// actual elements


#grid(
  columns: (1fr, 3fr),
  gutter: 2pt,
  align: horizon + center,

  // Left Side: Math Matrix

  text(
    size: 14pt,
    [
      #linebreak()
      #linebreak()
      $
        bold(A) = mat(
          0, 1, 1, 0;
          0, 0, 0, 1;
          0, 0, 0, 1;
          0, 0, 0, 0;
          delim: "["
        )
      $

      $
        bold(Q) = mat(
          1, 0, 1, 0;
          0, 1, 1, 0;
          1, 0, 0, 0;
          0, 1, 0, 0;
          0, 1, 1, 0;
          0, 1, 1, 0;
          0, 1, 1, 0;
          delim: "["
        )
      $],
  ),

  canvas({
    import draw: *

    // attributes
    circle((0, 0), radius: 0.65, name: "alpha1")
    content("alpha1", labelCustom($alpha_1$, tsize: 16pt))

    circle((-2, -3.5), radius: 0.65, name: "alpha2")
    content("alpha2", labelCustom($alpha_2$, tsize: 16pt))

    circle((2, -3.5), radius: 0.65, name: "alpha3")
    content("alpha3", labelCustom($alpha_3$, tsize: 16pt))

    circle((0, -6.5), radius: 0.65, name: "alpha4")
    content("alpha4", labelCustom($alpha_4$, tsize: 16pt))

    // items
    centered-rect((-0.75, 2.25), width: 0.8, height: 0.8, anchor: "center", name: "y1")
    content("y1", labelCustom($y_1$, tsize: 14pt))

    centered-rect((0.75, 2.25), width: 0.8, height: 0.8, anchor: "center", name: "y2")
    content("y2", labelCustom($y_2$, tsize: 14pt))

    centered-rect((-4.25, -2.75), width: 0.8, height: 0.8, anchor: "center", name: "y3")
    content("y3", labelCustom($y_3$, tsize: 14pt))

    centered-rect((-4.25, -4.25), width: 0.8, height: 0.8, anchor: "center", name: "y4")
    content("y4", labelCustom($y_4$, tsize: 14pt))

    centered-rect((4.25, -2.75), width: 0.8, height: 0.8, anchor: "center", name: "y5")
    content("y5", labelCustom($y_5$, tsize: 14pt))

    centered-rect((4.25, -4.25), width: 0.8, height: 0.8, anchor: "center", name: "y6")
    content("y6", labelCustom($y_6$, tsize: 14pt))

    centered-rect((-0.75, -8.75), width: 0.8, height: 0.8, anchor: "center", name: "y7")
    content("y7", labelCustom($y_7$, tsize: 14pt))

    centered-rect((0.75, -8.75), width: 0.8, height: 0.8, anchor: "center", name: "y8")
    content("y8", labelCustom($y_8$, tsize: 14pt))

    // edges
    line("alpha1", "alpha2", mark: (end: ">", fill: black))
    line("alpha1", "alpha3", mark: (end: ">", fill: black))
    line("alpha2", "alpha4", mark: (end: ">", fill: black))
    line("alpha3", "alpha4", mark: (end: ">", fill: black))

    // ladings
    line("alpha1", "y1.south", mark: (end: ">", fill: none))
    line("alpha1", "y2.south", mark: (end: ">", fill: none))
    line("alpha1", "y3.east", mark: (end: ">", fill: none))
    line("alpha2", "y3.east", mark: (end: ">", fill: none))
    line("alpha2", "y4.east", mark: (end: ">", fill: none))
    line("alpha3", "y5.west", mark: (end: ">", fill: none))
    line("alpha3", "y6.west", mark: (end: ">", fill: none))
    line("alpha3", "y8.north", mark: (end: ">", fill: none))
    line("alpha4", "y7.north", mark: (end: ">", fill: none))
    line("alpha4", "y8.north", mark: (end: ">", fill: none))
  }),
)
