#import "@preview/cetz:0.5.2": *

#set page(width: 50pt, height: 240pt, margin: 5pt)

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

  line("alpha1", "alpha2", mark: (end: ">", fill: black))
  line("alpha2", "alpha3", mark: (end: ">", fill: black))
})
