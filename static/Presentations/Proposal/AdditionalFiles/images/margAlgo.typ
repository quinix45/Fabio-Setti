#import "@preview/cetz:0.5.2": *

#set page(width: 775pt, height: 565pt, margin: 5pt)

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

// variables

#let radiusDefault = 0.5
#let sizeSquareDefault = 0.65
#let attFont = 14pt
#let itemFont = 12pt


// actual elements

#canvas({
  import draw: *

  content((3, 3), labelCustom([*HDCM Model*], tsize: attFont))

  // HDCM
  // attributes

  circle((0, -2), radius: radiusDefault, name: "alpha1")
  content("alpha1", labelCustom($alpha_1$, tsize: attFont))

  circle((2, -2), radius: radiusDefault, name: "alpha2")
  content("alpha2", labelCustom($alpha_2$, tsize: attFont))

  circle((4, -0.5), radius: radiusDefault, name: "alpha3")
  content("alpha3", labelCustom($alpha_3$, tsize: attFont))

  circle((4, -3.5), radius: radiusDefault, name: "alpha4")
  content("alpha4", labelCustom($alpha_4$, tsize: attFont))

  circle((6, -2), radius: radiusDefault, name: "alpha5")
  content("alpha5", labelCustom($alpha_5$, tsize: attFont))

  // items
  centered-rect((0, 0.25), width: sizeSquareDefault, height: sizeSquareDefault, anchor: "center", name: "y1")
  content("y1", labelCustom($y_1$, tsize: itemFont))

  centered-rect((2, 0.25), width: sizeSquareDefault, height: sizeSquareDefault, anchor: "center", name: "y2")
  content("y2", labelCustom($y_2$, tsize: itemFont))

  centered-rect((3.5, 1.75), width: sizeSquareDefault, height: sizeSquareDefault, anchor: "center", name: "y3")
  content("y3", labelCustom($y_3$, tsize: itemFont))

  centered-rect((4.5, 1.75), width: sizeSquareDefault, height: sizeSquareDefault, anchor: "center", name: "y4")
  content("y4", labelCustom($y_4$, tsize: itemFont))

  centered-rect((4, -5.5), width: sizeSquareDefault, height: sizeSquareDefault, anchor: "center", name: "y5")
  content("y5", labelCustom($y_5$, tsize: itemFont))

  centered-rect((8, -2), width: sizeSquareDefault, height: sizeSquareDefault, anchor: "center", name: "y6")
  content("y6", labelCustom($y_6$, tsize: itemFont))

  // edges
  line("alpha1", "alpha2", mark: (end: ">", fill: black))
  line("alpha2", "alpha3", mark: (end: ">", fill: black))
  line("alpha2", "alpha4", mark: (end: ">", fill: black))
  line("alpha3", "alpha5", mark: (end: ">", fill: black))
  line("alpha4", "alpha5", mark: (end: ">", fill: black))

  // ladings
  line("alpha1", "y1.south", mark: (end: ">", fill: none))
  line("alpha2", "y2.south", mark: (end: ">", fill: none))
  line("alpha2", "y3.south", mark: (end: ">", fill: none))
  line("alpha3", "y3.south", mark: (end: ">", fill: none))
  line("alpha3", "y4.south", mark: (end: ">", fill: none))
  line("alpha4", "y5.north", mark: (end: ">", fill: none))
  line("alpha5", "y6.west", mark: (end: ">", fill: none))

  // Junction tree
  content((17, 3), labelCustom([*Junction Tree*], tsize: attFont))

  circle((12, 0), radius: (1.1, 0.6), name: "C1")
  content("C1", labelCustom($alpha_1, alpha_2$, tsize: attFont))

  centered-rect((14.5, 0), width: 0.75, height: 0.75, anchor: "center", name: "S12")
  content("S12", labelCustom($alpha_2$, tsize: itemFont))

  circle((17, 0), radius: (1.3, 0.6), name: "C2")
  content("C2", labelCustom($alpha_2, alpha_3, alpha_4$, tsize: attFont))

  centered-rect((20, 0), width: 1.35, height: 0.75, anchor: "center", name: "S23")
  content("S23", labelCustom($alpha_3, alpha_4$, tsize: itemFont))

  circle((23, 0), radius: (1.3, 0.6), name: "C3")
  content("C3", labelCustom($alpha_3, alpha_4, alpha_5$, tsize: attFont))

  line("C1", "S12")
  line("S12", "C2")
  line("C2", "S23")
  line("S23", "C3")

  // clique potentials
  content((15.6, -2.5), labelCustom(
    [$psi_C_1 (alpha_1, alpha_2) = P(alpha_1)P(alpha_2 | alpha_1)P(y_1 | alpha_1)$],
    tsize: attFont,
  ))
  content((18, -3.5), labelCustom(
    [$psi_C_2 (alpha_2, alpha_3, alpha_4) = P(alpha_3 | alpha_2)P(alpha_4 | alpha_2)P(y_2 | alpha_2)P(y_3 | alpha_2, alpha_3)$],
    tsize: attFont,
  ))
  content((18, -4.5), labelCustom(
    [$psi_C_3 (alpha_3, alpha_4, alpha_5) = P(alpha_5 | alpha_3, alpha_4)P(y_4 | alpha_3)P(y_5 | alpha_4)P(y_6 | alpha_5)$],
    tsize: attFont,
  ))

  // marg order one
  content((5.25, -7.5), labelCustom(
    [
      - $C_1 arrow C_2 arrow C_3: cal(M) = lr({{alpha_1}, {alpha_2}, {alpha_3, alpha_4, alpha_5}}, size: #150%), C_(cal(R) = C_3)$
    ],
    tsize: attFont,
  ))

  content((15.25, -7.5), labelCustom(
    [$N_("summations"): 2^1 + 2^1 + 2^3 = 12$],
    tsize: attFont,
  ))

  content((3, -9), labelCustom(
    [$omega_(1 arrow 2)(alpha_2) = limits(sum)_(alpha_1) psi_C_1 (alpha_1, alpha_2)$],
    tsize: attFont,
  ))

  content((11, -9), labelCustom(
    [$omega_(2 arrow 3)(alpha_3, alpha_4) = limits(sum)_(alpha_2) omega_(1 arrow 2)(alpha_2) psi_C_2 (alpha_2, alpha_3, alpha_4)$],
    tsize: attFont,
  ))

  content((21, -9), labelCustom(
    [$P(bold(y)) = limits(sum)_(alpha_3, alpha_4, alpha_5) omega_(2 arrow 3)(alpha_3, alpha_4) psi_C_3 (alpha_3, alpha_4, alpha_5)$],
    tsize: attFont,
  ))

  // marg order 2

  content((5.25, -10.5), labelCustom(
    [
      - $C_3 arrow C_2 arrow C_1: cal(M) = lr({{alpha_5}, {alpha_3, alpha_4}, {alpha_1, alpha_2}}, size: #150%), C_(cal(R) = C_1)$
    ],
    tsize: attFont,
  ))

  content((15.25, -10.5), labelCustom(
    [$N_("summations"): 2^1 + 2^2 + 2^2 = 10$],
    tsize: attFont,
  ))

  content((4, -12), labelCustom(
    [$omega_(3 arrow 2)(alpha_3, alpha_4) = limits(sum)_(alpha_5) psi_C_3 (alpha_3, alpha_4, alpha_5)$],
    tsize: attFont,
  ))

  content((13, -12), labelCustom(
    [$omega_(2 arrow 1)(alpha_2) = limits(sum)_(alpha_3, alpha_4) omega_(3 arrow 2)(alpha_3, alpha_4) psi_C_2 (alpha_2, alpha_3, alpha_4)$],
    tsize: attFont,
  ))

  content((22, -12), labelCustom(
    [$P(bold(y)) = limits(sum)_(alpha_1, alpha_2) omega_(2 arrow 1)(alpha_2) psi_C_1 (alpha_1, alpha_2)$],
    tsize: attFont,
  ))

  // marg order 3

  content((5.25, -13.5), labelCustom(
    [
      - $C_1 arrow C_2 arrow.l C_3: cal(M) = lr({{alpha_1}, {alpha_5}, {alpha_2, alpha_3, alpha_4}}, size: #150%), C_(cal(R) = C_2)$
    ],
    tsize: attFont,
  ))

  content((15.25, -13.5), labelCustom(
    [$N_("summations"): 2^1 + 2^1 + 2^3 = 12$],
    tsize: attFont,
  ))

  content((3.25, -15), labelCustom(
    [$omega_(1 arrow 2)(alpha_2) = limits(sum)_(alpha_1) psi_C_1 (alpha_1, alpha_2)$],
    tsize: attFont,
  ))

  content((10.2, -15), labelCustom(
    [$omega_(3 arrow 2)(alpha_3, alpha_4) = limits(sum)_(alpha_5) psi_C_3 (alpha_3, alpha_4, alpha_5)$],
    tsize: attFont,
  ))

  content((20, -15), labelCustom(
    [$P(bold(y)) = limits(sum)_(alpha_2, alpha_3, alpha_4) omega_(1 arrow 2)(alpha_2) omega_(3 arrow 2)(alpha_3, alpha_4) psi_C_2 (alpha_2, alpha_3, alpha_4)$],
    tsize: attFont,
  ))
})
