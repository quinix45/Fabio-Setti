#import "state.typ": ENTRY_CONTENT_FONT_SIZE_SCALE, ENTRY_DATE_FONT_SIZE_SCALE, ENTRY_LEFT_COLUMN_WIDTH, __st-theme
#import "publications.typ": __author-highlighted, __author-matches, __author-name, __format-author

#import "@preview/fontawesome:0.6.2": fa-icon


/// Formats a conference presentation entry.
///
/// -> content
#let __format-presentation-entry(
  /// Presentation data.
  /// -> dictionary
  pub,
  /// Canonical author names to highlight.
  /// -> array
  highlight-authors,
  /// Maximum number of author slots before et al.
  /// -> int
  max-authors,
) = {
  // Make sure author is an array
  if type(pub.author) == str {
    pub.author = (pub.author,)
  }

  let highlighted-authors = highlight-authors.map(a => __author-name(
    a,
    pub.__id,
  ))

  let corresponding = pub.at("corresponding-author", default: none)

  let n-shown = calc.min(max-authors, pub.author.len())

  let corr-author = pub.author.find(a => __author-matches(
    a,
    corresponding,
    pub_id: pub.__id,
  ))

  let authors-truncated = pub.author.len() > n-shown

  let shown-authors = if (
    max-authors > 0
      and authors-truncated
      and corr-author != none
      and __author-highlighted(corr-author, highlighted-authors, pub.__id)
      and not pub
        .author
        .slice(0, n-shown)
        .any(
          a => __author-matches(a, corresponding, pub_id: pub.__id),
        )
  ) {
    (
      ..pub.author.slice(0, max-authors - 1),
      corr-author,
    )
  } else {
    pub.author.slice(0, n-shown)
  }

  // Format authors
  for (i, author) in shown-authors.enumerate() {
    let author-display = __format-author(author, pub.__id)

    let author-highlighted = __author-highlighted(
      author,
      highlighted-authors,
      pub.__id,
    )

    if author-highlighted {
      text(weight: "medium", author-display)
    } else {
      author-display
    }

    if (
      __author-matches(author, corresponding, pub_id: pub.__id) and author-highlighted
    ) {
      super[#text(weight: "bold")[†]]
    }

    if i < shown-authors.len() - 1 {
      if i == shown-authors.len() - 2 and not authors-truncated {
        [, & ]
      } else {
        [, ]
      }
    }
  }

  if authors-truncated {
    [, _et al_]
  }

  // Year and presentation title
  // Format presentation date
  let date-str = str(pub.date)
  let date-parts = date-str.split("/")

  let start-date = date-parts.at(0)
  let end-date = date-parts.at(1, default: "")

  let start-parts = start-date.split("-")

  let year = start-parts.at(0)
  let month-number = int(start-parts.at(1, default: "1"))
  let day = start-parts.at(2, default: "")

  let months = (
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December",
  )

  let month = months.at(month-number - 1)

  if end-date != "" {
    let end-parts = end-date.split("-")
    let end-day = end-parts.at(2, default: "")

    [ (#year, #month #day–#end-day). ]
  } else if day != "" {
    [ (#year, #month #day). ]
  } else {
    [ (#year). ]
  }

  // Symposium information
  if "symposium-title" in pub and pub.at("symposium-title") != none {
    [ _#pub.at("symposium-title")_]
  }

  // Chair
  if "chair" in pub and pub.at("chair") != none {
    let chairs = pub.chair.map(a => __format-author(a, pub.__id))

    [, #chairs.join(", ") (chair)]
  }

  // Discussant
  if "discussant" in pub and pub.at("discussant") != none {
    let discussants = pub.discussant.map(a => __format-author(a, pub.__id))

    [, #discussants.join(", ") (discussant)]
  }

  [ _#pub.title.replace(regex("[{}]"), "")_]

  // Presentation type
  if "genre" in pub and pub.genre != none {
    [ [#pub.genre]]
  }

  // Conference information
  if "parent" in pub and pub.parent != none {
    let parent = pub.parent

    if "title" in parent and parent.title != none {
      [, #parent.title.replace(regex("[{}]"), "")]
    }

    if "location" in parent and parent.location != none {
      [. #parent.location]
    }
  }

  // Optional URL
  if "url" in pub and pub.url != none and type(pub.url) == str {
    [. #link(pub.url)[
        #h(4pt) #fa-icon("link")
        Slides
      ]]
  }

  []
}


/// Displays presentations belonging to a specific year.
///
/// -> content
#let __format-presentations-year(
  /// Presentations belonging to one year bucket.
  /// -> array
  presentations-year,
  /// Canonical author names to highlight.
  /// -> array
  highlight-authors,
  /// Maximum number of author slots per entry.
  /// -> int
  max-authors,
) = (
  for presentation in presentations-year {
    block([
      #set text(size: ENTRY_CONTENT_FONT_SIZE_SCALE * 1em)
      #__format-presentation-entry(
        presentation,
        highlight-authors,
        max-authors,
      )
    ])
  }
)


/// Displays presentations grouped by year from a Hayagriva YAML file.
///
/// -> content
#let presentations(
  /// Presentation data loaded from YAML.
  /// -> dictionary
  yaml-data,
  /// Canonical author names to highlight.
  /// -> array
  highlight-authors: (),
  /// Maximum number of author slots per entry.
  /// -> int
  max-authors: 10,
  /// Whether to display years in reverse order.
  /// -> bool
  reverse-order: true,
  /// Only include presentations with these YAML keys. `auto` means all keys.
  /// -> array | auto
  keys: auto,
  /// Exclude presentations with these YAML keys.
  /// -> array
  exclude-keys: (),
  /// Only include presentations from these years (strings or ints).
  /// -> array | auto
  years: auto,
  /// Exclude presentations from these years (strings or ints).
  /// -> array
  exclude-years: (),
  /// Skip this many presentations after filtering (in display order).
  /// -> int
  offset: 0,
  /// Maximum number of presentations to display after filtering/offset. `none` means no limit.
  /// -> int | none
  limit: none,
) = (
  context {
    let theme = __st-theme.final()
    let presentations-by-year = (:)
    let selected-keys = if keys == auto { auto } else { keys.map(k => str(k)) }
    let excluded-keys = exclude-keys.map(k => str(k))
    let selected-years = if years == auto { auto } else { years.map(y => str(y)) }
    let excluded-years = exclude-years.map(y => str(y))

    set block(above: 1.2em, width: 100%)

    for (key, pub) in yaml-data {
      // Add ID for debugging
      pub.__id = key

      let year = str(pub.at("date", default: "")).split("-").at(0)

      // Ignore presentations without dates
      if year == "" {
        continue
      }

      if selected-keys != auto and not selected-keys.contains(str(key)) {
        continue
      }
      if excluded-keys.contains(str(key)) {
        continue
      }
      if selected-years != auto and not selected-years.contains(year) {
        continue
      }
      if excluded-years.contains(year) {
        continue
      }

      if year in presentations-by-year {
        presentations-by-year.at(year) += (pub,)
      } else {
        presentations-by-year.insert(year, (pub,))
      }
    }

    let all-years = presentations-by-year.keys().sorted()

    if reverse-order {
      all-years = all-years.rev()
    }

    // Apply offset/limit over entries in display order while preserving year grouping.
    let start = offset
    let remaining = limit
    let seen = 0

    for year in all-years {
      let year-pubs = presentations-by-year.at(year)
      let filtered-year-pubs = ()

      for pub in year-pubs {
        if seen < start {
          seen += 1
          continue
        }
        if remaining != none and remaining <= 0 {
          break
        }
        filtered-year-pubs.push(pub)
        seen += 1
        if remaining != none {
          remaining -= 1
        }
      }

      if filtered-year-pubs.len() == 0 {
        continue
      }

      grid(
        columns: (ENTRY_LEFT_COLUMN_WIDTH, auto),
        align: (right, left),
        column-gutter: .8em,

        text(
          size: ENTRY_DATE_FONT_SIZE_SCALE * 1em,
          fill: theme.font-color.lighten(50%),
          year,
        ),

        __format-presentations-year(
          filtered-year-pubs,
          highlight-authors,
          max-authors,
        ),
      )
    }
  }
)
