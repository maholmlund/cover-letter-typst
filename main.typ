#import "@preview/datify:1.3.0": *

// sames colors as with the cv template
#let dark1 = "#000000"
#let dark2 = "#121212"
#let dark3 = "#3B3B3B"
#let light1 = "#FFFFFF"
#let light2 = "#E1E1E1"
#let orange1 = "#FF7417"
#let orange2 = "#FFA366"
#let orange3 = "#FFDCB5"
#let name = "John Doe" // CHANGE
#let document_lang = "en" // CHANGE

#set page(
  paper: "a4",
  margin: (x: 0em, y: 0em),
  fill: white,
)
#set text(
  font: "Comfortaa",
  size: 12pt,
  fill: rgb(dark2),
  lang: document_lang,
)

#set document(
  title: [#name],
  author: name,
  description: name,
)

#set par(spacing: 1.8em)

#block(
  fill: rgb(dark3),
  inset: (top: 2em, bottom: 2em),
  width: 100%,
  below: 0em,
)[
  #show text: it => text(fill: rgb(light1), it)
  #align(center)[#title()]
]

#align(right)[
  #box(inset: (top: 2em, right: 6em))[
    #custom-date-format(datetime.today(), pattern: "long", lang: document_lang)
  ]
]

#block(inset: (top: 0em, left: 6em, right: 6em))[
  #set par(justify: true)

  // CHANGE

  Dear recruiters,

  #lorem(50)

  #lorem(60)

  #lorem(57)

  #lorem(48)

  #v(2em)

  Best regards, // CHANGE - according to the document language

  #name

  #block(above: 0.4em)[
    #image("signature.png", width: 10em)
  ]
]

#v(1fr)

#block(
  fill: rgb(orange3),
  width: 100%,
  inset: (top: 1em, bottom: 1em, left: 6em, right: 6em),
)[
  #set image(height: 1.4em)
  #set table(stroke: none)
  #show text: it => align(left + horizon, it)
  #grid(columns: (1fr, 1fr))[
    #align(left)[
      #table(columns: 2)[
        #image("phone.svg")
      ][
        #link("+1234567890") // CHANGE
      ]
    ]
  ][
    #align(right)[
      #table(columns: 2)[
        #image("mail.svg")
      ][
        #link("mailto:john.doe@example.com") // CHANGE
      ]
    ]
  ]
]
