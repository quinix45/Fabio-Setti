#import "@preview/cetz:0.5.2": *

#set page(width: 620pt, height: 345pt, margin: 5pt)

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


#let offset = 7.5


#canvas({
  import draw: *

  // first graph

  content((-3, -10.5), labelCustom([(a)], tsize: 14pt))

  circle((0, 0), radius: 0.65, name: "alpha1")
  circle((-2, -3), radius: 0.65, name: "alpha2")
  circle((2, -3), radius: 0.65, name: "alpha3")
  circle((0, -6), radius: 0.65, name: "alpha4")
  circle((0, -9), radius: 0.65, name: "alpha5")

  content("alpha1", labelCustom($alpha_1$, tsize: 16pt))
  content("alpha2", labelCustom($alpha_2$, tsize: 16pt))
  content("alpha3", labelCustom($alpha_3$, tsize: 16pt))
  content("alpha4", labelCustom($alpha_4$, tsize: 16pt))
  content("alpha5", labelCustom($alpha_5$, tsize: 16pt))

  line("alpha1", "alpha2", mark: (end: ">", fill: black))
  line("alpha1", "alpha3", mark: (end: ">", fill: black))
  line("alpha2", "alpha4", mark: (end: ">", fill: black))
  line("alpha3", "alpha4", mark: (end: ">", fill: black))
  line("alpha4", "alpha5", mark: (end: ">", fill: black))

  // second graph

  content((-3 + offset, -10.5), labelCustom([(b)], tsize: 14pt))

  circle((0 + offset, 0), radius: 0.65, name: "alpha1E1")
  circle((-2 + offset, -3), radius: 0.65, name: "alpha2E1")
  circle((2 + offset, -3), radius: 0.65, name: "alpha3E1")
  circle((0 + offset, -6), radius: 0.65, name: "alpha4E1", fill: rgb("#4f4f5e80"))
  circle((0 + offset, -9), radius: 0.65, name: "alpha5E1")

  content("alpha1E1", labelCustom($alpha_1$, tsize: 16pt))
  content("alpha2E1", labelCustom($alpha_2$, tsize: 16pt))
  content("alpha3E1", labelCustom($alpha_3$, tsize: 16pt))
  content("alpha4E1", labelCustom($alpha_4$, tsize: 16pt))
  content("alpha5E1", labelCustom($alpha_5$, tsize: 16pt))

  line("alpha1E1", "alpha2E1")
  line("alpha1E1", "alpha3E1")
  line("alpha2E1", "alpha5E1", stroke: (dash: "dashed"))
  line("alpha3E1", "alpha5E1", stroke: (dash: "dashed"))
  line("alpha3E1", "alpha2E1", stroke: (dash: "dashed"))

  // third graph

  content((-3 + offset * 2, -10.5), labelCustom([(c)], tsize: 14pt))

  circle((0 + offset * 2, 0), radius: 0.65, name: "alpha1E2")
  circle((-2 + offset * 2, -3), radius: 0.65, name: "alpha2E2")
  circle((2 + offset * 2, -3), radius: 0.65, name: "alpha3E2")
  circle((0 + offset * 2, -6), radius: 0.65, name: "alpha4E2")
  circle((0 + offset * 2, -9), radius: 0.65, name: "alpha5E2", fill: rgb("#4f4f5e80"))

  content("alpha1E2", labelCustom($alpha_1$, tsize: 16pt))
  content("alpha2E2", labelCustom($alpha_2$, tsize: 16pt))
  content("alpha3E2", labelCustom($alpha_3$, tsize: 16pt))
  content("alpha4E2", labelCustom($alpha_4$, tsize: 16pt))
  content("alpha5E2", labelCustom($alpha_5$, tsize: 16pt))

  line("alpha1E2", "alpha2E2")
  line("alpha1E2", "alpha3E2")
  line("alpha2E2", "alpha4E2")
  line("alpha3E2", "alpha4E2")
})


