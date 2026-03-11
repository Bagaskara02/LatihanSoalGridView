class Game {
  int id;
  final String judul;
  final String deskripsi;
  final String gambar;
  final String TanggalRilis;
  

  Game({
    required this.id,
    required this.judul,
    required this.deskripsi,
    required this.TanggalRilis,
    required this.gambar,
  });
}

final List<Game> gameList = [
  Game(
    id: 1,
    judul: "Resident Evil Requiem",
    deskripsi: "A new era of survival horror arrives with Resident Evil Requiem, the latest and most immersive entry yet in the iconic Resident Evil series. Experience terrifying survival horror with FBI analyst Grace Ashcroft, and dive into pulse-pounding action with legendary agent Leon S. Kennedy.",
    TanggalRilis: "CAPCOM - February 27, 2026 ",
    gambar: "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/3764200/ce5437442768e38eb575f205ab9397d0264017b0/header.jpg?t=1772587704",
  ),
  Game(
    id: 2,
    judul: "PlayerUnknown's Battlegrounds",
    deskripsi: "PlayerUnknown's Battlegrounds (PUBG) is a battle royale game developed and published by Krafton, a subsidiary of South Korean video game company Bluehole. The game is based on the 2000 Japanese film Battle Royale, and it features up to 100 players parachuting onto an island to scavenge for weapons and equipment to kill others while avoiding getting killed themselves. The available safe area of the game's map decreases in size over time, directing surviving players into tighter areas to force encounters. The last player or team standing wins the round.",
    TanggalRilis: "Krafton - December 21, 2017",
    gambar: "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/578080/841ea38bc58cabb70aef65365cf50bc2d79329d9/header.jpg?t=1764817633",
  ),
  Game(
    id: 3,
    judul:"Grand Theft Auto V",
    deskripsi: "Grand Theft Auto V (GTA V) is an action-adventure game developed by Rockstar North and published by Rockstar Games. It is the fifteenth installment in the Grand Theft Auto series and was released in September 2013 for PlayStation 3 and Xbox 360, followed by a release for PlayStation 4 and Xbox One in November 2014, and finally for Microsoft Windows in April 2015. The game is set in the fictional state of San Andreas, which is based on Southern California, and follows three protagonists as they plan and execute a series of heists while under pressure from a government agency.",
    TanggalRilis: "Rockstar Games - September 17, 2013",
    gambar: "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/3240220/header.jpg?t=1765479644",
  ),
  Game(
    id: 4,
    judul: "EA SPORTS FC 24",
    deskripsi: "EA SPORTS FC 24 is the latest installment in the popular football simulation series developed by EA Sports. The game features enhanced graphics, improved gameplay mechanics, and a wide range of teams and players from around the world. With new modes and features, EA SPORTS FC 24 offers an immersive football experience for fans of the sport.",
    TanggalRilis: "EA Sports - September 29, 2023",
    gambar: "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/3405690/2d96aa1b06e453cd62dae9029d412f19e61932c3/header.jpg?t=1769020260"
  ),
  Game(
    id: 5,
    judul: "The Last of Us™ Part II Remastered",
    deskripsi: "The Last of Us Part II Remastered is a remastered version of the critically acclaimed game, developed by Naughty Dog and published by Sony Interactive Entertainment. The game follows the story of Joel and Ellie as they navigate a post-apocalyptic world filled with infected creatures and hostile survivors. With enhanced graphics, improved gameplay mechanics, and additional content, The Last of Us Part II Remastered offers both new players and fans of the original an immersive and emotional gaming experience.",
    TanggalRilis: "Naughty Dog - April 3, 2025",
    gambar: "https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2531310/header.jpg?t=1750959180"
  ),
];
