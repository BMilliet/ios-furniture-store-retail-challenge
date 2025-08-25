import Foundation

struct DatabaseMock {
    func jsonData() -> Data {
        """
        [
            {
              "id": "1",
              "name": "Serenity Sofa",
      "category": "Living Room Furniture",
      "brand": "ComfortHaven",
      "description":
        "Experience pure comfort with the Serenity Sofa. Its plush cushions and modern design make it the perfect centerpiece for your living room.",
      "price": 2495.5202143
    },
    {
      "id": "2",
      "name": "Zenith Dining Table",
      "category": "Dining Room Furniture",
      "brand": "ElegantDesigns",
      "description":
        "Dine in style with the Zenith Dining Table. Crafted with precision, this table combines elegance with functionality for memorable meals.",
      "price": 448.2297972
    },
    {
      "id": "3",
      "name": "Tranquil Bed Frame",
      "category": "Bedroom Furniture",
      "brand": "DreamCraft",
      "description":
        "Transform your bedroom into a haven of tranquility with the Tranquil Bed Frame. Its sleek design and sturdy construction ensure a restful night's sleep.",
      "price": 2532.1244600
    },
    {
      "id": "4",
      "name": "Harmony Lounge Chair",
      "category": "Living Room Furniture",
      "brand": "CozyCorner",
      "description":
        "Find your harmony with the Harmony Lounge Chair. Its ergonomic design and soft upholstery create a cozy corner for relaxation.",
      "price": 36.042448014
    },
    {
      "id": "5",
      "name": "Rustic Retreat Coffee Table",
      "category": "Living Room Furniture",
      "brand": "RusticCraft",
      "description":
        "Bring the charm of a rustic retreat to your living room with the Rustic Retreat Coffee Table. Crafted from reclaimed wood, it adds character to your space.",
      "price": 148.6776504
    },
    {
      "id": "6",
      "name": "Urban Elegance Desk",
      "category": "Home Office Furniture",
      "brand": "ModernWorkspace",
      "description":
        "Achieve urban elegance with the ModernWorkspace Desk. Its sleek lines and ample workspace make it an ideal addition to your home office.",
      "price": 1571.43027
    },
    {
      "id": "7",
      "name": "Sunset Breeze Outdoor Chair",
      "category": "Outdoor Furniture",
      "brand": "OutdoorOasis",
      "description":
        "Enjoy the sunset in style with the Sunset Breeze Outdoor Chair. Its weather-resistant materials ensure durability, making it a perfect addition to your outdoor oasis.",
      "price": 1821.2528478
    },
    {
      "id": "8",
      "name": "Cosmic Comfort Ottoman",
      "category": "Living Room Furniture",
      "brand": "LoungeLux",
      "description":
        "Extend the comfort of the Cosmic Comfort collection with the matching Ottoman. Its plush cushioning and versatile design make it a must-have for relaxation.",
      "price": 2003.7537993
    },
    {
      "id": "9",
      "name": "Whispering Woods Wardrobe",
      "category": "Bedroom Furniture",
      "brand": "NatureCraft",
      "description":
        "Create a natural retreat with the Whispering Woods Wardrobe. Its wooden finish and ample storage space bring the serenity of nature into your bedroom.",
      "price": 998.892686
    },
    {
      "id": "10",
      "name": "Tech Savvy Bookshelf",
      "category": "Home Office Furniture",
      "brand": "TechSavvyDecor",
      "description":
        "Combine technology and style with the Tech Savvy Bookshelf. Its modern design and integrated charging ports make it a smart addition to your home office.",
      "price": 645.8061163
    },
    {
      "id": "11",
      "name": "Nature's Embrace Bedside Table",
      "category": "Bedroom Furniture",
      "brand": "NatureCraft",
      "description":
        "Bring the outdoors inside with the Nature's Embrace Bedside Table. Its natural wood finish and minimalist design add a touch of nature to your bedroom decor.",
      "price": 788.38210000
    },
    {
      "id": "12",
      "name": "Modern Marvel Sectional Sofa",
      "category": "Living Room Furniture",
      "brand": "ModernComfort",
      "description":
        "Experience the marvel of modern design with the Modern Marvel Sectional Sofa. Its modular structure and premium fabric create a contemporary centerpiece for your living space.",
      "price": 850.030387980
    },
    {
      "id": "13",
      "name": "Coastal Retreat Dining Set",
      "category": "Dining Room Furniture",
      "brand": "CoastalChic",
      "description":
        "Dine by the sea with the Coastal Retreat Dining Set. Its coastal-inspired design and durable materials make it a perfect addition to beachfront homes and seaside retreats.",
      "price": 2609.780729
    },
    {
      "id": "14",
      "name": "Elegance Enigma Lounge Chair",
      "category": "Living Room Furniture",
      "brand": "ElegantDesigns",
      "description":
        "Unravel the mystery of elegance with the Elegance Enigma Lounge Chair. Its sculptural design and luxurious upholstery make it a statement piece in any sophisticated living room.",
      "price": 1035.1441406
    },
    {
      "id": "15",
      "name": "Sleek Sensation Console Table",
      "category": "Living Room Furniture",
      "brand": "ModernWorkspace",
      "description":
        "Create a sensation of modernity with the Sleek Sensation Console Table. Its sleek lines and polished surfaces make it a minimalist yet eye-catching addition to your living room.",
      "price": 2590.9317824
    },
    {
      "id": "16",
      "name": "Harmony Heights Dresser",
      "category": "Bedroom Furniture",
      "brand": "CozyCorner",
      "description":
        "Achieve harmony in your bedroom with the Harmony Heights Dresser. Its tall design and ample storage bring both functionality and elegance to your sleeping space.",
      "price": 2884.860796
    },
    {
      "id": "17",
      "name": "Whimsical Wonder Dining Table",
      "category": "Dining Room Furniture",
      "brand": "FantasyFurniture",
      "description":
        "Enter the world of whimsy with the Whimsical Wonder Dining Table. Its playful design and sturdy construction make it a delightful addition to family dinners and gatherings.",
      "price": 775.32520
    },
    {
      "id": "18",
      "name": "Tech Haven Home Office Chair",
      "category": "Home Office Furniture",
      "brand": "TechSavvyDecor",
      "description":
        "Create a haven for productivity with the Tech Haven Home Office Chair. Its ergonomic design and tech-friendly features make it the perfect companion for work or study.",
      "price": 1568.529437
    },
    {
      "id": "19",
      "name": "Outdoor Oasis Hammock",
      "category": "Outdoor Furniture",
      "brand": "OutdoorOasis",
      "description":
        "Sway in the breeze with the Outdoor Oasis Hammock. Its durable materials and easy assembly make it a must-have for lazy afternoons in your outdoor sanctuary.",
      "price": 362.78623857736
    },
    {
      "id": "20",
      "name": "Artful Ascent Bookshelf",
      "category": "Home Office Furniture",
      "brand": "ArtfulLiving",
      "description":
        "Ascend to artistic heights with the Artful Ascent Bookshelf. Its unique design and tiered shelves provide a visually stunning display for your literary collection and decor.",
      "price": 102.5710980295
    },
    {
      "id": "21",
      "name": "Ethereal Elegance Armchair",
      "category": "Living Room Furniture",
      "brand": "ElegantDesigns",
      "description":
        "Experience ethereal elegance with the Ethereal Elegance Armchair. Its graceful curves and premium upholstery create a sophisticated seating option for your living room.",
      "price": 1797.22651
    },
    {
      "id": "22",
      "name": "Urban Zen Coffee Table",
      "category": "Living Room Furniture",
      "brand": "ModernWorkspace",
      "description":
        "Achieve urban zen with the Urban Zen Coffee Table. Its fusion of modern lines and tranquil design make it a centerpiece that balances style and serenity in your living space.",
      "price": 80.3327289
    },
    {
      "id": "23",
      "name": "Sculpted Serenity Outdoor Set",
      "category": "Outdoor Furniture",
      "brand": "ArtfulLiving",
      "description":
        "Bring art to your outdoor space with the Sculpted Serenity Outdoor Set. Its sculptural design and durable materials create an inviting oasis for relaxation and conversation.",
      "price": 2316.71918
    },
    {
      "id": "24",
      "name": "SmartStyle Sideboard",
      "category": "Dining Room Furniture",
      "brand": "TechSavvyDecor",
      "description":
        "Infuse your dining area with smart style using the SmartStyle Sideboard. Its sleek design and smart storage options make it a functional and fashionable addition to your space.",
      "price": 1055.661535
    },
    {
      "id": "25",
      "name": "Nature's Palette Dining Chairs",
      "category": "Dining Room Furniture",
      "brand": "NatureCraft",
      "description":
        "Embrace nature's palette with the Nature's Palette Dining Chairs. Their organic design and vibrant colors bring a touch of the outdoors to your dining experience.",
      "price": 2095.086041
    },
    {
      "id": "26",
      "name": "Cozy Comfort Canopy Bed",
      "category": "Bedroom Furniture",
      "brand": "CozyCorner",
      "description":
        "Find comfort in the Cozy Comfort Canopy Bed. Its canopy design and plush headboard create a cocoon of coziness for a restful night's sleep.",
      "price": 2980.70672321
    },
    {
      "id": "27",
      "name": "Sleek Sanctuary Dressing Table",
      "category": "Bedroom Furniture",
      "brand": "ModernWorkspace",
      "description":
        "Transform your bedroom into a sleek sanctuary with the Sleek Sanctuary Dressing Table. Its modern design and ample storage make it a functional and stylish addition to your space.",
      "price": 1855.48060776
    },
    {
      "id": "28",
      "name": "Luminous Lounge Ottoman",
      "category": "Living Room Furniture",
      "brand": "LuxuryLiving",
      "description":
        "Add a touch of luxury with the Luminous Lounge Ottoman. Its luminous upholstery and versatile design make it an elegant addition to your living room ensemble.",
      "price": 1683.25
    },
    {
      "id": "29",
      "name": "Whispering Winds Bookshelf",
      "category": "Home Office Furniture",
      "brand": "NatureInspired",
      "description":
        "Let the whispers of nature surround you with the Whispering Winds Bookshelf. Its organic design and varied shelves create a harmonious display for your favorite books and decor.",
      "price": 2178.8001
    },
    {
      "id": "30",
      "name": "Contemporary Cascade Dining Table",
      "category": "Dining Room Furniture",
      "brand": "ModernComfort",
      "description":
        "Experience the cascade of contemporary design with the Contemporary Cascade Dining Table. Its unique silhouette and sturdy construction make it a focal point for memorable meals.",
      "price": 693.68006
    },
    {
      "id": "31",
      "name": "Retro Revival Recliner",
      "category": "Living Room Furniture",
      "brand": "VintageVibes",
      "description":
        "Bring back the retro vibe with the Retro Revival Recliner. Its nostalgic design and comfortable cushioning make it the perfect spot to unwind and relax.",
      "price": 639.411343
    },
    {
      "id": "32",
      "name": "Sun-Kissed Outdoor Lounge Set",
      "category": "Outdoor Furniture",
      "brand": "OutdoorOasis",
      "description":
        "Bask in the sun with the Sun-Kissed Outdoor Lounge Set. Crafted from weather-resistant materials, it provides a comfortable and stylish retreat for sunny afternoons.",
      "price": 412.0749885
    },
    {
      "id": "33",
      "name": "Eco-friendly Elegance Bed Frame",
      "category": "Bedroom Furniture",
      "brand": "GreenLiving",
      "description":
        "Sleep sustainably with the Eco-friendly Elegance Bed Frame. Its eco-conscious design and elegant aesthetics make it a statement piece for environmentally conscious bedrooms.",
      "price": 525.76204211
    },
    {
      "id": "34",
      "name": "Mid-Century Masterpiece Sideboard",
      "category": "Dining Room Furniture",
      "brand": "RetroElegance",
      "description":
        "Add a touch of mid-century charm to your dining space with the Mid-Century Masterpiece Sideboard. Its clean lines and ample storage make it a stylish and functional choice.",
      "price": 411.13263678
    },
    {
      "id": "35",
      "name": "Coastal Comfort Hammock Chair",
      "category": "Living Room Furniture",
      "brand": "CoastalChic",
      "description":
        "Embrace coastal comfort with the Coastal Comfort Hammock Chair. Its airy design and comfortable seating create a coastal retreat in the heart of your living room.",
      "price": 1035.2219
    },
    {
      "id": "36",
      "name": "Artistic Reflections Mirror",
      "category": "Home Decor",
      "brand": "ArtisticReflections",
      "description":
        "Reflect your artistic taste with the Artistic Reflections Mirror. Its unique shape and artistic frame add a touch of elegance to any room, reflecting both light and style.",
      "price": 2264.98236
    },
    {
      "id": "37",
      "name": "Morning Bliss Breakfast Nook",
      "category": "Kitchen Furniture",
      "brand": "MorningJoy",
      "description":
        "Start your day in bliss with the Morning Bliss Breakfast Nook. This charming corner set provides a cozy space for your morning rituals, bringing joy to your kitchen.",
      "price": 772.9314
    },
    {
      "id": "38",
      "name": "Natural Harmony Console Table",
      "category": "Living Room Furniture",
      "brand": "NatureInspired",
      "description":
        "Create natural harmony in your living room with the Natural Harmony Console Table. Its organic design and wooden finish provide a serene focal point for your decor.",
      "price": 448.680514
    },
    {
      "id": "39",
      "name": "Green Oasis Plant Stand",
      "category": "Home Decor",
      "brand": "GreenLiving",
      "description":
        "Bring the outdoors in with the Green Oasis Plant Stand. This eco-friendly stand allows you to display your favorite plants in a sustainable and stylish manner, creating a green oasis in your home.",
      "price": 557.57663
    },
    {
      "id": "40",
      "name": "Starry Night Canopy Bed",
      "category": "Bedroom Furniture",
      "brand": "DreamscapeDesign",
      "description":
        "Sleep under the stars with the Starry Night Canopy Bed. Its elegant canopy design and twinkling lights create a dreamy atmosphere, making bedtime a magical experience.",
      "price": 1779.1641
    },
    {
      "id": "41",
      "name": "Contemporary Cloud Loveseat",
      "category": "Living Room Furniture",
      "brand": "ModernComfort",
      "description":
        "Float on a cloud of comfort with the Contemporary Cloud Loveseat. Its plush cushions and modern design create a cozy and stylish seating arrangement for your living space.",
      "price": 211.87865
    },
    {
      "id": "42",
      "name": "Zen Garden Outdoor Dining Table",
      "category": "Outdoor Furniture",
      "brand": "OutdoorElegance",
      "description":
        "Dine in the serenity of a Zen garden with the Zen Garden Outdoor Dining Table. Its elegant design and durable materials make it a perfect centerpiece for al fresco meals.",
      "price": 1965.05718
    },
    {
      "id": "43",
      "name": "Family Nest Bunk Bed",
      "category": "Bedroom Furniture",
      "brand": "FamilyNest",
      "description":
        "Create a cozy nest for siblings with the Family Nest Bunk Bed. Its sturdy construction and space-saving design make it an ideal choice for shared bedrooms.",
      "price": 1719.093
    },
    {
      "id": "44",
      "name": "Artful Living Accent Chair",
      "category": "Living Room Furniture",
      "brand": "ArtfulLiving",
      "description":
        "Infuse art into your living space with the Artful Living Accent Chair. Its unique design and vibrant colors make it a statement piece that elevates the aesthetic of any room.",
      "price": 1249.82
    },
    {
      "id": "45",
      "name": "Rustic Craft Dining Table",
      "category": "Dining Room Furniture",
      "brand": "RusticCraft",
      "description":
        "Bring the charm of rustic craftsmanship to your dining area with the Rustic Craft Dining Table. Its wooden finish and robust design create a warm and inviting atmosphere.",
      "price": 472.06800
    },
    {
      "id": "46",
      "name": "Tech Savvy Storage Ottoman",
      "category": "Living Room Furniture",
      "brand": "TechSavvyDecor",
      "description":
        "Optimize your living space with the Tech Savvy Storage Ottoman. This multifunctional piece not only provides a comfortable seat but also offers hidden storage for your essentials.",
      "price": 627.74579
    },
    {
      "id": "47",
      "name": "Nature's Touch Coffee Table",
      "category": "Living Room Furniture",
      "brand": "NatureInspired",
      "description":
        "Bring a touch of nature into your living room with the Nature's Touch Coffee Table. Its organic design and natural materials create a harmonious focal point for your decor.",
      "price": 2488.7472822228083
    },
    {
      "id": "48",
      "name": "Modern Workspace Desk",
      "category": "Home Office Furniture",
      "brand": "ModernWorkspace",
      "description":
        "Transform your work area with the Modern Workspace Desk. Its minimalist design and functional features make it an ideal workspace for productivity with a touch of modern sophistication.",
      "price": 1896.2403239491541
    },
    {
      "id": "49",
      "name": "Crystal Elegance Console Table",
      "category": "Living Room Furniture",
      "brand": "CrystalElegance",
      "description":
        "Add a touch of elegance with the Crystal Elegance Console Table. Its glass top and refined frame create a sophisticated look, making it a perfect addition to your entryway or living room.",
      "price": 1796.1051195774073
    },
    {
      "id": "50",
      "name": "Fantasy Furniture Bookshelf",
      "category": "Home Office Furniture",
      "brand": "FantasyFurniture",
      "description":
        "Let your imagination soar with the Fantasy Furniture Bookshelf. Its whimsical design and imaginative shelves provide a magical display for your favorite books and decor.",
      "price": 2017.346470651406
    },
    {
      "id": "51",
      "name": "Luxury Living Lounge Chair",
      "category": "Living Room Furniture",
      "brand": "LuxuryLiving",
      "description":
        "Indulge in luxury with the Luxury Living Lounge Chair. Its decadent design, premium upholstery, and ergonomic shape create a haven for relaxation, making it the epitome of sophisticated comfort.",
      "price": 2263.198955341114
    },
    {
      "id": "52",
      "name": "Sunset Living Outdoor Sectional",
      "category": "Outdoor Furniture",
      "brand": "SunsetLiving",
      "description":
        "Experience outdoor living at its finest with the Sunset Living Outdoor Sectional. This versatile sectional set combines style and durability, providing a chic and comfortable space for al fresco gatherings.",
      "price": 2052.3600906427773
    },
    {
      "id": "53",
      "name": "Dreamy Designs Canopy Bed",
      "category": "Bedroom Furniture",
      "brand": "DreamyDesigns",
      "description":
        "Turn your bedroom into a dreamscape with the Dreamy Designs Canopy Bed. Its ethereal canopy design and plush upholstery create a magical space for restful nights.",
      "price": 2793.551981973257
    },
    {
      "id": "54",
      "name": "Modern Comfort Sectional Sofa",
      "category": "Living Room Furniture",
      "brand": "ModernComfort",
      "description":
        "Experience the comfort of modern design with the Modern Comfort Sectional Sofa. Its modular structure and premium fabric create a contemporary centerpiece for your living space.",
      "price": 752.1747370763328
    },
    {
      "id": "55",
      "name": "Coastal Elegance Dining Set",
      "category": "Dining Room Furniture",
      "brand": "CoastalChic",
      "description":
        "Dine with coastal charm with the Coastal Elegance Dining Set. Its beach-inspired design and durable materials make it a perfect addition to seaside homes and coastal retreats.",
      "price": 461.7110022881503
    },
    {
      "id": "56",
      "name": "Tech Savvy Accent Chair",
      "category": "Living Room Furniture",
      "brand": "TechSavvyDecor",
      "description":
        "Infuse technology and style with the Tech Savvy Accent Chair. Its modern design and integrated features make it a smart and stylish addition to your living room ensemble.",
      "price": 1963.9469695317448
    },
    {
      "id": "57",
      "name": "Nature's Tranquility Dresser",
      "category": "Bedroom Furniture",
      "brand": "NatureCraft",
      "description":
        "Achieve tranquility in your bedroom with the Nature's Tranquility Dresser. Its natural wood finish and spacious storage bring both calm and functionality to your sleeping space.",
      "price": 1542.3942852328612
    },
    {
      "id": "58",
      "name": "Fantasy Furniture Dining Table",
      "category": "Dining Room Furniture",
      "brand": "FantasyFurniture",
      "description":
        "Step into a world of fantasy with the Fantasy Furniture Dining Table. Its whimsical design and sturdy construction make it a delightful centerpiece for family dinners and gatherings.",
      "price": 1602.0861893140286
    },
    {
      "id": "59",
      "name": "Modern Oasis Home Office Chair",
      "category": "Home Office Furniture",
      "brand": "ModernWorkspace",
      "description":
        "Create an oasis for productivity with the Modern Oasis Home Office Chair. Its ergonomic design and modern features make it the perfect companion for work or study.",
      "price": 2681.5588250513083
    },
    {
      "id": "60",
      "name": "Outdoor Escape Hammock",
      "category": "Outdoor Furniture",
      "brand": "OutdoorOasis",
      "description":
        "Escape to the outdoors with the Outdoor Escape Hammock. Its durable materials and easy setup make it a must-have for relaxing afternoons in your outdoor sanctuary.",
      "price": 2589.7170388086133
    }
  ]
""".data(using: .utf8)!
    }
}
