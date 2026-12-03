#import "@preview/cetz:0.5.2": *

#set page(width: 100pt, height: 240pt, margin: 5pt)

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

#canvas({
  import draw: *

  circle((1, 1), radius: 0.65, fill: none, stroke: (paint: black, thickness: 1pt), name: "alpha1")
  content("alpha1", labelCustom($alpha_1$, tsize: 18pt))

  circle((1, -2), radius: 0.65, fill: none, stroke: (paint: black, thickness: 1pt), name: "alpha2")
  content("alpha2", labelCustom($alpha_2$, tsize: 18pt))

  circle((1, -5), radius: 0.65, fill: none, stroke: (paint: black, thickness: 1pt), name: "alpha3")
  content("alpha3", labelCustom($alpha_3$, tsize: 18pt))

  centered-rect((3.25, 1), width: 0.8, height: 0.8, anchor: "center", name: "y1")
  content("y1", labelCustom($y_1$, tsize: 14pt))

  centered-rect((3.25, -2), width: 0.8, height: 0.8, anchor: "center", name: "y2")
  content("y2", labelCustom($y_2$, tsize: 14pt))

  centered-rect((3.25, -5), width: 0.8, height: 0.8, anchor: "center", name: "y3")
  content("y3", labelCustom($y_3$, tsize: 14pt))

  line("alpha1", "alpha2", mark: (end: ">", fill: black))
  line("alpha2", "alpha3", mark: (end: ">", fill: black))

  line("alpha1", "y1", mark: (end: ">", fill: none))
  line("alpha2", "y2", mark: (end: ">", fill: none))
  line("alpha3", "y3", mark: (end: ">", fill: none))
})
