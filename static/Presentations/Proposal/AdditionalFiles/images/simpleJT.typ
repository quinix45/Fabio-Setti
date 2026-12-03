#import "@preview/cetz:0.5.2": *

#set page(width: 300pt, height: 200pt, margin: 5pt)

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

#let radiusBase = 0.5
#let offset = 6.5


#canvas({
  import draw: *

  // panel A
  content((-2, -5.5), labelCustom([(a)], tsize: 12pt))

  circle((0, 0), radius: radiusBase, name: "alpha1")
  circle((0, -2), radius: radiusBase, name: "alpha2")
  circle((0, -4), radius: radiusBase, name: "alpha3")

  content("alpha1", labelCustom($alpha_1$, tsize: 12pt))
  content("alpha2", labelCustom($alpha_2$, tsize: 12pt))
  content("alpha3", labelCustom($alpha_3$, tsize: 12pt))

  line("alpha1", "alpha2", mark: (end: ">", fill: black))
  line("alpha2", "alpha3", mark: (end: ">", fill: black))

  // panel B
  content((3.5, -5.5), labelCustom([(b)], tsize: 12pt))
  circle((6, 0), radius: (0.75, 0.6), name: "C1")
  centered-rect((6, -2), width: 0.75, height: 0.75, anchor: "center", name: "S12")
  circle((6, -4), radius: (0.75, 0.6), name: "C2")

  content("C1", labelCustom($alpha_1, alpha_2$, tsize: 12pt))
  content("S12", labelCustom($alpha_2$, tsize: 12pt))
  content("C2", labelCustom($alpha_2, alpha_3$, tsize: 12pt))
  line("C1", "S12")
  line("C2", "S12")
})
