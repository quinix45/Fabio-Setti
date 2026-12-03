#import "@preview/cetz:0.5.2": *

#set page(width: 570pt, height: 395pt, margin: 5pt)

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

  content((-3, -12), labelCustom([(a)], tsize: 12pt))

  circle((0, -2.5), radius: 0.65, name: "alpha1a")
  content("alpha1a", labelCustom($alpha_1$, tsize: 16pt))

  circle((0, -6.25), radius: 0.65, name: "alpha2a")
  content("alpha2a", labelCustom($alpha_2$, tsize: 16pt))

  circle((0, -10), radius: 0.65, name: "alpha3a")
  content("alpha3a", labelCustom($alpha_3$, tsize: 16pt))

  line("alpha1a", "alpha2a", mark: (end: ">", fill: black))
  line("alpha2a", "alpha3a", mark: (end: ">", fill: black))

  // panel b (Moralized DAG)

  content((offset - 3, -12), labelCustom([(b)], tsize: 12pt))

  circle((0 + offset, -2.5), radius: 0.65, name: "alpha1b")
  content("alpha1b", labelCustom($alpha_1$, tsize: 16pt))

  circle((0 + offset, -5), radius: 0.65, name: "alpha2b")
  content("alpha2b", labelCustom($alpha_2$, tsize: 16pt))

  circle((2 + offset, -7.5), radius: 0.65, name: "alpha3b")
  content("alpha3b", labelCustom($alpha_3$, tsize: 16pt))

  circle((-2 + offset, -7.5), radius: 0.65, name: "alpha4b")
  content("alpha4b", labelCustom($alpha_4$, tsize: 16pt))

  circle((0 + offset, -10), radius: 0.65, name: "alpha5b")
  content("alpha5b", labelCustom($alpha_5$, tsize: 16pt))

  line("alpha1b", "alpha2b", mark: (end: ">", fill: black))
  line("alpha2b", "alpha3b", mark: (end: ">", fill: black))
  line("alpha2b", "alpha4b", mark: (end: ">", fill: black))
  line("alpha3b", "alpha5b", mark: (end: ">", fill: black))
  line("alpha4b", "alpha5b", mark: (end: ">", fill: black))

  // Junction Tree

  content(((offset * 1.9) - 2.5, -12), labelCustom([(c)], tsize: 12pt))

  circle((0 + offset * 2, 0), radius: 0.65, name: "alpha1c")
  content("alpha1c", labelCustom($alpha_1$, tsize: 16pt))

  circle((0 + offset * 2, -2), radius: 0.65, name: "alpha2c")
  content("alpha2c", labelCustom($alpha_2$, tsize: 16pt))

  circle((2 + offset * 2, -4), radius: 0.65, name: "alpha3c")
  content("alpha3c", labelCustom($alpha_3$, tsize: 16pt))

  circle((-2 + offset * 2, -4), radius: 0.65, name: "alpha4c")
  content("alpha4c", labelCustom($alpha_4$, tsize: 16pt))

  circle((0 + offset * 2, -6), radius: 0.65, name: "alpha5c")
  content("alpha5c", labelCustom($alpha_5$, tsize: 16pt))

  circle((2 + offset * 2, -8), radius: 0.65, name: "alpha6c")
  content("alpha6c", labelCustom($alpha_6$, tsize: 16pt))

  circle((-2 + offset * 2, -8), radius: 0.65, name: "alpha7c")
  content("alpha7c", labelCustom($alpha_7$, tsize: 16pt))

  circle((0 + offset * 2, -10), radius: 0.65, name: "alpha8c")
  content("alpha8c", labelCustom($alpha_8$, tsize: 16pt))

  line("alpha1c", "alpha2c", mark: (end: ">", fill: black))
  line("alpha2c", "alpha3c", mark: (end: ">", fill: black))
  line("alpha2c", "alpha4c", mark: (end: ">", fill: black))
  line("alpha3c", "alpha5c", mark: (end: ">", fill: black))
  line("alpha4c", "alpha5c", mark: (end: ">", fill: black))
  line("alpha5c", "alpha6c", mark: (end: ">", fill: black))
  line("alpha5c", "alpha7c", mark: (end: ">", fill: black))
  line("alpha7c", "alpha8c", mark: (end: ">", fill: black))
  line("alpha6c", "alpha8c", mark: (end: ">", fill: black))
})
