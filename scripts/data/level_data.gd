extends Control

# Data level, musuh, kalimat perintah, dan karakter pemain.

var levels: Array = [
	{
		"name": "Pixel Village",
		"bg": "res://assets/backgrounds/background_01_pixel_village.png",
		"enemy": "Word Slime",
		"enemy_tex": "res://assets/enemies/enemy_word_slime.png",
		"sentences_en": [
			{
				"text": "ATTACK THE SLIME NOW",
				"meaning": "Serang slime itu sekarang",
				"syllables": "AT-TACK  •  THE  •  SLIME  •  NOW",
				"phonetic": "eh-TEK  •  dhe  •  SLAIM  •  NAU",
				"words": [
					{"w": "ATTACK", "s": "AT-TACK", "p": "eh-TEK"},
					{"w": "THE", "s": "THE", "p": "dhe"},
					{"w": "SLIME", "s": "SLIME", "p": "SLAIM"},
					{"w": "NOW", "s": "NOW", "p": "NAU"}
				]
			},
			{
				"text": "CAST THE MAGIC FIRE",
				"meaning": "Rapalkan api sihir",
				"syllables": "CAST  •  THE  •  MA-GIC  •  FI-RE",
				"phonetic": "KEST  •  dhe  •  ME-jik  •  FA-yer",
				"words": [
					{"w": "CAST", "s": "CAST", "p": "KEST"},
					{"w": "THE", "s": "THE", "p": "dhe"},
					{"w": "MAGIC", "s": "MA-GIC", "p": "ME-jik"},
					{"w": "FIRE", "s": "FI-RE", "p": "FA-yer"}
				]
			},
			{
				"text": "PROTECT THE PIXEL VILLAGE",
				"meaning": "Lindungi desa pixel ini",
				"syllables": "PRO-TECT  •  THE  •  PIX-EL  •  VIL-LAGE",
				"phonetic": "pro-TEK  •  dhe  •  PIK-sel  •  VI-lij",
				"words": [
					{"w": "PROTECT", "s": "PRO-TECT", "p": "pro-TEK"},
					{"w": "THE", "s": "THE", "p": "dhe"},
					{"w": "PIXEL", "s": "PIX-EL", "p": "PIK-sel"},
					{"w": "VILLAGE", "s": "VIL-LAGE", "p": "VI-lij"}
				]
			},
			{
				"text": "STRIKE WITH FULL POWER",
				"meaning": "Serang dengan kekuatan penuh",
				"syllables": "STRIKE  •  WITH  •  FULL  •  POW-ER",
				"phonetic": "STRAIK  •  with  •  FUL  •  PAU-wer",
				"words": [
					{"w": "STRIKE", "s": "STRIKE", "p": "STRAIK"},
					{"w": "WITH", "s": "WITH", "p": "with"},
					{"w": "FULL", "s": "FULL", "p": "FUL"},
					{"w": "POWER", "s": "POW-ER", "p": "PAU-wer"}
				]
			},
			{
				"text": "SHIELD MYSELF FROM HARM",
				"meaning": "Lindungi diriku dari bahaya",
				"syllables": "SHIELD  •  MY-SELF  •  FROM  •  HARM",
				"phonetic": "SHILD  •  mai-SELF  •  from  •  HARM",
				"words": [
					{"w": "SHIELD", "s": "SHIELD", "p": "SHILD"},
					{"w": "MYSELF", "s": "MY-SELF", "p": "mai-SELF"},
					{"w": "FROM", "s": "FROM", "p": "from"},
					{"w": "HARM", "s": "HARM", "p": "HARM"}
				]
			}
		],
		"sentences_id": [
			{
				"text": "SERANG MUSUH ITU SEKARANG",
				"meaning": "Attack that enemy now",
				"syllables": "SE-RANG  •  MU-SUH  •  I-TU  •  SE-KA-RANG",
				"phonetic": "se-RANG  •  mu-SUH  •  i-TU  •  se-KA-rang",
				"words": [
					{"w": "SERANG", "s": "SE-RANG", "p": "se-RANG"},
					{"w": "MUSUH", "s": "MU-SUH", "p": "mu-SUH"},
					{"w": "ITU", "s": "I-TU", "p": "i-TU"},
					{"w": "SEKARANG", "s": "SE-KA-RANG", "p": "se-KA-rang"}
				]
			},
			{
				"text": "KELUARKAN BOLA API SIHIR",
				"meaning": "Cast the magic fireball",
				"syllables": "KE-LU-AR-KAN  •  BO-LA  •  A-PI  •  SI-HIR",
				"phonetic": "ke-lu-AR-kan  •  BO-la  •  A-pi  •  SI-hir",
				"words": [
					{"w": "KELUARKAN", "s": "KE-LU-AR-KAN", "p": "ke-lu-AR-kan"},
					{"w": "BOLA", "s": "BO-LA", "p": "BO-la"},
					{"w": "API", "s": "A-PI", "p": "A-pi"},
					{"w": "SIHIR", "s": "SI-HIR", "p": "SI-hir"}
				]
			},
			{
				"text": "LINDUNGI DESA KITA SEKARANG",
				"meaning": "Protect our village now",
				"syllables": "LIN-DU-NGI  •  DE-SA  •  KI-TA  •  SE-KA-RANG",
				"phonetic": "lin-DU-ngi  •  DE-sa  •  KI-ta  •  se-KA-rang",
				"words": [
					{"w": "LINDUNGI", "s": "LIN-DU-NGI", "p": "lin-DU-ngi"},
					{"w": "DESA", "s": "DE-SA", "p": "DE-sa"},
					{"w": "KITA", "s": "KI-TA", "p": "KI-ta"},
					{"w": "SEKARANG", "s": "SE-KA-RANG", "p": "se-KA-rang"}
				]
			},
			{
				"text": "HANCURKAN SLIME DENGAN SUARA",
				"meaning": "Destroy the slime with voice",
				"syllables": "HAN-CUR-KAN  •  SLIME  •  DE-NGAN  •  SU-A-RA",
				"phonetic": "han-CUR-kan  •  SLAIM  •  de-NGAN  •  su-A-ra",
				"words": [
					{"w": "HANCURKAN", "s": "HAN-CUR-KAN", "p": "han-CUR-kan"},
					{"w": "SLIME", "s": "SLIME", "p": "SLAIM"},
					{"w": "DENGAN", "s": "DE-NGAN", "p": "de-NGAN"},
					{"w": "SUARA", "s": "SU-A-RA", "p": "su-A-ra"}
				]
			}
		]
	},
	{
		"name": "Dark Forest",
		"bg": "res://assets/backgrounds/background_02_dark_forest.png",
		"enemy": "Dark Wolf",
		"enemy_tex": "res://assets/enemies/enemy_dark_wolf.png",
		"sentences_en": [
			{
				"text": "SUMMON THE LIGHTNING BOLT",
				"meaning": "Panggil sambaran petir",
				"syllables": "SUM-MON  •  THE  •  LIGHT-NING  •  BOLT",
				"phonetic": "SA-men  •  dhe  •  LAIT-ning  •  BOLT",
				"words": [
					{"w": "SUMMON", "s": "SUM-MON", "p": "SA-men"},
					{"w": "THE", "s": "THE", "p": "dhe"},
					{"w": "LIGHTNING", "s": "LIGHT-NING", "p": "LAIT-ning"},
					{"w": "BOLT", "s": "BOLT", "p": "BOLT"}
				]
			},
			{
				"text": "CHASE AWAY THE DARK WOLF",
				"meaning": "Usir serigala kegelapan itu",
				"syllables": "CHASE  •  A-WAY  •  THE  •  DARK  •  WOLF",
				"phonetic": "CHEIS  •  e-WEI  •  dhe  •  DARK  •  WULF",
				"words": [
					{"w": "CHASE", "s": "CHASE", "p": "CHEIS"},
					{"w": "AWAY", "s": "A-WAY", "p": "e-WEI"},
					{"w": "THE", "s": "THE", "p": "dhe"},
					{"w": "DARK", "s": "DARK", "p": "DARK"},
					{"w": "WOLF", "s": "WOLF", "p": "WULF"}
				]
			},
			{
				"text": "LIGHT UP THE DARK FOREST",
				"meaning": "Terangi hutan yang gelap",
				"syllables": "LIGHT  •  UP  •  THE  •  DARK  •  FO-REST",
				"phonetic": "LAIT  •  AP  •  dhe  •  DARK  •  FO-rest",
				"words": [
					{"w": "LIGHT", "s": "LIGHT", "p": "LAIT"},
					{"w": "UP", "s": "UP", "p": "AP"},
					{"w": "THE", "s": "THE", "p": "dhe"},
					{"w": "DARK", "s": "DARK", "p": "DARK"},
					{"w": "FOREST", "s": "FO-REST", "p": "FO-rest"}
				]
			},
			{
				"text": "STAND BRAVE AND FIGHT NOW",
				"meaning": "Berdiri berani dan bertarung sekarang",
				"syllables": "STAND  •  BRAVE  •  AND  •  FIGHT  •  NOW",
				"phonetic": "STEND  •  BREIV  •  end  •  FAIT  •  NAU",
				"words": [
					{"w": "STAND", "s": "STAND", "p": "STEND"},
					{"w": "BRAVE", "s": "BRAVE", "p": "BREIV"},
					{"w": "AND", "s": "AND", "p": "end"},
					{"w": "FIGHT", "s": "FIGHT", "p": "FAIT"},
					{"w": "NOW", "s": "NOW", "p": "NAU"}
				]
			},
			{
				"text": "PIERCE THROUGH THE DARK SHADOW",
				"meaning": "Tembus bayangan kegelapan itu",
				"syllables": "PIERCE  •  THROUGH  •  THE  •  DARK  •  SHA-DOW",
				"phonetic": "PIRS  •  THRU  •  dhe  •  DARK  •  SYE-dou",
				"words": [
					{"w": "PIERCE", "s": "PIERCE", "p": "PIRS"},
					{"w": "THROUGH", "s": "THROUGH", "p": "THRU"},
					{"w": "THE", "s": "THE", "p": "dhe"},
					{"w": "DARK", "s": "DARK", "p": "DARK"},
					{"w": "SHADOW", "s": "SHA-DOW", "p": "SYE-dou"}
				]
			}
		],
		"sentences_id": [
			{
				"text": "PANGGIL PETIR DARI LANGIT",
				"meaning": "Summon lightning from the sky",
				"syllables": "PANG-GIL  •  PE-TIR  •  DA-RI  •  LA-NGIT",
				"phonetic": "PANG-gil  •  pe-TIR  •  DA-ri  •  LA-ngit",
				"words": [
					{"w": "PANGGIL", "s": "PANG-GIL", "p": "PANG-gil"},
					{"w": "PETIR", "s": "PE-TIR", "p": "pe-TIR"},
					{"w": "DARI", "s": "DA-RI", "p": "DA-ri"},
					{"w": "LANGIT", "s": "LA-NGIT", "p": "LA-ngit"}
				]
			},
			{
				"text": "USIR SERIGALA HUTAN GELAP",
				"meaning": "Chase away the dark forest wolf",
				"syllables": "U-SIR  •  SE-RI-GA-LA  •  HU-TAN  •  GE-LAP",
				"phonetic": "U-sir  •  se-ri-GA-la  •  HU-tan  •  ge-LAP",
				"words": [
					{"w": "USIR", "s": "U-SIR", "p": "U-sir"},
					{"w": "SERIGALA", "s": "SE-RI-GA-LA", "p": "se-ri-GA-la"},
					{"w": "HUTAN", "s": "HU-TAN", "p": "HU-tan"},
					{"w": "GELAP", "s": "GE-LAP", "p": "ge-LAP"}
				]
			},
			{
				"text": "MAJU DENGAN PENUH KEBERANIAN",
				"meaning": "Advance with full courage",
				"syllables": "MA-JU  •  DE-NGAN  •  PE-NUH  •  KE-BE-RA-NI-AN",
				"phonetic": "MA-ju  •  de-NGAN  •  pe-NUH  •  ke-be-ra-NI-an",
				"words": [
					{"w": "MAJU", "s": "MA-JU", "p": "MA-ju"},
					{"w": "DENGAN", "s": "DE-NGAN", "p": "de-NGAN"},
					{"w": "PENUH", "s": "PE-NUH", "p": "pe-NUH"},
					{"w": "KEBERANIAN", "s": "KE-BE-RA-NI-AN", "p": "ke-be-ra-NI-an"}
				]
			},
			{
				"text": "TEMBUS BAYANGAN KEGELAPAN ITU",
				"meaning": "Pierce through that dark shadow",
				"syllables": "TEM-BUS  •  BA-YA-NGAN  •  KE-GE-LA-PAN  •  I-TU",
				"phonetic": "tem-BUS  •  ba-YA-ngan  •  ke-ge-LA-pan  •  i-TU",
				"words": [
					{"w": "TEMBUS", "s": "TEM-BUS", "p": "tem-BUS"},
					{"w": "BAYANGAN", "s": "BA-YA-NGAN", "p": "ba-YA-ngan"},
					{"w": "KEGELAPAN", "s": "KE-GE-LA-PAN", "p": "ke-ge-LA-pan"},
					{"w": "ITU", "s": "I-TU", "p": "i-TU"}
				]
			}
		]
	},
	{
		"name": "Crystal Cave",
		"bg": "res://assets/backgrounds/background_03_crystal_cave.png",
		"enemy": "Crystia Dragon",
		"enemy_tex": "res://assets/enemies/enemy_crystia_dragon.png",
		"sentences_en": [
			{
				"text": "SHATTER THE CRYSTAL ARMOR",
				"meaning": "Hancurkan zirah kristal itu",
				"syllables": "SHAT-TER  •  THE  •  CRYS-TAL  •  AR-MOR",
				"phonetic": "SYE-ter  •  dhe  •  KRIS-tal  •  AR-mer",
				"words": [
					{"w": "SHATTER", "s": "SHAT-TER", "p": "SYE-ter"},
					{"w": "THE", "s": "THE", "p": "dhe"},
					{"w": "CRYSTAL", "s": "CRYS-TAL", "p": "KRIS-tal"},
					{"w": "ARMOR", "s": "AR-MOR", "p": "AR-mer"}
				]
			},
			{
				"text": "UNLEASH THE FROZEN BLIZZARD",
				"meaning": "Lepaskan badai salju beku",
				"syllables": "UN-LEASH  •  THE  •  FRO-ZEN  •  BLIZ-ZARD",
				"phonetic": "an-LISH  •  dhe  •  FROU-zen  •  BLI-zerd",
				"words": [
					{"w": "UNLEASH", "s": "UN-LEASH", "p": "an-LISH"},
					{"w": "THE", "s": "THE", "p": "dhe"},
					{"w": "FROZEN", "s": "FRO-ZEN", "p": "FROU-zen"},
					{"w": "BLIZZARD", "s": "BLIZ-ZARD", "p": "BLI-zerd"}
				]
			},
			{
				"text": "DEFEAT THE MIGHTY DRAGON",
				"meaning": "Kalahkan naga perkasa itu",
				"syllables": "DE-FEAT  •  THE  •  MIGH-TY  •  DRA-GON",
				"phonetic": "di-FIT  •  dhe  •  MAI-ti  •  DRE-gen",
				"words": [
					{"w": "DEFEAT", "s": "DE-FEAT", "p": "di-FIT"},
					{"w": "THE", "s": "THE", "p": "dhe"},
					{"w": "MIGHTY", "s": "MIGH-TY", "p": "MAI-ti"},
					{"w": "DRAGON", "s": "DRA-GON", "p": "DRE-gen"}
				]
			},
			{
				"text": "CALL DOWN THE METEOR STORM",
				"meaning": "Turunkan badai hujan meteor",
				"syllables": "CALL  •  DOWN  •  THE  •  ME-TE-OR  •  STORM",
				"phonetic": "KOL  •  DAUN  •  dhe  •  MI-ti-or  •  STORM",
				"words": [
					{"w": "CALL", "s": "CALL", "p": "KOL"},
					{"w": "DOWN", "s": "DOWN", "p": "DAUN"},
					{"w": "THE", "s": "THE", "p": "dhe"},
					{"w": "METEOR", "s": "ME-TE-OR", "p": "MI-ti-or"},
					{"w": "STORM", "s": "STORM", "p": "STORM"}
				]
			},
			{
				"text": "AWAKEN THE ANCIENT POWER",
				"meaning": "Bangkitkan kekuatan kuno",
				"syllables": "A-WA-KEN  •  THE  •  AN-CIENT  •  POW-ER",
				"phonetic": "e-WEI-ken  •  dhe  •  EIN-syent  •  PAU-wer",
				"words": [
					{"w": "AWAKEN", "s": "A-WA-KEN", "p": "e-WEI-ken"},
					{"w": "THE", "s": "THE", "p": "dhe"},
					{"w": "ANCIENT", "s": "AN-CIENT", "p": "EIN-syent"},
					{"w": "POWER", "s": "POW-ER", "p": "PAU-wer"}
				]
			}
		],
		"sentences_id": [
			{
				"text": "PECAHKAN PERISAI KRISTAL NAGA",
				"meaning": "Shatter the dragon crystal shield",
				"syllables": "PE-CAH-KAN  •  PE-RI-SAI  •  KRIS-TAL  •  NA-GA",
				"phonetic": "pe-CAH-kan  •  pe-RI-sai  •  KRIS-tal  •  NA-ga",
				"words": [
					{"w": "PECAHKAN", "s": "PE-CAH-KAN", "p": "pe-CAH-kan"},
					{"w": "PERISAI", "s": "PE-RI-SAI", "p": "pe-RI-sai"},
					{"w": "KRISTAL", "s": "KRIS-TAL", "p": "KRIS-tal"},
					{"w": "NAGA", "s": "NA-GA", "p": "NA-ga"}
				]
			},
			{
				"text": "TURUNKAN HUJAN METEOR BERAPI",
				"meaning": "Call down the fiery meteor rain",
				"syllables": "TU-RUN-KAN  •  HU-JAN  •  ME-TE-OR  •  BER-A-PI",
				"phonetic": "tu-RUN-kan  •  HU-jan  •  me-TE-or  •  ber-A-pi",
				"words": [
					{"w": "TURUNKAN", "s": "TU-RUN-KAN", "p": "tu-RUN-kan"},
					{"w": "HUJAN", "s": "HU-JAN", "p": "HU-jan"},
					{"w": "METEOR", "s": "ME-TE-OR", "p": "me-TE-or"},
					{"w": "BERAPI", "s": "BER-A-PI", "p": "ber-A-pi"}
				]
			},
			{
				"text": "KALAHKAN NAGA KRISTAL SEKARANG",
				"meaning": "Defeat the crystal dragon now",
				"syllables": "KA-LAH-KAN  •  NA-GA  •  KRIS-TAL  •  SE-KA-RANG",
				"phonetic": "ka-LAH-kan  •  NA-ga  •  KRIS-tal  •  se-KA-rang",
				"words": [
					{"w": "KALAHKAN", "s": "KA-LAH-KAN", "p": "ka-LAH-kan"},
					{"w": "NAGA", "s": "NA-GA", "p": "NA-ga"},
					{"w": "KRISTAL", "s": "KRIS-TAL", "p": "KRIS-tal"},
					{"w": "SEKARANG", "s": "SE-KA-RANG", "p": "se-KA-rang"}
				]
			},
			{
				"text": "BANGKITKAN KEKUATAN SUARA KUNO",
				"meaning": "Awaken the ancient voice power",
				"syllables": "BANG-KIT-KAN  •  KE-KU-A-TAN  •  SU-A-RA  •  KU-NO",
				"phonetic": "bang-KIT-kan  •  ke-ku-A-tan  •  su-A-ra  •  KU-no",
				"words": [
					{"w": "BANGKITKAN", "s": "BANG-KIT-KAN", "p": "bang-KIT-kan"},
					{"w": "KEKUATAN", "s": "KE-KU-A-TAN", "p": "ke-ku-A-tan"},
					{"w": "SUARA", "s": "SU-A-RA", "p": "su-A-ra"},
					{"w": "KUNO", "s": "KU-NO", "p": "KU-no"}
				]
			}
		]
	},
	{
		"name": "Ancient Castle",
		"bg": "res://assets/backgrounds/background_04_ancient_castle.png",
		"enemy": "Grammar Goblin",
		"enemy_tex": "res://assets/enemies/enemy_grammar_goblin.png",
		"sentences_en": [
			{
				"text": "SPEAK THE CORRECT SENTENCE",
				"meaning": "Ucapkan kalimat yang benar",
				"syllables": "SPEAK  •  THE  •  COR-RECT  •  SEN-TENCE",
				"phonetic": "SPIK  •  dhe  •  ke-REKT  •  SEN-tens",
				"words": [
					{"w": "SPEAK", "s": "SPEAK", "p": "SPIK"},
					{"w": "THE", "s": "THE", "p": "dhe"},
					{"w": "CORRECT", "s": "COR-RECT", "p": "ke-REKT"},
					{"w": "SENTENCE", "s": "SEN-TENCE", "p": "SEN-tens"}
				]
			},
			{
				"text": "BREAK THE GOBLIN SPELL NOW",
				"meaning": "Patahkan mantra goblin sekarang",
				"syllables": "BREAK  •  THE  •  GOB-LIN  •  SPELL  •  NOW",
				"phonetic": "BREIK  •  dhe  •  GOB-lin  •  SPEL  •  NAU",
				"words": [
					{"w": "BREAK", "s": "BREAK", "p": "BREIK"},
					{"w": "THE", "s": "THE", "p": "dhe"},
					{"w": "GOBLIN", "s": "GOB-LIN", "p": "GOB-lin"},
					{"w": "SPELL", "s": "SPELL", "p": "SPEL"},
					{"w": "NOW", "s": "NOW", "p": "NAU"}
				]
			},
			{
				"text": "DEFEND THE ANCIENT CASTLE",
				"meaning": "Pertahankan kastil kuno ini",
				"syllables": "DE-FEND  •  THE  •  AN-CIENT  •  CAS-TLE",
				"phonetic": "di-FEND  •  dhe  •  EIN-syent  •  KE-sel",
				"words": [
					{"w": "DEFEND", "s": "DE-FEND", "p": "di-FEND"},
					{"w": "THE", "s": "THE", "p": "dhe"},
					{"w": "ANCIENT", "s": "AN-CIENT", "p": "EIN-syent"},
					{"w": "CASTLE", "s": "CAS-TLE", "p": "KE-sel"}
				]
			},
			{
				"text": "RELEASE THE HOLY LIGHT BEAM",
				"meaning": "Lepaskan pancaran cahaya suci",
				"syllables": "RE-LEASE  •  THE  •  HO-LY  •  LIGHT  •  BEAM",
				"phonetic": "ri-LIS  •  dhe  •  HOU-li  •  LAIT  •  BIM",
				"words": [
					{"w": "RELEASE", "s": "RE-LEASE", "p": "ri-LIS"},
					{"w": "THE", "s": "THE", "p": "dhe"},
					{"w": "HOLY", "s": "HO-LY", "p": "HOU-li"},
					{"w": "LIGHT", "s": "LIGHT", "p": "LAIT"},
					{"w": "BEAM", "s": "BEAM", "p": "BIM"}
				]
			},
			{
				"text": "WORDS ARE MY GREATEST WEAPON",
				"meaning": "Kata-kata adalah senjata terhebatku",
				"syllables": "WORDS  •  ARE  •  MY  •  GREA-TEST  •  WEA-PON",
				"phonetic": "WERDS  •  AR  •  MAI  •  GREI-test  •  WE-pen",
				"words": [
					{"w": "WORDS", "s": "WORDS", "p": "WERDS"},
					{"w": "ARE", "s": "ARE", "p": "AR"},
					{"w": "MY", "s": "MY", "p": "MAI"},
					{"w": "GREATEST", "s": "GREA-TEST", "p": "GREI-test"},
					{"w": "WEAPON", "s": "WEA-PON", "p": "WE-pen"}
				]
			}
		],
		"sentences_id": [
			{
				"text": "UCAPKAN KALIMAT DENGAN TEPAT",
				"meaning": "Speak the sentence accurately",
				"syllables": "U-CAP-KAN  •  KA-LI-MAT  •  DE-NGAN  •  TE-PAT",
				"phonetic": "u-CAP-kan  •  ka-LI-mat  •  de-NGAN  •  te-PAT",
				"words": [
					{"w": "UCAPKAN", "s": "U-CAP-KAN", "p": "u-CAP-kan"},
					{"w": "KALIMAT", "s": "KA-LI-MAT", "p": "ka-LI-mat"},
					{"w": "DENGAN", "s": "DE-NGAN", "p": "de-NGAN"},
					{"w": "TEPAT", "s": "TE-PAT", "p": "te-PAT"}
				]
			},
			{
				"text": "PATAHKAN MANTRA GOBLIN JAHAT",
				"meaning": "Break the evil goblin spell",
				"syllables": "PA-TAH-KAN  •  MAN-TRA  •  GOB-LIN  •  JA-HAT",
				"phonetic": "pa-TAH-kan  •  MAN-tra  •  GOB-lin  •  JA-hat",
				"words": [
					{"w": "PATAHKAN", "s": "PA-TAH-KAN", "p": "pa-TAH-kan"},
					{"w": "MANTRA", "s": "MAN-TRA", "p": "MAN-tra"},
					{"w": "GOBLIN", "s": "GOB-LIN", "p": "GOB-lin"},
					{"w": "JAHAT", "s": "JA-HAT", "p": "JA-hat"}
				]
			},
			{
				"text": "PERTAHANKAN BENTENG KASTIL TUA",
				"meaning": "Defend the old castle fortress",
				"syllables": "PER-TA-HAN-KAN  •  BEN-TENG  •  KAS-TIL  •  TU-A",
				"phonetic": "per-ta-HAN-kan  •  BEN-teng  •  KAS-til  •  TU-a",
				"words": [
					{"w": "PERTAHANKAN", "s": "PER-TA-HAN-KAN", "p": "per-ta-HAN-kan"},
					{"w": "BENTENG", "s": "BEN-TENG", "p": "BEN-teng"},
					{"w": "KASTIL", "s": "KAS-TIL", "p": "KAS-til"},
					{"w": "TUA", "s": "TU-A", "p": "TU-a"}
				]
			},
			{
				"text": "LEPASKAN CAHAYA SUCI PELINDUNG",
				"meaning": "Release the protective holy light",
				"syllables": "LE-PAS-KAN  •  CA-HA-YA  •  SU-CI  •  PE-LIN-DUNG",
				"phonetic": "le-PAS-kan  •  ca-HA-ya  •  SU-ci  •  pe-LIN-dung",
				"words": [
					{"w": "LEPASKAN", "s": "LE-PAS-KAN", "p": "le-PAS-kan"},
					{"w": "CAHAYA", "s": "CA-HA-YA", "p": "ca-HA-ya"},
					{"w": "SUCI", "s": "SU-CI", "p": "SU-ci"},
					{"w": "PELINDUNG", "s": "PE-LIN-DUNG", "p": "pe-LIN-dung"}
				]
			}
		]
	},
	{
		"name": "Wordia Tower",
		"bg": "res://assets/backgrounds/background_05_wordia_tower.png",
		"enemy": "English Master",
		"enemy_tex": "res://assets/enemies/enemy_english_master.png",
		"sentences_en": [
			{
				"text": "I AM THE MASTER OF EVERY WORD",
				"meaning": "Aku adalah penguasa setiap kata",
				"syllables": "I  •  AM  •  THE  •  MAS-TER  •  OF  •  EV-ERY  •  WORD",
				"phonetic": "AI  •  EM  •  dhe  •  MES-ter  •  ov  •  EV-ri  •  WERD",
				"words": [
					{"w": "I", "s": "I", "p": "AI"},
					{"w": "AM", "s": "AM", "p": "EM"},
					{"w": "THE", "s": "THE", "p": "dhe"},
					{"w": "MASTER", "s": "MAS-TER", "p": "MES-ter"},
					{"w": "OF", "s": "OF", "p": "ov"},
					{"w": "EVERY", "s": "EV-ERY", "p": "EV-ri"},
					{"w": "WORD", "s": "WORD", "p": "WERD"}
				]
			},
			{
				"text": "MY VOICE WILL CONQUER THIS TOWER",
				"meaning": "Suaraku akan menaklukkan menara ini",
				"syllables": "MY  •  VOICE  •  WILL  •  CON-QUER  •  THIS  •  TOW-ER",
				"phonetic": "MAI  •  VOIS  •  WIL  •  KONG-ker  •  dhis  •  TAU-wer",
				"words": [
					{"w": "MY", "s": "MY", "p": "MAI"},
					{"w": "VOICE", "s": "VOICE", "p": "VOIS"},
					{"w": "WILL", "s": "WILL", "p": "WIL"},
					{"w": "CONQUER", "s": "CON-QUER", "p": "KONG-ker"},
					{"w": "THIS", "s": "THIS", "p": "dhis"},
					{"w": "TOWER", "s": "TOW-ER", "p": "TAU-wer"}
				]
			},
			{
				"text": "VICTORY BELONGS TO THE TRUE HERO",
				"meaning": "Kemenangan milik pahlawan sejati",
				"syllables": "VIC-TO-RY  •  BE-LONGS  •  TO  •  THE  •  TRUE  •  HE-RO",
				"phonetic": "VIK-te-ri  •  bi-LONGS  •  tu  •  dhe  •  TRU  •  HI-rou",
				"words": [
					{"w": "VICTORY", "s": "VIC-TO-RY", "p": "VIK-te-ri"},
					{"w": "BELONGS", "s": "BE-LONGS", "p": "bi-LONGS"},
					{"w": "TO", "s": "TO", "p": "tu"},
					{"w": "THE", "s": "THE", "p": "dhe"},
					{"w": "TRUE", "s": "TRUE", "p": "TRU"},
					{"w": "HERO", "s": "HE-RO", "p": "HI-rou"}
				]
			},
			{
				"text": "NOTHING CAN STOP MY VOICE ATTACK",
				"meaning": "Tidak ada yang bisa menghentikan serangan suaraku",
				"syllables": "NO-THING  •  CAN  •  STOP  •  MY  •  VOICE  •  AT-TACK",
				"phonetic": "NA-thing  •  KEN  •  STOP  •  MAI  •  VOIS  •  eh-TEK",
				"words": [
					{"w": "NOTHING", "s": "NO-THING", "p": "NA-thing"},
					{"w": "CAN", "s": "CAN", "p": "KEN"},
					{"w": "STOP", "s": "STOP", "p": "STOP"},
					{"w": "MY", "s": "MY", "p": "MAI"},
					{"w": "VOICE", "s": "VOICE", "p": "VOIS"},
					{"w": "ATTACK", "s": "AT-TACK", "p": "eh-TEK"}
				]
			}
		],
		"sentences_id": [
			{
				"text": "SUARAKU ADALAH SENJATA TERKUAT",
				"meaning": "My voice is the strongest weapon",
				"syllables": "SU-A-RA-KU  •  A-DA-LAH  •  SEN-JA-TA  •  TER-KU-AT",
				"phonetic": "su-a-RA-ku  •  a-DA-lah  •  sen-JA-ta  •  ter-KU-at",
				"words": [
					{"w": "SUARAKU", "s": "SU-A-RA-KU", "p": "su-a-RA-ku"},
					{"w": "ADALAH", "s": "A-DA-LAH", "p": "a-DA-lah"},
					{"w": "SENJATA", "s": "SEN-JA-TA", "p": "sen-JA-ta"},
					{"w": "TERKUAT", "s": "TER-KU-AT", "p": "ter-KU-at"}
				]
			},
			{
				"text": "AKU AKAN MENAKLUKKAN MENARA INI",
				"meaning": "I will conquer this tower",
				"syllables": "A-KU  •  A-KAN  •  ME-NAK-LUK-KAN  •  ME-NA-RA  •  I-NI",
				"phonetic": "A-ku  •  A-kan  •  me-nak-LUK-kan  •  me-NA-ra  •  I-ni",
				"words": [
					{"w": "AKU", "s": "A-KU", "p": "A-ku"},
					{"w": "AKAN", "s": "A-KAN", "p": "A-kan"},
					{"w": "MENAKLUKKAN", "s": "ME-NAK-LUK-KAN", "p": "me-nak-LUK-kan"},
					{"w": "MENARA", "s": "ME-NA-RA", "p": "me-NA-ra"},
					{"w": "INI", "s": "I-NI", "p": "I-ni"}
				]
			},
			{
				"text": "KEMENANGAN MILIK PAHLAWAN SEJATI",
				"meaning": "Victory belongs to the true hero",
				"syllables": "KE-ME-NA-NGAN  •  MI-LIK  •  PAH-LA-WAN  •  SE-JA-TI",
				"phonetic": "ke-me-NA-ngan  •  MI-lik  •  pah-LA-wan  •  se-JA-ti",
				"words": [
					{"w": "KEMENANGAN", "s": "KE-ME-NA-NGAN", "p": "ke-me-NA-ngan"},
					{"w": "MILIK", "s": "MI-LIK", "p": "MI-lik"},
					{"w": "PAHLAWAN", "s": "PAH-LA-WAN", "p": "pah-LA-wan"},
					{"w": "SEJATI", "s": "SE-JA-TI", "p": "se-JA-ti"}
				]
			},
			{
				"text": "SERANGAN SUARA PAMUNGKAS HANCURKAN MUSUH",
				"meaning": "Ultimate voice attack destroy the enemy",
				"syllables": "SE-RA-NGAN  •  SU-A-RA  •  PA-MUNG-KAS  •  HAN-CUR-KAN  •  MU-SUH",
				"phonetic": "se-RA-ngan  •  su-A-ra  •  pa-MUNG-kas  •  han-CUR-kan  •  MU-suh",
				"words": [
					{"w": "SERANGAN", "s": "SE-RA-NGAN", "p": "se-RA-ngan"},
					{"w": "SUARA", "s": "SU-A-RA", "p": "su-A-ra"},
					{"w": "PAMUNGKAS", "s": "PA-MUNG-KAS", "p": "pa-MUNG-kas"},
					{"w": "HANCURKAN", "s": "HAN-CUR-KAN", "p": "han-CUR-kan"},
					{"w": "MUSUH", "s": "MU-SUH", "p": "MU-suh"}
				]
			}
		]
	}
]

var characters: Array = [
	{"name": "Voice Mage", "tex": "res://assets/characters/player_voice_mage.png"},
	{"name": "Sound Archer", "tex": "res://assets/characters/player_sound_archer.png"},
	{"name": "Word Knight", "tex": "res://assets/characters/player_word_knight.png"}
]
