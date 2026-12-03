#import "@preview/cetz:0.5.2": *

#set page(width: 520pt, height: 250pt, margin: 5pt)

// custom function for text size of label
#let labelCustom(body, tsize: 12pt, font: "Times New Roman") = {
  set text(size: tsize, font: font)
  body
}



#canvas({
  import draw: *

  // Linear
  circle((-1.5, 1), radius: 0.65, name: "alpha1")
  content("alpha1", labelCustom($alpha_1$, tsize: 16pt))

  circle((-1.5, -2), radius: 0.65, name: "alpha2")
  content("alpha2", labelCustom($alpha_2$, tsize: 16pt))

  circle((-1.5, -5), radius: 0.65, name: "alpha3")
  content("alpha3", labelCustom($alpha_4$, tsize: 16pt))

  content((-3.25, -6.5), labelCustom([(a)], tsize: 14pt))

  line("alpha1", "alpha2", mark: (end: ">", fill: black))
  line("alpha2", "alpha3", mark: (end: ">", fill: black))

  // Common cause

  circle((5, -2), radius: 0.65, name: "alpha1CC")
  content("alpha1CC", labelCustom($alpha_1$, tsize: 16pt))

  circle((3.5, -5), radius: 0.65, name: "alpha2CC")
  content("alpha2CC", labelCustom($alpha_2$, tsize: 16pt))

  circle((6.5, -5), radius: 0.65, name: "alpha3CC")
  content("alpha3CC", labelCustom($alpha_3$, tsize: 16pt))

  content((2, -6.5), labelCustom([(b)], tsize: 14pt))

  line("alpha1CC", "alpha2CC", mark: (end: ">", fill: black))
  line("alpha1CC", "alpha3CC", mark: (end: ">", fill: black))

  // Common Effect

  circle((10, -2), radius: 0.65, name: "alpha1CE")
  content("alpha1CE", labelCustom($alpha_2$, tsize: 16pt))

  circle((13, -2), radius: 0.65, name: "alpha2CE")
  content("alpha2CE", labelCustom($alpha_3$, tsize: 16pt))

  circle((11.5, -5), radius: 0.65, name: "alpha3CE")
  content("alpha3CE", labelCustom($alpha_4$, tsize: 16pt))

  content((9.5, -6.5), labelCustom([(c)], tsize: 14pt))

  line("alpha1CE", "alpha3CE", mark: (end: ">", fill: black))
  line("alpha2CE", "alpha3CE", mark: (end: ">", fill: black))
})
