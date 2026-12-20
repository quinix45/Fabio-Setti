#import "functions/cv.typ": cv, cv-thin-side, cv-with-side
#import "functions/letter.typ": letter
#import "functions/components.typ": *
#import "functions/publications.typ": publications
#import "functions/presentations.typ": presentations


#let cv-link(icon, label, url, color: rgb("#4682b4")) = {
  link(url)[
    #box(width: 1.2em, align(center, text(fill: color, size: 1.1em, fa-icon(icon))))
    #h(0.4em)
    #label
  ]
}

#show link: set text(fill: rgb("#4682b4")) // link color

#set text(lang: "en")  // Change to display date in your language

#show: cv.with(
  author: (
    firstname: "Fabio",
    lastname: "Setti",
    email: "fsetti@fordham.edu",
    position: "PhD Candidate at Fordham University",
    website: "https://fabio-setti.netlify.app",
    // github: "quinix45",
    // linkedin: "fabio-setti-0a0a85236",
    // researchgate: "",
    // scholar: "",
    //orcid: "0000-0001-8516-6939",
  ),
  profile-picture: image("headPicture.jpg"),
  accent-color: rgb("#4682b4"),
  // font-color: rgb("#333333"),
  header-color: rgb("#35414d"),
  // date: auto,
  heading-font: "Fira Sans",
  // body-font: ("Noto Sans", "Roboto"),
  body-font-size: 12pt,
  // paper-size: "us-letter",
  layout-overrides: (
    side-width: 3.5cm,
    header-padding: auto,
    header-body-gap: 5mm,
    page-margin-x: 10mm,
    page-margin-y: 15mm,
  ),
  // gdpr: false,
  // footer: auto,
)

// presentations
#let entries = yaml("presentations.yml")

// Pages 1–2: full sidebar with profile, contact, skills, and main CV content
#cv-with-side(fill-page: false, side: "right")[
  = About me
  PhD candidate in Psychometrics and Quantitative Psychology at Fordham University

  = Interests
  - Latent Variables
  - Bayesian Statistics
  - Psychometrics
  - Computational #h(1cm) Methods


  = Contact
  #contact-info()

  = Links

  #cv-link("globe", "Website", "https://fabio-setti.netlify.app")

  #cv-link("linkedin", "LinkedIn", "https://www.linkedin.com/in/fabio-setti-0a0a85236/")

  #cv-link("github", "GitHub", "https://github.com/quinix45")

  #cv-link("orcid", "ORCID", "https://orcid.org/0000-0001-8516-6939")

][
  = Education

  #entry(
    title: "PhD in Psychometrics and Quantitative Psychology",
    date: "2022 - Present",
    institution: "Fordham University",
    location: "New York, NY, USA",
    [_ABD_],
  )

  #entry(
    title: "MS in Quantitative Psychology",
    date: "2022",
    institution: "Illinois State University",
    location: "Bloomington, IL, USA",
    [],
  )

  #entry(
    title: "BS in Psychology",
    date: "2019",
    institution: "Università degli Studi di Padova",
    location: "Padova, Italy",
    [],
  )


  = Publications


  #publications(
    yaml("publications.yml"),
    highlight-authors: (
      "Setti, Fabio",
    ),
    max-authors: 10,
  )


  = Presentations

  #presentations(
    entries,
    highlight-authors: (
      "Setti, Fabio",
    ),
    max-authors: 10,
  )



  = Awards

  #entry(
    title: "Anne Anastasi Fellowship",
    date: "2026",
    institution: "Fordham University",
    location: "",
  )[
    - Academic year-long research fellowship awarded by Anne Anastasi chair of the Psychometrics and Quantitative Psychology program at Fordham University.
  ]


  = Research Experience

  #entry(
    title: "Research Assistant",
    date: "Summer 2026",
    institution: "Fordham University",
    location: "New York, NY, USA",
  )[
    - Worked on developing analyses pipeline for the Item Responses Warehouse (#link("https://itemresponsewarehouse.org")[itemresponsewarehouse.org]), a repository of publicly available data. The developed pipeline automates the analysis of around 3,000 datasets. The project is currently ongoing.

    *Supervisor:* #fa-icon("link", fill: rgb("#4682b4")) #link("https://www.fordham.edu/academics/departments/psychology/faculty-and-staff/leah-feuerstahler/")[Dr. Leah Feuerstahler]
  ]

  #entry(
    title: "Research Assistant",
    date: "Summer 2025",
    institution: "Fordham University",
    location: "New York, NY, USA",
  )[
    - Worked on methods to identify salient item-level and attribute-level covariates in
    hierarchical diagnostic classification models. The project is still ongoing and I since actively collaborate with Dr. Martinez on other projects as well.

    *Supervisor:* #fa-icon("link", fill: rgb("#4682b4")) #link("https://www.fordham.edu/academics/departments/psychology/faculty-and-staff/alfonso-j-martinez/")[Dr. Alfonso J. Martinez]
  ]


  #entry(
    title: "Research Assistant",
    date: "Summer 2023",
    institution: "Northwestern University",
    location: "Evanston, IL, USA",
  )[
    - Worked on validating SCENTinel, a quick, self-administered, test to screen for abnormal olfaction.
    *Supervisor:* #fa-icon("link", fill: rgb("#4682b4")) #link("https://www.mss.northwestern.edu/faculty/profile.html?xid=48217")[Dr. Emily H. Ho]
  ]


  = Professional Experience

  #entry(
    title: "Fordham Club on Applied Psychometrics (FCAP) President",
    date: "2024 - Present",
    institution: "Fordham University",
    location: "New York, NY, USA",
  )[
    - Providing statistical consulting for graduate students of the Psychology department
    - Organizing events to foster adoption and knowledge about quantitative research methods
    - Designed Website and online materials for department members to interface with FCAP's services
  ]

  #entry(
    title: "Editorial Assistant for Innovation in Science Teacher Education (ISTE)",
    date: "2021 - 2022",
    institution: "Illinois State University",
    location: "Bloomington, IL, USA",
  )[
    - Reviewing articles submitted for publication
    - Checking that submitted articles conform to APA guidelines
    - Uploading publication-ready articles to the WordPress ISTE website and making sure
    that formatting follows APA guidelines
  ]


  = Teaching Experience

  #entry(
    title: "Lab Instructor for PSYC 7804 (Regression with Lab, Graduate)",
    date: "2025 - 2026",
    institution: "Fordham University",
    location: "New York, NY, USA",
  )[
    - Developed materials and taught graduate regression analyses topics in the `R` programming language.
    - #fa-icon("link", fill: rgb("#4682b4")) #link(
        "https://fabio-setti.netlify.app/courses/psyc7804/",
      )[Course Materials]
  ]

  #entry(
    title: "Lab Instructor for PSYC 6802 (Intro to Psych Statistics, Graduate)",
    date: "2024 - 2025",
    institution: "Fordham University",
    location: "New York, NY, USA",
  )[
    - Developed materials and taught introductory graduate statistical analyses in the `R` programming language.
    - #fa-icon("link", fill: rgb("#4682b4")) #link(
        "https://fabio-setti.netlify.app/courses/psyc6802/",
      )[Course Materials]
  ]

  #entry(
    title: "Lab Instructor for PSYC 2401 (Memory Lab)",
    date: "2023 - 2024",
    institution: "Fordham University",
    location: "New York, NY, USA",
  )[
    - Developed materials and walked students through analyses of multiple memory experiments.
    - #fa-icon("link", fill: rgb("#4682b4")) #link(
        "https://fabio-setti.netlify.app/courses/psyc2401/",
      )[Course Materials]
  ]


  #entry(
    title: "Lab Instructor for PSYC 2000 (Intro to Statistics)",
    date: "2021 - 2022",
    institution: "Fordham University",
    location: "New York, NY, USA",
  )[
    - Taught undergraduate students basic statistical analyses in `SPSS`.
  ]

  = Workshops

  #entry(
    title: "High Performance Computing (HPC) Cluster Workshop",
    date: "2025",
    institution: "Fordham University",
    location: "New York, NY, USA",
  )[
    - The workshop introduced #link("https://www.fordham.edu/academics/research/office-of-research/initiatives-and-infrastructure/internal-funding-opportunities/high-performance-computing/")[Fordham’s High Performance Computing (HPC) Cluster]  as a computational resource to assist with research projects. The workshop included steps to access the HPC as well as a practical demonstration on how to use the HPC to run code scripts. Both students and professors from the Psychology, Biology, and Economics departments at Fordham University attended.
  ]

  #entry(
    title: "Undergraduate R Workshop (Part 1)",
    date: "2024",
    institution: "Fordham University",
    location: "New York, NY, USA",
  )[
    - A workshop for undergraduate Psychology students at Fordham University aimed at introducing the R programming language and some of its uses for psychological research.
    - #fa-icon("link", fill: rgb("#4682b4")) #link(
        "https://raw.githack.com/quinix45/Undergraduate-R-Workshop/main/Presetnation%20files/Undergraduate%20R%20workshop.html#/title-slide",
      )[Slides]
  ]
  #entry(
    title: "Intro to R Workshop",
    date: "2023",
    institution: "Fordham University",
    location: "New York, NY, USA",
  )[
    - The workshop introduced the basics of the R programming language, data cleaning, data visualization, and fundamental statistical analyses to graduate students at Fordham University.
  ]

]




