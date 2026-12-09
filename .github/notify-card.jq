# Builds the Teams card for one post notice (notify/YYYY/MM-DD-<where>.json).
# Links are kept only when they point at LinkedIn or this repo.
def safe($prefix): if (type == "string") and startswith($prefix) then . else null end;
(.url | safe("https://www.linkedin.com/")) as $url
| (.image | safe("https://raw.githubusercontent.com/GravitasHC/gravitas-post-media/")) as $img
| {
  type: "message",
  attachments: [{
    contentType: "application/vnd.microsoft.card.adaptive",
    content: {
      type: "AdaptiveCard",
      "$schema": "http://adaptivecards.io/schemas/adaptive-card.json",
      version: "1.4",
      body: ([
        {type: "TextBlock", size: "Large", weight: "Bolder", wrap: true,
         text: (if .where == "page" then "New post on the Gravitas page" else "New post on Karthik's profile" end)},
        {type: "TextBlock", wrap: true, text: (.topic // "")},
        {type: "FactSet", facts: [
          {title: "Date", value: (.date // "")},
          {title: "Type", value: (.slot // "")},
          {title: "Status", value: (if .status == "live" then "Live"
                                    else "Unconfirmed: " + (.error // "check LinkedIn") end)}
        ]}
      ] + (if $img then [{type: "Image", url: $img, size: "Medium"}] else [] end)),
      actions: (if $url then [{type: "Action.OpenUrl", title: "Open on LinkedIn", url: $url}] else [] end)
    }
  }]
}
