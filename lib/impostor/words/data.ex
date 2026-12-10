defmodule Impostor.Words.Data do
  @moduledoc """
  Static word catalogue for Impostor: 10 categories x 24 drawable words,
  each translated into es, en, fr, it, pt and de.
  """

  @spec categories() :: [map()]
  def categories do
    [
      %{
        id: "animals",
        emoji: "🦊",
        names: %{
          es: "Animales",
          en: "Animals",
          fr: "Animaux",
          it: "Animali",
          pt: "Animais",
          de: "Tiere"
        },
        words: [
          %{es: "Perro", en: "Dog", fr: "Chien", it: "Cane", pt: "Cão", de: "Hund"},
          %{es: "Gato", en: "Cat", fr: "Chat", it: "Gatto", pt: "Gato", de: "Katze"},
          %{es: "Caballo", en: "Horse", fr: "Cheval", it: "Cavallo", pt: "Cavalo", de: "Pferd"},
          %{es: "Vaca", en: "Cow", fr: "Vache", it: "Mucca", pt: "Vaca", de: "Kuh"},
          %{es: "Cerdo", en: "Pig", fr: "Cochon", it: "Maiale", pt: "Porco", de: "Schwein"},
          %{es: "Oveja", en: "Sheep", fr: "Mouton", it: "Pecora", pt: "Ovelha", de: "Schaf"},
          %{es: "Gallina", en: "Chicken", fr: "Poule", it: "Gallina", pt: "Galinha", de: "Huhn"},
          %{
            es: "Conejo",
            en: "Rabbit",
            fr: "Lapin",
            it: "Coniglio",
            pt: "Coelho",
            de: "Kaninchen"
          },
          %{es: "Ratón", en: "Mouse", fr: "Souris", it: "Topo", pt: "Rato", de: "Maus"},
          %{
            es: "Elefante",
            en: "Elephant",
            fr: "Éléphant",
            it: "Elefante",
            pt: "Elefante",
            de: "Elefant"
          },
          %{es: "León", en: "Lion", fr: "Lion", it: "Leone", pt: "Leão", de: "Löwe"},
          %{es: "Tigre", en: "Tiger", fr: "Tigre", it: "Tigre", pt: "Tigre", de: "Tiger"},
          %{es: "Mono", en: "Monkey", fr: "Singe", it: "Scimmia", pt: "Macaco", de: "Affe"},
          %{
            es: "Jirafa",
            en: "Giraffe",
            fr: "Girafe",
            it: "Giraffa",
            pt: "Girafa",
            de: "Giraffe"
          },
          %{es: "Oso", en: "Bear", fr: "Ours", it: "Orso", pt: "Urso", de: "Bär"},
          %{es: "Lobo", en: "Wolf", fr: "Loup", it: "Lupo", pt: "Lobo", de: "Wolf"},
          %{
            es: "Serpiente",
            en: "Snake",
            fr: "Serpent",
            it: "Serpente",
            pt: "Cobra",
            de: "Schlange"
          },
          %{es: "Rana", en: "Frog", fr: "Grenouille", it: "Rana", pt: "Rã", de: "Frosch"},
          %{
            es: "Delfín",
            en: "Dolphin",
            fr: "Dauphin",
            it: "Delfino",
            pt: "Golfinho",
            de: "Delfin"
          },
          %{
            es: "Pingüino",
            en: "Penguin",
            fr: "Pingouin",
            it: "Pinguino",
            pt: "Pinguim",
            de: "Pinguin"
          },
          %{
            es: "Tortuga",
            en: "Turtle",
            fr: "Tortue",
            it: "Tartaruga",
            pt: "Tartaruga",
            de: "Schildkröte"
          },
          %{es: "Araña", en: "Spider", fr: "Araignée", it: "Ragno", pt: "Aranha", de: "Spinne"},
          %{
            es: "Mariposa",
            en: "Butterfly",
            fr: "Papillon",
            it: "Farfalla",
            pt: "Borboleta",
            de: "Schmetterling"
          },
          %{es: "Tiburón", en: "Shark", fr: "Requin", it: "Squalo", pt: "Tubarão", de: "Hai"}
        ]
      },
      %{
        id: "food",
        emoji: "🍕",
        names: %{
          es: "Comida",
          en: "Food",
          fr: "Nourriture",
          it: "Cibo",
          pt: "Comida",
          de: "Essen"
        },
        words: [
          %{es: "Manzana", en: "Apple", fr: "Pomme", it: "Mela", pt: "Maçã", de: "Apfel"},
          %{es: "Plátano", en: "Banana", fr: "Banane", it: "Banana", pt: "Banana", de: "Banane"},
          %{
            es: "Fresa",
            en: "Strawberry",
            fr: "Fraise",
            it: "Fragola",
            pt: "Morango",
            de: "Erdbeere"
          },
          %{
            es: "Sandía",
            en: "Watermelon",
            fr: "Pastèque",
            it: "Anguria",
            pt: "Melancia",
            de: "Wassermelone"
          },
          %{es: "Piña", en: "Pineapple", fr: "Ananas", it: "Ananas", pt: "Abacaxi", de: "Ananas"},
          %{es: "Pan", en: "Bread", fr: "Pain", it: "Pane", pt: "Pão", de: "Brot"},
          %{es: "Queso", en: "Cheese", fr: "Fromage", it: "Formaggio", pt: "Queijo", de: "Käse"},
          %{es: "Huevo", en: "Egg", fr: "Œuf", it: "Uovo", pt: "Ovo", de: "Ei"},
          %{es: "Pizza", en: "Pizza", fr: "Pizza", it: "Pizza", pt: "Pizza", de: "Pizza"},
          %{
            es: "Hamburguesa",
            en: "Hamburger",
            fr: "Hamburger",
            it: "Hamburger",
            pt: "Hambúrguer",
            de: "Hamburger"
          },
          %{es: "Arroz", en: "Rice", fr: "Riz", it: "Riso", pt: "Arroz", de: "Reis"},
          %{es: "Sopa", en: "Soup", fr: "Soupe", it: "Zuppa", pt: "Sopa", de: "Suppe"},
          %{
            es: "Chocolate",
            en: "Chocolate",
            fr: "Chocolat",
            it: "Cioccolato",
            pt: "Chocolate",
            de: "Schokolade"
          },
          %{es: "Helado", en: "Ice cream", fr: "Glace", it: "Gelato", pt: "Sorvete", de: "Eis"},
          %{es: "Tarta", en: "Cake", fr: "Gâteau", it: "Torta", pt: "Bolo", de: "Kuchen"},
          %{
            es: "Galleta",
            en: "Cookie",
            fr: "Biscuit",
            it: "Biscotto",
            pt: "Biscoito",
            de: "Keks"
          },
          %{
            es: "Zanahoria",
            en: "Carrot",
            fr: "Carotte",
            it: "Carota",
            pt: "Cenoura",
            de: "Karotte"
          },
          %{es: "Tomate", en: "Tomato", fr: "Tomate", it: "Pomodoro", pt: "Tomate", de: "Tomate"},
          %{
            es: "Patata",
            en: "Potato",
            fr: "Pomme de terre",
            it: "Patata",
            pt: "Batata",
            de: "Kartoffel"
          },
          %{
            es: "Bocadillo",
            en: "Sandwich",
            fr: "Sandwich",
            it: "Panino",
            pt: "Sanduíche",
            de: "Sandwich"
          },
          %{
            es: "Palomitas",
            en: "Popcorn",
            fr: "Pop-corn",
            it: "Popcorn",
            pt: "Pipoca",
            de: "Popcorn"
          },
          %{
            es: "Salchicha",
            en: "Sausage",
            fr: "Saucisse",
            it: "Salsiccia",
            pt: "Salsicha",
            de: "Wurst"
          },
          %{es: "Uva", en: "Grape", fr: "Raisin", it: "Uva", pt: "Uva", de: "Traube"},
          %{es: "Naranja", en: "Orange", fr: "Orange", it: "Arancia", pt: "Laranja", de: "Orange"}
        ]
      },
      %{
        id: "places",
        emoji: "🏛️",
        names: %{
          es: "Lugares",
          en: "Places",
          fr: "Lieux",
          it: "Luoghi",
          pt: "Lugares",
          de: "Orte"
        },
        words: [
          %{
            es: "Biblioteca",
            en: "Library",
            fr: "Bibliothèque",
            it: "Biblioteca",
            pt: "Biblioteca",
            de: "Bibliothek"
          },
          %{
            es: "Aeropuerto",
            en: "Airport",
            fr: "Aéroport",
            it: "Aeroporto",
            pt: "Aeroporto",
            de: "Flughafen"
          },
          %{es: "Cine", en: "Cinema", fr: "Cinéma", it: "Cinema", pt: "Cinema", de: "Kino"},
          %{
            es: "Hospital",
            en: "Hospital",
            fr: "Hôpital",
            it: "Ospedale",
            pt: "Hospital",
            de: "Krankenhaus"
          },
          %{es: "Circo", en: "Circus", fr: "Cirque", it: "Circo", pt: "Circo", de: "Zirkus"},
          %{es: "Escuela", en: "School", fr: "École", it: "Scuola", pt: "Escola", de: "Schule"},
          %{es: "Iglesia", en: "Church", fr: "Église", it: "Chiesa", pt: "Igreja", de: "Kirche"},
          %{es: "Museo", en: "Museum", fr: "Musée", it: "Museo", pt: "Museu", de: "Museum"},
          %{es: "Zoo", en: "Zoo", fr: "Zoo", it: "Zoo", pt: "Zoológico", de: "Zoo"},
          %{es: "Parque", en: "Park", fr: "Parc", it: "Parco", pt: "Parque", de: "Park"},
          %{
            es: "Supermercado",
            en: "Supermarket",
            fr: "Supermarché",
            it: "Supermercato",
            pt: "Supermercado",
            de: "Supermarkt"
          },
          %{es: "Banco", en: "Bank", fr: "Banque", it: "Banca", pt: "Banco", de: "Bank"},
          %{
            es: "Restaurante",
            en: "Restaurant",
            fr: "Restaurant",
            it: "Ristorante",
            pt: "Restaurante",
            de: "Restaurant"
          },
          %{es: "Hotel", en: "Hotel", fr: "Hôtel", it: "Hotel", pt: "Hotel", de: "Hotel"},
          %{
            es: "Granja",
            en: "Farm",
            fr: "Ferme",
            it: "Fattoria",
            pt: "Fazenda",
            de: "Bauernhof"
          },
          %{
            es: "Castillo",
            en: "Castle",
            fr: "Château",
            it: "Castello",
            pt: "Castelo",
            de: "Schloss"
          },
          %{
            es: "Cárcel",
            en: "Prison",
            fr: "Prison",
            it: "Prigione",
            pt: "Prisão",
            de: "Gefängnis"
          },
          %{
            es: "Estadio",
            en: "Stadium",
            fr: "Stade",
            it: "Stadio",
            pt: "Estádio",
            de: "Stadion"
          },
          %{
            es: "Panadería",
            en: "Bakery",
            fr: "Boulangerie",
            it: "Panetteria",
            pt: "Padaria",
            de: "Bäckerei"
          },
          %{
            es: "Farmacia",
            en: "Pharmacy",
            fr: "Pharmacie",
            it: "Farmacia",
            pt: "Farmácia",
            de: "Apotheke"
          },
          %{
            es: "Teatro",
            en: "Theater",
            fr: "Théâtre",
            it: "Teatro",
            pt: "Teatro",
            de: "Theater"
          },
          %{es: "Faro", en: "Lighthouse", fr: "Phare", it: "Faro", pt: "Farol", de: "Leuchtturm"},
          %{es: "Puente", en: "Bridge", fr: "Pont", it: "Ponte", pt: "Ponte", de: "Brücke"},
          %{
            es: "Piscina",
            en: "Swimming pool",
            fr: "Piscine",
            it: "Piscina",
            pt: "Piscina",
            de: "Schwimmbad"
          }
        ]
      },
      %{
        id: "objects",
        emoji: "🔑",
        names: %{
          es: "Objetos",
          en: "Objects",
          fr: "Objets",
          it: "Oggetti",
          pt: "Objetos",
          de: "Gegenstände"
        },
        words: [
          %{es: "Silla", en: "Chair", fr: "Chaise", it: "Sedia", pt: "Cadeira", de: "Stuhl"},
          %{es: "Mesa", en: "Table", fr: "Table", it: "Tavolo", pt: "Mesa", de: "Tisch"},
          %{es: "Cama", en: "Bed", fr: "Lit", it: "Letto", pt: "Cama", de: "Bett"},
          %{es: "Lámpara", en: "Lamp", fr: "Lampe", it: "Lampada", pt: "Lâmpada", de: "Lampe"},
          %{es: "Reloj", en: "Clock", fr: "Horloge", it: "Orologio", pt: "Relógio", de: "Uhr"},
          %{es: "Llave", en: "Key", fr: "Clé", it: "Chiave", pt: "Chave", de: "Schlüssel"},
          %{
            es: "Teléfono",
            en: "Phone",
            fr: "Téléphone",
            it: "Telefono",
            pt: "Telefone",
            de: "Telefon"
          },
          %{
            es: "Ordenador",
            en: "Computer",
            fr: "Ordinateur",
            it: "Computer",
            pt: "Computador",
            de: "Computer"
          },
          %{
            es: "Televisión",
            en: "Television",
            fr: "Télévision",
            it: "Televisione",
            pt: "Televisão",
            de: "Fernseher"
          },
          %{
            es: "Cámara",
            en: "Camera",
            fr: "Caméra",
            it: "Fotocamera",
            pt: "Câmera",
            de: "Kamera"
          },
          %{
            es: "Paraguas",
            en: "Umbrella",
            fr: "Parapluie",
            it: "Ombrello",
            pt: "Guarda-chuva",
            de: "Regenschirm"
          },
          %{
            es: "Gafas",
            en: "Glasses",
            fr: "Lunettes",
            it: "Occhiali",
            pt: "Óculos",
            de: "Brille"
          },
          %{es: "Libro", en: "Book", fr: "Livre", it: "Libro", pt: "Livro", de: "Buch"},
          %{
            es: "Tijeras",
            en: "Scissors",
            fr: "Ciseaux",
            it: "Forbici",
            pt: "Tesoura",
            de: "Schere"
          },
          %{
            es: "Espejo",
            en: "Mirror",
            fr: "Miroir",
            it: "Specchio",
            pt: "Espelho",
            de: "Spiegel"
          },
          %{es: "Peine", en: "Comb", fr: "Peigne", it: "Pettine", pt: "Pente", de: "Kamm"},
          %{
            es: "Cuchara",
            en: "Spoon",
            fr: "Cuillère",
            it: "Cucchiaio",
            pt: "Colher",
            de: "Löffel"
          },
          %{
            es: "Botella",
            en: "Bottle",
            fr: "Bouteille",
            it: "Bottiglia",
            pt: "Garrafa",
            de: "Flasche"
          },
          %{
            es: "Mochila",
            en: "Backpack",
            fr: "Sac à dos",
            it: "Zaino",
            pt: "Mochila",
            de: "Rucksack"
          },
          %{es: "Vela", en: "Candle", fr: "Bougie", it: "Candela", pt: "Vela", de: "Kerze"},
          %{
            es: "Martillo",
            en: "Hammer",
            fr: "Marteau",
            it: "Martello",
            pt: "Martelo",
            de: "Hammer"
          },
          %{es: "Escalera", en: "Ladder", fr: "Échelle", it: "Scala", pt: "Escada", de: "Leiter"},
          %{es: "Escoba", en: "Broom", fr: "Balai", it: "Scopa", pt: "Vassoura", de: "Besen"},
          %{es: "Lápiz", en: "Pencil", fr: "Crayon", it: "Matita", pt: "Lápis", de: "Bleistift"}
        ]
      },
      %{
        id: "jobs",
        emoji: "👩‍🚒",
        names: %{
          es: "Profesiones",
          en: "Jobs",
          fr: "Métiers",
          it: "Mestieri",
          pt: "Profissões",
          de: "Berufe"
        },
        words: [
          %{es: "Médico", en: "Doctor", fr: "Médecin", it: "Medico", pt: "Médico", de: "Arzt"},
          %{
            es: "Profesor",
            en: "Teacher",
            fr: "Professeur",
            it: "Insegnante",
            pt: "Professor",
            de: "Lehrer"
          },
          %{
            es: "Policía",
            en: "Police officer",
            fr: "Policier",
            it: "Poliziotto",
            pt: "Policial",
            de: "Polizist"
          },
          %{
            es: "Bombero",
            en: "Firefighter",
            fr: "Pompier",
            it: "Pompiere",
            pt: "Bombeiro",
            de: "Feuerwehrmann"
          },
          %{
            es: "Agricultor",
            en: "Farmer",
            fr: "Agriculteur",
            it: "Contadino",
            pt: "Agricultor",
            de: "Bauer"
          },
          %{
            es: "Cocinero",
            en: "Cook",
            fr: "Cuisinier",
            it: "Cuoco",
            pt: "Cozinheiro",
            de: "Koch"
          },
          %{es: "Piloto", en: "Pilot", fr: "Pilote", it: "Pilota", pt: "Piloto", de: "Pilot"},
          %{
            es: "Enfermero",
            en: "Nurse",
            fr: "Infirmier",
            it: "Infermiere",
            pt: "Enfermeiro",
            de: "Krankenpfleger"
          },
          %{
            es: "Dentista",
            en: "Dentist",
            fr: "Dentiste",
            it: "Dentista",
            pt: "Dentista",
            de: "Zahnarzt"
          },
          %{
            es: "Cantante",
            en: "Singer",
            fr: "Chanteur",
            it: "Cantante",
            pt: "Cantor",
            de: "Sänger"
          },
          %{es: "Pintor", en: "Painter", fr: "Peintre", it: "Pittore", pt: "Pintor", de: "Maler"},
          %{
            es: "Panadero",
            en: "Baker",
            fr: "Boulanger",
            it: "Panettiere",
            pt: "Padeiro",
            de: "Bäcker"
          },
          %{
            es: "Pescador",
            en: "Fisherman",
            fr: "Pêcheur",
            it: "Pescatore",
            pt: "Pescador",
            de: "Fischer"
          },
          %{
            es: "Soldado",
            en: "Soldier",
            fr: "Soldat",
            it: "Soldato",
            pt: "Soldado",
            de: "Soldat"
          },
          %{
            es: "Astronauta",
            en: "Astronaut",
            fr: "Astronaute",
            it: "Astronauta",
            pt: "Astronauta",
            de: "Astronaut"
          },
          %{es: "Juez", en: "Judge", fr: "Juge", it: "Giudice", pt: "Juiz", de: "Richter"},
          %{es: "Payaso", en: "Clown", fr: "Clown", it: "Clown", pt: "Palhaço", de: "Clown"},
          %{
            es: "Camarero",
            en: "Waiter",
            fr: "Serveur",
            it: "Cameriere",
            pt: "Garçom",
            de: "Kellner"
          },
          %{
            es: "Mecánico",
            en: "Mechanic",
            fr: "Mécanicien",
            it: "Meccanico",
            pt: "Mecânico",
            de: "Mechaniker"
          },
          %{
            es: "Peluquero",
            en: "Hairdresser",
            fr: "Coiffeur",
            it: "Parrucchiere",
            pt: "Cabeleireiro",
            de: "Friseur"
          },
          %{
            es: "Fotógrafo",
            en: "Photographer",
            fr: "Photographe",
            it: "Fotografo",
            pt: "Fotógrafo",
            de: "Fotograf"
          },
          %{
            es: "Carpintero",
            en: "Carpenter",
            fr: "Menuisier",
            it: "Falegname",
            pt: "Carpinteiro",
            de: "Tischler"
          },
          %{
            es: "Fontanero",
            en: "Plumber",
            fr: "Plombier",
            it: "Idraulico",
            pt: "Encanador",
            de: "Klempner"
          },
          %{
            es: "Carnicero",
            en: "Butcher",
            fr: "Boucher",
            it: "Macellaio",
            pt: "Açougueiro",
            de: "Metzger"
          }
        ]
      },
      %{
        id: "sports",
        emoji: "⚽",
        names: %{
          es: "Deportes",
          en: "Sports",
          fr: "Sports",
          it: "Sport",
          pt: "Esportes",
          de: "Sportarten"
        },
        words: [
          %{
            es: "Fútbol",
            en: "Football",
            fr: "Football",
            it: "Calcio",
            pt: "Futebol",
            de: "Fußball"
          },
          %{
            es: "Baloncesto",
            en: "Basketball",
            fr: "Basket-ball",
            it: "Pallacanestro",
            pt: "Basquete",
            de: "Basketball"
          },
          %{es: "Tenis", en: "Tennis", fr: "Tennis", it: "Tennis", pt: "Tênis", de: "Tennis"},
          %{
            es: "Natación",
            en: "Swimming",
            fr: "Natation",
            it: "Nuoto",
            pt: "Natação",
            de: "Schwimmen"
          },
          %{
            es: "Ciclismo",
            en: "Cycling",
            fr: "Cyclisme",
            it: "Ciclismo",
            pt: "Ciclismo",
            de: "Radfahren"
          },
          %{
            es: "Atletismo",
            en: "Athletics",
            fr: "Athlétisme",
            it: "Atletica",
            pt: "Atletismo",
            de: "Leichtathletik"
          },
          %{es: "Golf", en: "Golf", fr: "Golf", it: "Golf", pt: "Golfe", de: "Golf"},
          %{es: "Boxeo", en: "Boxing", fr: "Boxe", it: "Boxe", pt: "Boxe", de: "Boxen"},
          %{es: "Esquí", en: "Skiing", fr: "Ski", it: "Sci", pt: "Esqui", de: "Skifahren"},
          %{
            es: "Voleibol",
            en: "Volleyball",
            fr: "Volley-ball",
            it: "Pallavolo",
            pt: "Vôlei",
            de: "Volleyball"
          },
          %{
            es: "Béisbol",
            en: "Baseball",
            fr: "Baseball",
            it: "Baseball",
            pt: "Beisebol",
            de: "Baseball"
          },
          %{es: "Rugby", en: "Rugby", fr: "Rugby", it: "Rugby", pt: "Rúgbi", de: "Rugby"},
          %{es: "Surf", en: "Surfing", fr: "Surf", it: "Surf", pt: "Surfe", de: "Surfen"},
          %{es: "Kárate", en: "Karate", fr: "Karaté", it: "Karate", pt: "Caratê", de: "Karate"},
          %{
            es: "Gimnasia",
            en: "Gymnastics",
            fr: "Gymnastique",
            it: "Ginnastica",
            pt: "Ginástica",
            de: "Turnen"
          },
          %{
            es: "Esgrima",
            en: "Fencing",
            fr: "Escrime",
            it: "Scherma",
            pt: "Esgrima",
            de: "Fechten"
          },
          %{
            es: "Tiro con arco",
            en: "Archery",
            fr: "Tir à l'arc",
            it: "Tiro con l'arco",
            pt: "Tiro com arco",
            de: "Bogenschießen"
          },
          %{es: "Vela", en: "Sailing", fr: "Voile", it: "Vela", pt: "Vela", de: "Segeln"},
          %{
            es: "Escalada",
            en: "Climbing",
            fr: "Escalade",
            it: "Arrampicata",
            pt: "Escalada",
            de: "Klettern"
          },
          %{
            es: "Patinaje",
            en: "Skating",
            fr: "Patinage",
            it: "Pattinaggio",
            pt: "Patinação",
            de: "Eislaufen"
          },
          %{
            es: "Bolos",
            en: "Bowling",
            fr: "Bowling",
            it: "Bowling",
            pt: "Boliche",
            de: "Bowling"
          },
          %{es: "Yoga", en: "Yoga", fr: "Yoga", it: "Yoga", pt: "Ioga", de: "Yoga"},
          %{es: "Hockey", en: "Hockey", fr: "Hockey", it: "Hockey", pt: "Hóquei", de: "Hockey"},
          %{es: "Remo", en: "Rowing", fr: "Aviron", it: "Canottaggio", pt: "Remo", de: "Rudern"}
        ]
      },
      %{
        id: "nature",
        emoji: "🌋",
        names: %{
          es: "Naturaleza",
          en: "Nature",
          fr: "Nature",
          it: "Natura",
          pt: "Natureza",
          de: "Natur"
        },
        words: [
          %{es: "Volcán", en: "Volcano", fr: "Volcan", it: "Vulcano", pt: "Vulcão", de: "Vulkan"},
          %{
            es: "Arcoíris",
            en: "Rainbow",
            fr: "Arc-en-ciel",
            it: "Arcobaleno",
            pt: "Arco-íris",
            de: "Regenbogen"
          },
          %{es: "Nieve", en: "Snow", fr: "Neige", it: "Neve", pt: "Neve", de: "Schnee"},
          %{es: "Bosque", en: "Forest", fr: "Forêt", it: "Foresta", pt: "Floresta", de: "Wald"},
          %{es: "Playa", en: "Beach", fr: "Plage", it: "Spiaggia", pt: "Praia", de: "Strand"},
          %{
            es: "Montaña",
            en: "Mountain",
            fr: "Montagne",
            it: "Montagna",
            pt: "Montanha",
            de: "Berg"
          },
          %{es: "Río", en: "River", fr: "Rivière", it: "Fiume", pt: "Rio", de: "Fluss"},
          %{es: "Lago", en: "Lake", fr: "Lac", it: "Lago", pt: "Lago", de: "See"},
          %{es: "Mar", en: "Sea", fr: "Mer", it: "Mare", pt: "Mar", de: "Meer"},
          %{
            es: "Desierto",
            en: "Desert",
            fr: "Désert",
            it: "Deserto",
            pt: "Deserto",
            de: "Wüste"
          },
          %{es: "Isla", en: "Island", fr: "Île", it: "Isola", pt: "Ilha", de: "Insel"},
          %{
            es: "Cascada",
            en: "Waterfall",
            fr: "Cascade",
            it: "Cascata",
            pt: "Cachoeira",
            de: "Wasserfall"
          },
          %{es: "Cueva", en: "Cave", fr: "Grotte", it: "Grotta", pt: "Caverna", de: "Höhle"},
          %{es: "Lluvia", en: "Rain", fr: "Pluie", it: "Pioggia", pt: "Chuva", de: "Regen"},
          %{es: "Nube", en: "Cloud", fr: "Nuage", it: "Nuvola", pt: "Nuvem", de: "Wolke"},
          %{es: "Sol", en: "Sun", fr: "Soleil", it: "Sole", pt: "Sol", de: "Sonne"},
          %{es: "Luna", en: "Moon", fr: "Lune", it: "Luna", pt: "Lua", de: "Mond"},
          %{es: "Estrella", en: "Star", fr: "Étoile", it: "Stella", pt: "Estrela", de: "Stern"},
          %{es: "Rayo", en: "Lightning", fr: "Éclair", it: "Fulmine", pt: "Raio", de: "Blitz"},
          %{
            es: "Tornado",
            en: "Tornado",
            fr: "Tornade",
            it: "Tornado",
            pt: "Tornado",
            de: "Tornado"
          },
          %{es: "Árbol", en: "Tree", fr: "Arbre", it: "Albero", pt: "Árvore", de: "Baum"},
          %{es: "Flor", en: "Flower", fr: "Fleur", it: "Fiore", pt: "Flor", de: "Blume"},
          %{es: "Hoja", en: "Leaf", fr: "Feuille", it: "Foglia", pt: "Folha", de: "Blatt"},
          %{es: "Fuego", en: "Fire", fr: "Feu", it: "Fuoco", pt: "Fogo", de: "Feuer"}
        ]
      },
      %{
        id: "transport",
        emoji: "🚗",
        names: %{
          es: "Transporte",
          en: "Transport",
          fr: "Transport",
          it: "Trasporti",
          pt: "Transporte",
          de: "Verkehr"
        },
        words: [
          %{es: "Coche", en: "Car", fr: "Voiture", it: "Auto", pt: "Carro", de: "Auto"},
          %{es: "Autobús", en: "Bus", fr: "Bus", it: "Autobus", pt: "Ônibus", de: "Bus"},
          %{es: "Tren", en: "Train", fr: "Train", it: "Treno", pt: "Trem", de: "Zug"},
          %{es: "Avión", en: "Plane", fr: "Avion", it: "Aereo", pt: "Avião", de: "Flugzeug"},
          %{
            es: "Bicicleta",
            en: "Bicycle",
            fr: "Vélo",
            it: "Bicicletta",
            pt: "Bicicleta",
            de: "Fahrrad"
          },
          %{es: "Moto", en: "Motorcycle", fr: "Moto", it: "Moto", pt: "Moto", de: "Motorrad"},
          %{
            es: "Camión",
            en: "Truck",
            fr: "Camion",
            it: "Camion",
            pt: "Caminhão",
            de: "Lastwagen"
          },
          %{
            es: "Helicóptero",
            en: "Helicopter",
            fr: "Hélicoptère",
            it: "Elicottero",
            pt: "Helicóptero",
            de: "Hubschrauber"
          },
          %{es: "Cohete", en: "Rocket", fr: "Fusée", it: "Razzo", pt: "Foguete", de: "Rakete"},
          %{
            es: "Submarino",
            en: "Submarine",
            fr: "Sous-marin",
            it: "Sottomarino",
            pt: "Submarino",
            de: "U-Boot"
          },
          %{es: "Barco", en: "Ship", fr: "Bateau", it: "Nave", pt: "Navio", de: "Schiff"},
          %{es: "Taxi", en: "Taxi", fr: "Taxi", it: "Taxi", pt: "Táxi", de: "Taxi"},
          %{
            es: "Tractor",
            en: "Tractor",
            fr: "Tracteur",
            it: "Trattore",
            pt: "Trator",
            de: "Traktor"
          },
          %{
            es: "Ambulancia",
            en: "Ambulance",
            fr: "Ambulance",
            it: "Ambulanza",
            pt: "Ambulância",
            de: "Krankenwagen"
          },
          %{
            es: "Metro",
            en: "Subway",
            fr: "Métro",
            it: "Metropolitana",
            pt: "Metrô",
            de: "U-Bahn"
          },
          %{es: "Tranvía", en: "Tram", fr: "Tramway", it: "Tram", pt: "Bonde", de: "Straßenbahn"},
          %{
            es: "Patinete",
            en: "Scooter",
            fr: "Trottinette",
            it: "Monopattino",
            pt: "Patinete",
            de: "Roller"
          },
          %{es: "Canoa", en: "Canoe", fr: "Canoë", it: "Canoa", pt: "Canoa", de: "Kanu"},
          %{es: "Trineo", en: "Sled", fr: "Luge", it: "Slitta", pt: "Trenó", de: "Schlitten"},
          %{
            es: "Paracaídas",
            en: "Parachute",
            fr: "Parachute",
            it: "Paracadute",
            pt: "Paraquedas",
            de: "Fallschirm"
          },
          %{
            es: "Excavadora",
            en: "Excavator",
            fr: "Pelleteuse",
            it: "Escavatore",
            pt: "Escavadeira",
            de: "Bagger"
          },
          %{
            es: "Zepelín",
            en: "Zeppelin",
            fr: "Zeppelin",
            it: "Zeppelin",
            pt: "Zepelim",
            de: "Zeppelin"
          },
          %{
            es: "Velero",
            en: "Sailboat",
            fr: "Voilier",
            it: "Veliero",
            pt: "Veleiro",
            de: "Segelboot"
          },
          %{
            es: "Teleférico",
            en: "Cable car",
            fr: "Téléphérique",
            it: "Funivia",
            pt: "Teleférico",
            de: "Seilbahn"
          }
        ]
      },
      %{
        id: "clothes",
        emoji: "👕",
        names: %{
          es: "Ropa",
          en: "Clothes",
          fr: "Vêtements",
          it: "Abbigliamento",
          pt: "Roupas",
          de: "Kleidung"
        },
        words: [
          %{
            es: "Camiseta",
            en: "T-shirt",
            fr: "T-shirt",
            it: "Maglietta",
            pt: "Camiseta",
            de: "T-Shirt"
          },
          %{es: "Camisa", en: "Shirt", fr: "Chemise", it: "Camicia", pt: "Camisa", de: "Hemd"},
          %{
            es: "Pantalón",
            en: "Pants",
            fr: "Pantalon",
            it: "Pantaloni",
            pt: "Calça",
            de: "Hose"
          },
          %{es: "Falda", en: "Skirt", fr: "Jupe", it: "Gonna", pt: "Saia", de: "Rock"},
          %{es: "Vestido", en: "Dress", fr: "Robe", it: "Vestito", pt: "Vestido", de: "Kleid"},
          %{es: "Chaqueta", en: "Jacket", fr: "Veste", it: "Giacca", pt: "Jaqueta", de: "Jacke"},
          %{es: "Abrigo", en: "Coat", fr: "Manteau", it: "Cappotto", pt: "Casaco", de: "Mantel"},
          %{
            es: "Jersey",
            en: "Sweater",
            fr: "Pull",
            it: "Maglione",
            pt: "Suéter",
            de: "Pullover"
          },
          %{es: "Sombrero", en: "Hat", fr: "Chapeau", it: "Cappello", pt: "Chapéu", de: "Hut"},
          %{es: "Gorra", en: "Cap", fr: "Casquette", it: "Cappellino", pt: "Boné", de: "Basecap"},
          %{
            es: "Bufanda",
            en: "Scarf",
            fr: "Écharpe",
            it: "Sciarpa",
            pt: "Cachecol",
            de: "Schal"
          },
          %{es: "Guante", en: "Glove", fr: "Gant", it: "Guanto", pt: "Luva", de: "Handschuh"},
          %{es: "Calcetín", en: "Sock", fr: "Chaussette", it: "Calzino", pt: "Meia", de: "Socke"},
          %{es: "Zapato", en: "Shoe", fr: "Chaussure", it: "Scarpa", pt: "Sapato", de: "Schuh"},
          %{es: "Bota", en: "Boot", fr: "Botte", it: "Stivale", pt: "Bota", de: "Stiefel"},
          %{
            es: "Sandalia",
            en: "Sandal",
            fr: "Sandale",
            it: "Sandalo",
            pt: "Sandália",
            de: "Sandale"
          },
          %{es: "Cinturón", en: "Belt", fr: "Ceinture", it: "Cintura", pt: "Cinto", de: "Gürtel"},
          %{
            es: "Corbata",
            en: "Tie",
            fr: "Cravate",
            it: "Cravatta",
            pt: "Gravata",
            de: "Krawatte"
          },
          %{
            es: "Pijama",
            en: "Pajamas",
            fr: "Pyjama",
            it: "Pigiama",
            pt: "Pijama",
            de: "Schlafanzug"
          },
          %{es: "Bikini", en: "Bikini", fr: "Bikini", it: "Bikini", pt: "Biquíni", de: "Bikini"},
          %{
            es: "Bermudas",
            en: "Shorts",
            fr: "Short",
            it: "Pantaloncini",
            pt: "Bermuda",
            de: "Shorts"
          },
          %{es: "Traje", en: "Suit", fr: "Costume", it: "Abito", pt: "Terno", de: "Anzug"},
          %{
            es: "Delantal",
            en: "Apron",
            fr: "Tablier",
            it: "Grembiule",
            pt: "Avental",
            de: "Schürze"
          },
          %{es: "Quimono", en: "Kimono", fr: "Kimono", it: "Kimono", pt: "Quimono", de: "Kimono"}
        ]
      },
      %{
        id: "fantasy",
        emoji: "🐉",
        names: %{
          es: "Fantasía",
          en: "Fantasy",
          fr: "Fantaisie",
          it: "Fantasia",
          pt: "Fantasia",
          de: "Fantasie"
        },
        words: [
          %{es: "Dragón", en: "Dragon", fr: "Dragon", it: "Drago", pt: "Dragão", de: "Drache"},
          %{
            es: "Vampiro",
            en: "Vampire",
            fr: "Vampire",
            it: "Vampiro",
            pt: "Vampiro",
            de: "Vampir"
          },
          %{
            es: "Sirena",
            en: "Mermaid",
            fr: "Sirène",
            it: "Sirena",
            pt: "Sereia",
            de: "Meerjungfrau"
          },
          %{es: "Pirata", en: "Pirate", fr: "Pirate", it: "Pirata", pt: "Pirata", de: "Pirat"},
          %{es: "Mago", en: "Wizard", fr: "Sorcier", it: "Mago", pt: "Mago", de: "Zauberer"},
          %{
            es: "Fantasma",
            en: "Ghost",
            fr: "Fantôme",
            it: "Fantasma",
            pt: "Fantasma",
            de: "Geist"
          },
          %{es: "Robot", en: "Robot", fr: "Robot", it: "Robot", pt: "Robô", de: "Roboter"},
          %{
            es: "Alienígena",
            en: "Alien",
            fr: "Extraterrestre",
            it: "Alieno",
            pt: "Alienígena",
            de: "Außerirdischer"
          },
          %{
            es: "Unicornio",
            en: "Unicorn",
            fr: "Licorne",
            it: "Unicorno",
            pt: "Unicórnio",
            de: "Einhorn"
          },
          %{es: "Zombi", en: "Zombie", fr: "Zombie", it: "Zombie", pt: "Zumbi", de: "Zombie"},
          %{
            es: "Papá Noel",
            en: "Santa Claus",
            fr: "Père Noël",
            it: "Babbo Natale",
            pt: "Papai Noel",
            de: "Weihnachtsmann"
          },
          %{es: "Hada", en: "Fairy", fr: "Fée", it: "Fata", pt: "Fada", de: "Fee"},
          %{es: "Bruja", en: "Witch", fr: "Sorcière", it: "Strega", pt: "Bruxa", de: "Hexe"},
          %{es: "Gigante", en: "Giant", fr: "Géant", it: "Gigante", pt: "Gigante", de: "Riese"},
          %{
            es: "Dinosaurio",
            en: "Dinosaur",
            fr: "Dinosaure",
            it: "Dinosauro",
            pt: "Dinossauro",
            de: "Dinosaurier"
          },
          %{
            es: "Caballero",
            en: "Knight",
            fr: "Chevalier",
            it: "Cavaliere",
            pt: "Cavaleiro",
            de: "Ritter"
          },
          %{
            es: "Princesa",
            en: "Princess",
            fr: "Princesse",
            it: "Principessa",
            pt: "Princesa",
            de: "Prinzessin"
          },
          %{es: "Rey", en: "King", fr: "Roi", it: "Re", pt: "Rei", de: "König"},
          %{
            es: "Superhéroe",
            en: "Superhero",
            fr: "Super-héros",
            it: "Supereroe",
            pt: "Super-herói",
            de: "Superheld"
          },
          %{es: "Momia", en: "Mummy", fr: "Momie", it: "Mummia", pt: "Múmia", de: "Mumie"},
          %{
            es: "Hombre lobo",
            en: "Werewolf",
            fr: "Loup-garou",
            it: "Lupo mannaro",
            pt: "Lobisomem",
            de: "Werwolf"
          },
          %{es: "Ninja", en: "Ninja", fr: "Ninja", it: "Ninja", pt: "Ninja", de: "Ninja"},
          %{
            es: "Muñeco de nieve",
            en: "Snowman",
            fr: "Bonhomme de neige",
            it: "Pupazzo di neve",
            pt: "Boneco de neve",
            de: "Schneemann"
          },
          %{
            es: "Vaquero",
            en: "Cowboy",
            fr: "Cow-boy",
            it: "Cowboy",
            pt: "Vaqueiro",
            de: "Cowboy"
          }
        ]
      }
    ]
  end
end
