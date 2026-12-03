#import "@preview/cetz:0.5.2": *

#set page(width: 530pt, height: 395pt, margin: 5pt)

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

#let offset = 6.5

#canvas({
  import draw: *

  // panel a (HDCM)

  content((-3, -9), labelCustom([(a)], tsize: 12pt))

  circle((0, 0), radius: 0.65, name: "alpha1")
  content("alpha1", labelCustom($alpha_1$, tsize: 16pt))

  circle((0, -2.5), radius: 0.65, name: "alpha2")
  content("alpha2", labelCustom($alpha_2$, tsize: 16pt))

  circle((2, -5), radius: 0.65, name: "alpha3")
  content("alpha3", labelCustom($alpha_3$, tsize: 16pt))

  circle((-2, -5), radius: 0.65, name: "alpha4")
  content("alpha4", labelCustom($alpha_4$, tsize: 16pt))

  circle((0, -7.5), radius: 0.65, name: "alpha5")
  content("alpha5", labelCustom($alpha_5$, tsize: 16pt))

  line("alpha1", "alpha2", mark: (end: ">", fill: black))
  line("alpha2", "alpha3", mark: (end: ">", fill: black))
  line("alpha2", "alpha4", mark: (end: ">", fill: black))
  line("alpha3", "alpha5", mark: (end: ">", fill: black))
  line("alpha4", "alpha5", mark: (end: ">", fill: black))

  // panel b (Moralized DAG)

  content((offset - 3, -9), labelCustom([(b)], tsize: 12pt))

  circle((offset, 0), radius: 0.65, name: "alpha1m")
  content("alpha1m", labelCustom($alpha_1$, tsize: 16pt))

  circle((offset, -2.5), radius: 0.65, name: "alpha2m")
  content("alpha2m", labelCustom($alpha_2$, tsize: 16pt))

  circle((2 + offset, -5), radius: 0.65, name: "alpha3m")
  content("alpha3m", labelCustom($alpha_3$, tsize: 16pt))

  circle((-2 + offset, -5), radius: 0.65, name: "alpha4m")
  content("alpha4m", labelCustom($alpha_4$, tsize: 16pt))

  circle((offset, -7.5), radius: 0.65, name: "alpha5m")
  content("alpha5m", labelCustom($alpha_5$, tsize: 16pt))

  line("alpha1m", "alpha2m")
  line("alpha2m", "alpha3m")
  line("alpha2m", "alpha4m")
  line("alpha3m", "alpha5m")
  line("alpha3m", "alpha4m") // additional connection because of both parents of alpha5
  line("alpha4m", "alpha5m")

  // Junction Tree

  content(((offset * 1.9) - 2.5, -9), labelCustom([(c)], tsize: 12pt))

  circle((offset * 1.9, 0 + 2.5), radius: (1.25, 0.8), name: "c1")
  content("c1", labelCustom($alpha_1, alpha_2$, tsize: 16pt))

  centered-rect((offset * 1.9, -2.5 + 2.5), width: 1, height: 1, anchor: "center", name: "s12")
  content("s12", labelCustom($alpha_2$, tsize: 16pt))

  circle((offset * 1.9, -5 + 2.5), radius: (1.5, 0.8), name: "c2")
  content("c2", labelCustom($alpha_2, alpha_3, alpha_4$, tsize: 16pt))

  centered-rect((offset * 1.9, -7.5 + 2.5), width: 2, height: 1, anchor: "center", name: "s23")
  content("s23", labelCustom($alpha_3, alpha_4$, tsize: 16pt))

  circle((offset * 1.9, -10 + 2.5), radius: (1.5, 0.8), name: "c3")
  content("c3", labelCustom($alpha_3, alpha_4, alpha_5$, tsize: 16pt))

  line("c1", "s12")
  line("s12", "c2")
  line("c2", "s23")
  line("s23", "c3")
})
