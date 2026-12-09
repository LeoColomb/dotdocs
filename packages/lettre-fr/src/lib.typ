#import "@preview/datify:1.3.0": display-date

// This function gets your whole document as its `body`
// and formats it as a simple letter.
#let template(
  // The letter's sender, which is display at the top of the page.
  sender: none,
  sender_address: none,
  // The letter's recipient, which is displayed close to the top.
  recipient: none,
  recipient_address: none,
  // The location, displayed to the right.
  location: none,
  // The date, displayed to the right.
  date: datetime.today(),
  // The subject line.
  subject: none,
  // The reference line.
  reference: none,
  opening: none,
  closing: none,
  // The letter's content.
  body,
) = {
  // Configure page and text properties.
  set document(
    title: subject,
    author: sender,
  )
  set page(
    paper: "a4",
    margin: (x: 2cm, y: 2.81cm),
  )
  set text(
    lang: "fr",
    region: "fr",
    font: "Inter",
    ligatures: true, // liga, clig
    discretionary-ligatures: true, // dlig
    historical-ligatures: true, // hlig
    kerning: true, // kern
    stylistic-set: 3, // ssXY
    features: (
      "cv03",
      "cv05",
      "cv11",
      "locl",
    ),
    size: 10.5pt,
  )

  columns(2, gutter: 2cm)[
    // Display sender.
    #sender\
    #sender_address

    #colbreak()

    // Display recipient.
    #v(2cm)
    #recipient\
    #recipient_address
  ]

  v(2em)

  // Display date. If there's no date add some hidden
  // text to keep the same spacing.
  if date != none {
    pad(
      left: 8cm,
      [
        Fait à #location, le #display-date(date)
      ],
    )
  }
  v(2em)

  // Add the reference/subject line, if any.
  if reference != none {
    pad(right: 10%, [Références~: ] + strong(reference))
  }
  if subject != none {
    pad(right: 10%, [Objet~: ] + strong(subject))
  }

  v(2em)

  h(1cm)
  opening
  v(1em)

  // Add body and name.
  body

  v(1em)
  closing

  v(2em)
  pad(left: 9cm, sender)
}
