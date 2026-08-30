# Seed ~10 realistic books for the demo catalog.
# Idempotent: uses find_or_create_by! so re-running is safe.
books = [
  {
    title: "The Vanishing Half",
    author: "Brit Bennett",
    description: "Twin sisters grow up in a small Southern Black community and run away at sixteen, diverging into two very different lives — one passing as white, the other returning home with a daughter."
  },
  {
    title: "Piranesi",
    author: "Susanna Clarke",
    description: "A man lives alone in an infinite, labyrinthine House filled with statues, tides, and clouds. He keeps meticulous journals until a stranger arrives and everything he understood begins to unravel."
  },
  {
    title: "Klara and the Sun",
    author: "Kazuo Ishiguro",
    description: "An Artificial Friend named Klara watches the world from a store shelf, waiting to be chosen. Through her sharp but limited observations, she grapples with love, sacrifice, and what it means to be human."
  },
  {
    title: "The Overstory",
    author: "Richard Powers",
    description: "Nine strangers are drawn together by trees in a sprawling, Pulitzer-winning novel that traces how their lives intersect with ancient forests and the fight to save them."
  },
  {
    title: "Tomorrow, and Tomorrow, and Tomorrow",
    author: "Gabrielle Zevin",
    description: "Two childhood friends reunite in college to build video games together, launching a creative partnership that spans decades of collaboration, rivalry, and an enduring bond tested by fame and loss."
  },
  {
    title: "Sea of Tranquility",
    author: "Emily St. John Mandel",
    description: "A time-travel novel spanning 1912 Vancouver Island, a moon colony, and a mystery that links an exiled aristocrat, a detective, and a writer on a book tour through a pandemic-haunted Earth."
  },
  {
    title: "Demon Copperhead",
    author: "Barbara Kingsolver",
    description: "A modern reimagining of David Copperfield set in southern Appalachia during the opioid crisis, following a boy's fierce odyssey through foster care, addiction, and his determination to survive."
  },
  {
    title: "Trust",
    author: "Hernan Diaz",
    description: "Four nested narratives — a novel, a manuscript, a memoir, and a diary — circle the life of a Wall Street financier and his wife in 1920s New York, each version challenging the truth of the last."
  },
  {
    title: "The Ministry for the Future",
    author: "Kim Stanley Robinson",
    description: "A sprawling near-future epic that imagines how humanity might actually solve the climate crisis, blending high-level diplomacy with the lived experiences of people caught in heatwaves and floods."
  },
  {
    title: "Interior Chinatown",
    author: "Charles Yu",
    description: "Willis Wu is stuck as Generic Asian Man on a police procedural TV show, dreaming of becoming Kung Fu Guy. This satirical, experimental novel blurs the line between script and reality."
  }
]

books.each do |attrs|
  Book.find_or_create_by!(title: attrs[:title]) do |book|
    book.author = attrs[:author]
    book.description = attrs[:description]
  end
end

puts "Seeded #{Book.count} books."
