import '../models/activity_question.dart';
import '../models/market_era.dart';
import '../models/market_place.dart';

/// Offline-first curated historic market dataset for Bazario.
class HistoricMarketsSeed {
  HistoricMarketsSeed._();

  static const List<MarketPlace> markets = [
    MarketPlace(
      id: 'trajan_market',
      name: "Trajan's Market & Roman Forum",
      location: 'Rome, Italy',
      era: MarketEra.ancient,
      activeYears: '110 CE – 400 CE',
      tagline: 'Multi-level brick arcade & civic heart of imperial trade',
      overview:
          'Built beside Trajan\'s Forum, this tiered brick-and-concrete complex housed over 150 shops (tabernae) and administrative offices, blending wholesale grain distribution with everyday retail.',
      goodsAndCurrency:
          'Olive oil, wine in amphorae, Egyptian grain, spices, and woollen tunics were traded using silver denarii and bronze sestertii.',
      dailyLife:
          'Shopkeepers opened wooden shutters at dawn. Porters hauled amphorae from Tiber river docks while clerks recorded tax tallies on wax tablets.',
      keyFacts: [
        MarketFact(
          title: '150+ Tabernae',
          detail:
              'Vaulted barrel-arch shops protected merchants from rain and summer heat.',
        ),
        MarketFact(
          title: 'Standardized Weights',
          detail:
              'Aediles (market magistrates) inspected stone weights and grain measures.',
        ),
      ],
      primaryExamples: [
        'Ground-floor tabernae opening onto Via Biberatica',
        'Public grain dole (annona) distribution ledgers',
      ],
      readMinutes: 4,
    ),
    MarketPlace(
      id: 'athenian_agora',
      name: 'The Athenian Agora',
      location: 'Athens, Greece',
      era: MarketEra.ancient,
      activeYears: '500 BCE – 200 CE',
      tagline: 'Where civic debate met pottery stalls and silver drachmas',
      overview:
          'The Agora was both Athens\' central marketplace and democratic meeting ground. Covered colonnades (stoas) sheltered permanent stalls while temporary wicker booths filled the open square.',
      goodsAndCurrency:
          'Attic black-figure pottery, figs, olives, salted fish, and papyrus scrolls exchanged for silver Athenian owl drachmas.',
      dailyLife:
          'Citizens shopped in the morning before midday heat, pausing to hear heralds, philosophers, and moneychangers (trapezitai) testing coin purity.',
      keyFacts: [
        MarketFact(
          title: 'Agoranomoi Inspectors',
          detail:
              'Elected officials enforced fair prices and settled disputes on the spot.',
        ),
        MarketFact(
          title: 'Zoned Stalls',
          detail:
              'Goods were grouped by area: the "perfume ring", fish stalls, and pottery row.',
        ),
      ],
      primaryExamples: [
        'Stoa of Attalos two-story shopping arcade',
        'Marble dry-measure standards kept near the Tholos',
      ],
      readMinutes: 3,
    ),
    MarketPlace(
      id: 'samarkand_bazaar',
      name: 'Samarkand Chorsu & Registan',
      location: 'Samarkand, Uzbekistan',
      era: MarketEra.silkRoad,
      activeYears: '700 CE – 1600 CE',
      tagline: 'Crossroads of Silk Road caravans beneath turquoise domes',
      overview:
          'Positioned at the heart of Transoxiana, Samarkand\'s domed crossroads (chorsu) connected caravans arriving from Chang\'an, Persia, and the steppe.',
      goodsAndCurrency:
          'Raw Chinese silk, mulberry paper, lapis lazuli, melons, saffron, and Damascus steel traded via silver dirhams and letters of credit.',
      dailyLife:
          'Caravanserais hosted merchants overnight with stabling for camels. Translators, scribes, and tea sellers kept the lanes humming from sunrise to dusk.',
      keyFacts: [
        MarketFact(
          title: 'Domed Acoustics',
          detail:
              'Brick cupolas kept the interior cool and amplified auctioneers\' calls.',
        ),
        MarketFact(
          title: 'Paper Revolution',
          detail:
              'Samarkand\'s water-powered mills made it famous for fine rag paper across Eurasia.',
        ),
      ],
      primaryExamples: [
        'Covered Chorsu intersection linking four main avenues',
        'Caravanserai courtyards with locked upper storage rooms',
      ],
      readMinutes: 4,
    ),
    MarketPlace(
      id: 'khan_el_khalili',
      name: 'Khan el-Khalili Souk',
      location: 'Cairo, Egypt',
      era: MarketEra.silkRoad,
      activeYears: '1382 CE – Present',
      tagline: 'Mamluk caravanserai turned bustling spice and craft labyrinth',
      overview:
          'Founded in 1382 by Amir Djaharks el-Khalili on a major Cairo trade artery, the complex grew into a dense network of specialized alleys for spices, copper, textiles, and gold.',
      goodsAndCurrency:
          'Frankincense, black pepper, indigo dye, inlaid brassware, and woven linen traded using gold dinars and silver dirhams.',
      dailyLife:
          'Artisans worked directly behind display counters, hammering brass or blending perfumes while coffeehouses served as informal deal-making rooms.',
      keyFacts: [
        MarketFact(
          title: 'Guild Alleys',
          detail:
              'Each craft occupied its own lane—coppersmiths, spice blenders, and goldsmiths.',
        ),
        MarketFact(
          title: 'Night Lanterns',
          detail:
              'Oil lamps allowed trading to continue into cool desert evenings.',
        ),
      ],
      primaryExamples: [
        'Stone portals (wikala) with merchant lodging above warehouses',
        'Spice-weighing scales calibrated by the muhtasib',
      ],
      readMinutes: 4,
    ),
    MarketPlace(
      id: 'champagne_fairs',
      name: 'Champagne Medieval Fairs',
      location: 'Provins & Troyes, France',
      era: MarketEra.medieval,
      activeYears: '1150 CE – 1320 CE',
      tagline: 'Rotating seasonal fairs that standardized European credit',
      overview:
          'Six rotating fairs across Champagne created a year-round trading calendar where Flemish wool merchants met Italian bankers and spice importers.',
      goodsAndCurrency:
          'Flemish broadcloth, Lombard silks, Baltic furs, and wine settled through tally sticks and "fair letters" (bill of exchange precursors).',
      dailyLife:
          'Fairs followed a strict rhythm: entry week, cloth sale week, leather/spice week, and a final settlement week for clearing debts.',
      keyFacts: [
        MarketFact(
          title: 'Safe-Conduct Guarantees',
          detail:
              'Counts of Champagne protected traveling merchants with armed escorts.',
        ),
        MarketFact(
          title: 'Clearing House',
          detail:
              'Bankers netted debts at the end of each fair without hauling heavy silver.',
        ),
      ],
      primaryExamples: [
        'Provins vaulted underground cellars used for cloth storage',
        'Moneychangers\' benches ("banca") that gave us the word bank',
      ],
      readMinutes: 5,
    ),
    MarketPlace(
      id: 'nihonbashi_ichiba',
      name: 'Nihonbashi Fish & Rice Market',
      location: 'Edo (Tokyo), Japan',
      era: MarketEra.earlyModern,
      activeYears: '1603 CE – 1923 CE',
      tagline: 'Canal-side wholesale hub feeding a million-person metropolis',
      overview:
          'Established at the start of the Edo period where five major highways met, Nihonbashi\'s riverbanks bustled with boats unloading fresh catch and rice bales.',
      goodsAndCurrency:
          'Sea bream, bonito, kelp, lacquerware, and koku rice stipends traded with copper mon coins and silver chogin.',
      dailyLife:
          'Wholesalers held rapid morning auctions at dawn, followed by street peddlers (botefuri) carrying shoulder poles through residential wards.',
      keyFacts: [
        MarketFact(
          title: 'Botefuri Peddlers',
          detail:
              'Licensed street vendors brought market produce directly to neighborhood gates.',
        ),
        MarketFact(
          title: 'Canal Logistics',
          detail:
              'Flat-bottomed boats delivered live fish in water-filled holds before sunrise.',
        ),
      ],
      primaryExamples: [
        'Early-morning riverside fish auction sheds at Uogashi',
        'Wooden tally boards tracking daily rice exchange rates',
      ],
      readMinutes: 4,
    ),
  ];

  static const List<ActivityQuestion> questions = [
    ActivityQuestion(
      id: 'q1',
      era: MarketEra.ancient,
      prompt: 'What were the vaulted ground-floor shops in Trajan\'s Market called?',
      options: ['Stoas', 'Tabernae', 'Caravanserais', 'Botefuri'],
      correctIndex: 1,
      explanation:
          'Roman street-facing shops with wooden shutters were called tabernae; Trajan\'s Market housed over 150 of them.',
    ),
    ActivityQuestion(
      id: 'q2',
      era: MarketEra.ancient,
      prompt: 'Who inspected weights, measures, and fair pricing in the Athenian Agora?',
      options: ['Agoranomoi', 'Muhtasib', 'Samurai', 'Guild Masters'],
      correctIndex: 0,
      explanation:
          'Agoranomoi were elected Athenian officials tasked with keeping weights honest and resolving market disputes.',
    ),
    ActivityQuestion(
      id: 'q3',
      era: MarketEra.ancient,
      prompt: 'Why were covered colonnades (stoas) important in ancient Greek markets?',
      options: [
        'They docked ocean ships',
        'They sheltered stalls and civic life from sun and rain',
        'They stored ice year-round',
        'They were exclusively royal palaces',
      ],
      correctIndex: 1,
      explanation:
          'Stoas provided shaded, weather-protected walkways for merchants, shoppers, and civic discussions.',
    ),
    ActivityQuestion(
      id: 'q4',
      era: MarketEra.silkRoad,
      prompt: 'What was a "chorsu" in Silk Road cities like Samarkand?',
      options: [
        'A type of silver coin',
        'A domed crossroads bazaar linking four avenues',
        'A camel saddlebag',
        'A maritime tax',
      ],
      correctIndex: 1,
      explanation:
          'A chorsu was a covered crossroads bazaar whose domes cooled the interior and anchored major trade routes.',
    ),
    ActivityQuestion(
      id: 'q5',
      era: MarketEra.silkRoad,
      prompt: 'What role did a caravanserai play for Silk Road traders?',
      options: [
        'Roadside inn with secure courtyard storage and animal stabling',
        'A floating river barge',
        'A medieval European court',
        'A copper mine',
      ],
      correctIndex: 0,
      explanation:
          'Caravanserais offered locked storage rooms, camel stables, and safe lodging for traveling merchants.',
    ),
    ActivityQuestion(
      id: 'q6',
      era: MarketEra.silkRoad,
      prompt: 'In Cairo\'s Khan el-Khalili, how were crafts typically organized?',
      options: [
        'Randomly mixed each morning',
        'Grouped into specialized guild alleys (spices, brass, gold)',
        'Sold only from boats',
        'Restricted to one day per year',
      ],
      correctIndex: 1,
      explanation:
          'Grouping artisans by trade made quality comparison easier and helped guilds regulate materials.',
    ),
    ActivityQuestion(
      id: 'q7',
      era: MarketEra.medieval,
      prompt: 'What did the final week of a Champagne Medieval Fair focus on?',
      options: [
        'Clearing debts and settling credit accounts',
        'Building city walls',
        'Harvesting grapes',
        'Training horses',
      ],
      correctIndex: 0,
      explanation:
          'The settlement week allowed merchants and bankers to net their debts using fair letters without moving heavy silver.',
    ),
    ActivityQuestion(
      id: 'q8',
      era: MarketEra.medieval,
      prompt: 'Which object gave us the modern English word "bank"?',
      options: [
        'A river embankment',
        'The moneychanger\'s bench ("banca") at medieval fairs',
        'A stone warehouse',
        'A leather coin pouch',
      ],
      correctIndex: 1,
      explanation:
          'Italian moneychangers operated from wooden benches called "banca" at European fairs.',
    ),
    ActivityQuestion(
      id: 'q9',
      era: MarketEra.earlyModern,
      prompt: 'Who were the "botefuri" in Edo-period Nihonbashi?',
      options: [
        'Harbor lighthouse keepers',
        'Licensed street peddlers carrying produce on shoulder poles',
        'Silk weavers',
        'Tax judges',
      ],
      correctIndex: 1,
      explanation:
          'Botefuri bought fresh fish and produce at dawn auctions and carried them through Edo neighborhoods.',
    ),
    ActivityQuestion(
      id: 'q10',
      era: MarketEra.earlyModern,
      prompt: 'How did fresh fish reach Nihonbashi\'s morning auctions?',
      options: [
        'Steam trains',
        'Canal boats with water-filled holds',
        'Horse-drawn sleds',
        'Camel caravans',
      ],
      correctIndex: 1,
      explanation:
          'Edo\'s canal network allowed flat-bottomed boats to deliver live fish directly to the riverside market.',
    ),
  ];
}
