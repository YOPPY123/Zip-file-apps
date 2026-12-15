# 600 small Android apps

30 zip files, 20 apps each, **1.22 GB in total**. Every app is open-source and comes from the [F-Droid](https://f-droid.org) catalogue. The largest single app is 13.6 MB; 508 of the 600 are under 4 MB.

## Download everything as one zip (Termux)

Root is not needed. The repo is private, so you sign in to GitHub once.

```
pkg install -y gh
gh auth login
termux-setup-storage
curl -L -H "Authorization: Bearer $(gh auth token)" -o ~/storage/downloads/all-apps.zip https://api.github.com/repos/YOPPY123/Zip-file-apps/zipball/claude/apps
```

That saves `all-apps.zip` (about 1.2 GB) in your Download folder. It holds the 30 category zips, this README and `apps.csv`.

`get-all.sh` in this repo does the same, checks every file against its checksum, and can unpack everything into folders of `.apk` files:

```
gh api -H "Accept: application/vnd.github.raw" "repos/YOPPY123/Zip-file-apps/contents/get-all.sh?ref=claude/apps" > get-all.sh
bash get-all.sh            # one zip
bash get-all.sh --unpack   # one zip, then folders of .apk files (about 1.7 GB more)
```

## Installing an app

1. Unzip a category zip (on Android: open it in the Files app and choose Extract), or use `--unpack` above.
2. Tap an `.apk` file. Android asks once to allow your file manager to install apps; allow it.
3. Optional: install F-Droid Basic from `17-Apps-Files-and-Battery.zip`. These are F-Droid's own builds, so it can keep them updated.

## The zips

| Zip | What is inside | Apps | Size |
|---|---|---|---|
| `01-Browsers-and-Web.zip` | Browsers and web tools | 20 | 54.2 MB |
| `02-Games-Puzzle-Board-Card-Word.zip` | Games: puzzle, board, card and word | 20 | 49.2 MB |
| `03-Games-Arcade-Action-Strategy.zip` | Games: arcade, action and strategy | 20 | 41.2 MB |
| `04-Money.zip` | Money | 20 | 47.2 MB |
| `05-Tools.zip` | Tools | 20 | 36.1 MB |
| `06-Clock-and-Calendar.zip` | Clock and calendar | 20 | 26.0 MB |
| `07-Notes-and-Tasks.zip` | Notes and tasks | 20 | 33.2 MB |
| `08-Music-Video-and-Photos.zip` | Music, video and photos | 20 | 34.7 MB |
| `09-Security-and-Privacy.zip` | Security and privacy | 20 | 35.0 MB |
| `10-Files-and-System.zip` | Files and system | 20 | 39.0 MB |
| `11-Reading-and-Learning.zip` | Reading and learning | 20 | 41.0 MB |
| `12-Health-and-Fitness.zip` | Health and fitness | 20 | 47.3 MB |
| `13-Weather-and-Maps.zip` | Weather and maps | 20 | 38.3 MB |
| `14-Communication.zip` | Communication | 20 | 50.2 MB |
| `15-Home-Screen-and-Keyboard.zip` | Home screen and keyboard | 20 | 32.6 MB |
| `16-System-Tools.zip` | System tools | 20 | 31.3 MB |
| `17-Apps-Files-and-Battery.zip` | Apps, files and battery | 20 | 39.2 MB |
| `18-Network-Tools.zip` | Network tools | 20 | 26.8 MB |
| `19-Internet-and-Communication.zip` | Internet and communication | 20 | 46.7 MB |
| `20-Notes-and-Lists.zip` | Notes and lists | 20 | 40.3 MB |
| `21-Clock-Alarms-and-Calendar.zip` | Clock, alarms and calendar | 20 | 37.1 MB |
| `22-Music-and-Audio.zip` | Music and audio | 20 | 37.3 MB |
| `23-Photos-Video-and-Drawing.zip` | Photos, video and drawing | 20 | 25.5 MB |
| `24-Launchers.zip` | Launchers | 20 | 35.6 MB |
| `25-Wallpapers-and-Keyboards.zip` | Wallpapers and keyboards | 20 | 44.7 MB |
| `26-More-Games.zip` | More games | 20 | 58.0 MB |
| `27-Calculators-and-Everyday-Tools.zip` | Calculators and everyday tools | 20 | 31.4 MB |
| `28-Science-and-Learning.zip` | Science and learning | 20 | 68.4 MB |
| `29-Health-Sport-and-Outdoors.zip` | Health, sport and outdoors | 20 | 46.0 MB |
| `30-Security-and-Privacy.zip` | More security and privacy | 20 | 51.2 MB |
| **Total** | | **600** | **1224.6 MB** |

## Good to know

- **Where the files come from.** Each APK was downloaded from f-droid.org and matches the SHA-256 in F-Droid's index of 2026-12-13, byte for byte. The apps were not test-run one by one.
- **How they were picked.** A seeded random draw inside each category from apps of at most 3.5 to 6 MB (browsers up to 12 MB), preferring apps that have been in F-Droid for 18 months or more. Apps that only work in one country or language, or that need root, extra hardware or your own server, were left out. About 40 well-known apps were added by hand, among them NetGuard, Aegis, KISS Launcher, K-9 Mail, Markor, Trail Sense, several Fossify apps and the SECUSO board games.
- **No official bank apps.** Banks publish those only through Google Play or their own sites, and copies passed around in app bundles are a common way to spread malware. `04-Money.zip` and `27-Calculators-and-Everyday-Tools.zip` have open-source money tools instead: expense and budget trackers, bill splitters, currency converters, price and crypto watchers.
- **One app holds real money.** Bitcoin Wallet in zip 27 is a real self-custody wallet. Back up its keys before putting funds in it, as with any wallet.
- **Android version.** 565 of the 600 apps run on Android 8.0 or newer. The other 35 need Android 8.1 to 10 (18 of them need Android 10). The tables list the minimum for each app.
- **Online services.** Some apps only do something useful with an internet service behind them (weather, exchange rates, news). `apps.csv` marks those in its `fdroid_notes` column.
- **Licenses.** Each app keeps its own open-source license. `apps.csv` lists the license, source-code link, F-Droid page, exact version and SHA-256 for all 600.
- **Checksums.** `SHA256SUMS.txt` has the SHA-256 of each of the 30 zips.

## 01-Browsers-and-Web.zip: Browsers and web tools

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [ConsoleFlow](https://f-droid.org/packages/space.karrarnazim.ConsoleFlow/) | Developer browser with automatic Eruda console injection | 2.2.11 | 3.4 MB | 7.0+ | GPL-3.0-only |
| [DeBurrow](https://f-droid.org/packages/dev.debene.gopher/) | A modern Gopher protocol client for Android. | 2.0.4 | 2.1 MB | 7.0+ | MIT |
| [Deliveries](https://f-droid.org/packages/dev.itsvic.parceltracker/) | Track all your parcels with ease. | 1.5.1 | 3.0 MB | 8.0+ | GPL-3.0-or-later |
| [EinkBro](https://f-droid.org/packages/info.plateaukao.einkbro/) | Lightweight, fast, and powerful browser designed for E-Ink devices | 16.7.1 | 4.8 MB | 7.0+ | GPL-3.0-or-later |
| [Filester](https://f-droid.org/packages/com.roozbehzarei.filester/) | Temporary cloud storage for fast, private file sharing | 3.4.0-foss | 3.0 MB | 8.0+ | GPL-3.0-only |
| [FOSS Browser](https://f-droid.org/packages/de.baumann.browser/) | Privacy-first WebView browser with AdBlock, per-site rules & one-handed UI | 25.2 | 3.6 MB | 10+ | GPL-3.0-or-later |
| [FREE Browser](https://f-droid.org/packages/org.woheller69.browser/) | Privacy browser with Greasemonkey style script support and Cookie Banner Blocker | 3.7 | 5.4 MB | 10+ | GPL-3.0-only |
| [Fulguris Web Browser](https://f-droid.org/packages/net.slions.fulguris.full.fdroid/) | Fast, customizable with sessions, ad blocking & privacy features | 2.1.3 | 9.4 MB | 5.0+ | MPL-2.0 |
| [IPCalc Android](https://f-droid.org/packages/fr.jnda.android.ipcalc/) | IP tool: subnet calculations, network, broadcast, binary conversion, and geoloca | 3.2 | 3.0 MB | 8.0+ | GPL-3.0-only |
| [jQuarks viewer](https://f-droid.org/packages/com.oF2pks.jquarks/) | LineageOS Jelly browser +adsBlocker +random_UserAgent +offline_.mht +... | 1.0-24 | 3.3 MB | 6.0+ | Apache-2.0 |
| [LibreLynx Lite](https://f-droid.org/packages/com.librelynx.lite/) | Lightweight privacy-focused web browser | 1.0 | 1.6 MB | 5.0+ | GPL-3.0-only |
| [LinkHub](https://f-droid.org/packages/com.amrdeveloper.linkhub/) | Simple and effective link management app that can help you to mange links easily | 2.2.2 | 3.9 MB | 7.0+ | MIT |
| [My Location](https://f-droid.org/packages/com.mirfatif.mylocation/) | Know your geo coordinates using on-device GPS and Network location providers | v1.08-foss | 2.0 MB | 5.0+ | AGPL-3.0-or-later |
| [Open Link With](https://f-droid.org/packages/com.tasomaniac.openwith.floss/) | Open links in native apps when you're stuck in the browser! 🚀 | 2.10-floss | 2.4 MB | 5.1+ | Apache-2.0 |
| [Setter](https://f-droid.org/packages/site.leos.setter/) | A meta-search, reverse image search and translator tool packed in one package. | 0.1.18 | 2.0 MB | 8.0+ | Apache-2.0 |
| [Solipsism Browser](https://f-droid.org/packages/com.krystelligence.solipsism/) | Rail-first browser with privacy tools and one-handed controls | 9.4.3 | 11.7 MB | 8.0+ | MPL-2.0 |
| [Url forwarder](https://f-droid.org/packages/net.daverix.urlforward/) | Save bookmarks | 0.6.1 | 1.7 MB | 5.0+ | GPL-3.0-only |
| [URLCheck](https://f-droid.org/packages/com.trianguloy.urlchecker/) | Allows analyzing (or sharing) URLs before opening them. | 3.5 | 1.2 MB | 4.4+ | CC-BY-4.0 |
| [WebStack](https://f-droid.org/packages/com.chiranth7.webstack/) | Visual bookmark manager for Android with offline snapshot saving. | 2.1.0 | 2.5 MB | 7.0+ | MIT |
| [Webview Kiosk](https://f-droid.org/packages/uk.nktnet.webviewkiosk/) | Turn your Android device into a locked-down web page in fullscreen mode. | 0.26.29 | 4.7 MB | 5.0+ | AGPL-3.0-or-later |

## 02-Games-Puzzle-Board-Card-Word.zip: Games: puzzle, board, card and word

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [2048 Open Fun Game](https://f-droid.org/packages/org.andstatus.game2048/) | 2048 game with AI, Replay, History and other fun features, Open Source, no ads | 1.16.2 | 1.4 MB | 7.0+ | Apache-2.0 |
| [Calculate](https://f-droid.org/packages/com.rechnen.app/) | train mental calculation | 3.1 | 3.0 MB | 6.0+ | GPL-3.0-only |
| [Crossword](https://f-droid.org/packages/org.billthefarmer.crossword/) | Simple crossword solver | 1.26 | 0.5 MB | 5.0+ | GPL-3.0-only |
| [Dooz](https://f-droid.org/packages/io.github.yamin8000.dooz/) | A Tic-Tac-Tao clone, a simple pen-and-paper game | 1.0.24 | 1.8 MB | 7.0+ | GPL-3.0-only |
| [Eidetic](https://f-droid.org/packages/io.github.hathibelagal.eidetic/) | A simple Android app that helps you improve your working memory | 1.4.4 | 4.9 MB | 8.0+ | Apache-2.0 |
| [FilmFacts](https://f-droid.org/packages/com.movietrivia.filmfacts/) | Fun trivia game for cinema enthusiasts | 3.0 | 2.2 MB | 7.1+ | Apache-2.0 |
| [Flowit](https://f-droid.org/packages/com.bytehamster.flowitgame/) | Fill all boxes with the color of their border | 4.4 | 3.7 MB | 4.0+ | GPL-3.0-only |
| [Grabagram](https://f-droid.org/packages/uk.co.busydoingnothing.anagrams/) | A fast-paced game of anagrams to play online with friends | 14 | 3.8 MB | 5.0+ | GPL-3.0-or-later |
| [Gridle](https://f-droid.org/packages/org.billthefarmer.gridle/) | Word game | 1.25 | 2.4 MB | 5.0+ | GPL-3.0-only |
| [Gurgle](https://f-droid.org/packages/org.billthefarmer.gurgle/) | Word game | 1.36 | 1.5 MB | 5.1+ | GPL-3.0-only |
| [Halma](https://f-droid.org/packages/app.halma/) | Chinese checkers (Halma) to play with friends. Try this strategy board game now! | 15.0 | 3.8 MB | 4.4+ | Apache-2.0 |
| [Mines3D](https://f-droid.org/packages/cos.premy.mines/) | Do you like challenges? Try two leveled mines. | 1.7.1 | 2.0 MB | 4.4+ | GPL-3.0-only |
| [Naija Ludo plus](https://f-droid.org/packages/com.mshdabiola.ludo.foss/) | Naija Ludo: A Modern Twist on the Classic Board Game | 3.1.6 | 3.8 MB | 7.0+ | GPL-3.0-or-later |
| [Nonocross](https://f-droid.org/packages/com.picross.nonocross/) | Nonocross is a simple number puzzle game | 1.3.5 | 2.9 MB | 5.0+ | GPL-3.0-or-later |
| [Open Chaos Chess](https://f-droid.org/packages/dev.corruptedark.openchaoschess/) | A chess game with randomized moves | 1.9.9 | 1.1 MB | 4.1+ | GPL-3.0-or-later |
| [Regex Crossword](https://f-droid.org/packages/de.chagemann.regexcrossword/) | Solve Crosswords defined by Regex rules! | 2.5.6 | 2.4 MB | 5.0+ | Apache-2.0 |
| [Same](https://f-droid.org/packages/de.mlex.same/) | Two colors, nine fields. Make them all the same. | 1.0 | 4.8 MB | 5.0+ | Apache-2.0 |
| [Simon Tathams Puzzles](https://f-droid.org/packages/name.boyle.chris.sgtpuzzles/) | 40 single-player logic games | 2025-09-12-1919-23 | 10.6 MB | 5.0+ | MIT |
| [SolitaireCG](https://f-droid.org/packages/net.sourceforge.solitaire_cg/) | Solitaire Card Games | 4.1 | 0.6 MB | 5.0+ | Apache-2.0 |
| [WordleSolver](https://f-droid.org/packages/org.billthefarmer.solver/) | Solve Wordle and Gurgle puzzles | 1.13 | 0.9 MB | 5.0+ | GPL-3.0-only |

## 03-Games-Arcade-Action-Strategy.zip: Games: arcade, action and strategy

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [Alex vs Bus](https://f-droid.org/packages/com.github.m374lx.alexvsbus/) | A platform runner game in which Alex needs to catch the bus on time | 2025.06.16.0 | 2.1 MB | 4.1+ | GPL-3.0-or-later |
| [Anarch RE](https://f-droid.org/packages/dev.serwin.AnarchRE/) | Public domain from-scratch suckless Doom clone | 4 | 3.8 MB | 5.0+ | CC0-1.0 |
| [BallBreak](https://f-droid.org/packages/de.georgsieber.ballbreak/) | Minigame | 1.8.1 | 1.5 MB | 4.0.3+ | GPL-3.0-only |
| [BobBall](https://f-droid.org/packages/org.bobstuff.bobball/) | Jezzball style clone | 1.17 | 1.3 MB | 4.0+ | BSD-2-Clause |
| [Breakout 71](https://f-droid.org/packages/me.lecaro.breakout/) | Break colourful bricks, catch bouncing coins and select powerful upgrades ! | 29856654 | 0.6 MB | 6.0+ | AGPL-3.0-only |
| [BreakThrough](https://f-droid.org/packages/com.halftab.breakthrough/) | Offline side-scrolling glass-breaking game | 1.1 | 0.7 MB | 7.0+ | Apache-2.0 |
| [Brick Blast](https://f-droid.org/packages/com.mostafa.brickblast/) | Turn-based brick breaker: aim, shoot, bounce and clear the bricks. | 1.6.0 | 3.0 MB | 8.0+ | MIT |
| [Cat Hunt](https://f-droid.org/packages/io.github.xtratter.cathunt/) | A game for cats: mice, bugs, a fish, a butterfly and a laser dot to catch | 1.7 | 0.1 MB | 8.0+ | GPL-3.0-or-later |
| [Click Switch](https://f-droid.org/packages/com.clicc/) | A game where you will have to hit the correct button. | 8.7.6 | 4.8 MB | 7.0+ | MIT |
| [Janken Rock Paper Scissors](https://f-droid.org/packages/com.attenomy.janken/) | Modern offline Rock Paper Scissors with private Pass & Play, Bot AI and RPSLS. | 1.0.0 | 1.6 MB | 8.0+ | GPL-3.0-only |
| [King Pong](https://f-droid.org/packages/com.kingalex.kingpong/) | Retro Pong campaign with multiplayer and a secret ending | 2.0.0 | 0.6 MB | 7.0+ | GPL-3.0-only |
| [Mobapp Game](https://f-droid.org/packages/io.github.vipaol.mobapp.game/) | Minimalist physics arcade: speed, flips, built-in editor | v0.9.8 | 0.7 MB | 1.0+ | GPL-3.0-or-later |
| [Naqbu](https://f-droid.org/packages/com.naqbu.app/) | A Rogue-style ASCII roguelike in Mesopotamian myth, from Eridu down to the Abzu | 0.1.530 | 1.9 MB | 7.0+ | MIT |
| [Nounours and friends](https://f-droid.org/packages/ca.rmen.nounours/) | Nounours the teddy bear and friends | 3.5.8 | 4.1 MB | 4.0+ | GPL-3.0-only |
| [Space Trader Classic](https://f-droid.org/packages/io.github.lunchwine.spacetraderclassic/) | Trade, fight and explore the galaxy in the classic Space Trader, fully offline | 0.9.5 | 1.3 MB | 7.0+ | GPL-3.0-or-later |
| [Stack Tower 3D](https://f-droid.org/packages/stack.tower3d/) | Stack sliding blocks into the tallest tower you can. One-tap 3D arcade. | 1.0.0 | 4.5 MB | 5.0+ | GPL-3.0-only |
| [StoryGame](https://f-droid.org/packages/eu.webdragon.storygame/) | In this game the main goal is to make a story with the words you get. | 1.3.0 | 5.0 MB | 5.0+ | BSD-3-Clause |
| [Tangram](https://f-droid.org/packages/com.xmission.trevin.android.tangram/) | Make or solve Tangram puzzles | 0.9.0 | 3.2 MB | 6.0+ | GPL-3.0-only |
| [The Last Carrot](https://f-droid.org/packages/io.github.acidefluorhydrique.carrot/) | A cheerful tower defence game with no ads, no trackers and no permissions | 1.2.8 | 2.8 MB | 8.0+ | GPL-3.0-or-later |
| [Vector Pinball](https://f-droid.org/packages/com.dozingcatsoftware.bouncy/) | Pinball game | 1.16.0 | 3.2 MB | 1.6+ | GPL-3.0-only |

## 04-Money.zip: Money

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [Autometer](https://f-droid.org/packages/com.vtrack/) | Track fuel economy and vehicle maintenance schedules | 1.1.2 | 2.1 MB | 8.0+ | GPL-3.0-only |
| [Balance](https://f-droid.org/packages/com.ashkanrafiee.balance/) | Private offline bank balance dashboard | 1.26.1 | 0.8 MB | 8.0+ | GPL-3.0-only |
| [Baluchon](https://f-droid.org/packages/com.baluchon.app/) | Share expenses: trips with friends, or kids' costs between separated parents | 4.1 | 2.1 MB | 8.0+ | GPL-3.0-or-later |
| [BitAC](https://f-droid.org/packages/ademar.bitac/) | An easy and quick way to check the balance of bitcoin addresses. | 1.2.0 | 3.0 MB | 7.0+ | MIT |
| [CoinTrend](https://f-droid.org/packages/com.cointrend/) | Lightweight, fast and private cryptocurrencies monitor | 1.3.5 | 4.0 MB | 6.0+ | GPL-3.0-or-later |
| [Currencies](https://f-droid.org/packages/de.salomax.currencies/) | An exchange rates currency converter for Android | 1.23.0 | 4.1 MB | 8.0+ | GPL-3.0-or-later |
| [Currency](https://f-droid.org/packages/org.billthefarmer.currency/) | Currency conversion | 1.58 | 0.6 MB | 5.0+ | GPL-3.0-only |
| [Money Tracker](https://f-droid.org/packages/com.blogspot.e_kanivets.moneytracker/) | Track your money easily and fully free | 2.3.0 | 5.9 MB | 5.0+ | MIT |
| [Offline Currency Converter](https://f-droid.org/packages/com.offlinecurrencyconverter.app/) | Offline currency converter with exchange rates, charts, and widget | 0.8.3 | 2.6 MB | 8.0+ | AGPL-3.0-or-later |
| [OpenOdo](https://f-droid.org/packages/ca.cyberengma.openodo/) | Private offline vehicle logs, reminders, fuel and expense history | 0.1.1 | 2.3 MB | 8.0+ | GPL-3.0-only |
| [PolyAlerts](https://f-droid.org/packages/com.polyalerts/) | Price & % alerts for Polymarket prediction markets. Unofficial. No account. | 0.2.8 | 1.9 MB | 8.0+ | GPL-3.0-only |
| [Price Per Unit](https://f-droid.org/packages/net.nitratine.priceperunit/) | Find the best deal for the same item at different prices. | 1.8.0 | 1.1 MB | 5.0+ | Apache-2.0 |
| [PriceGrab](https://f-droid.org/packages/com.mablanco.pricegrab/) | Compare two supermarket prices and find the cheaper one per unit. | 0.1.13 | 1.7 MB | 7.0+ | MIT |
| [Pro Expense](https://f-droid.org/packages/com.arduia.expense/) | A simple free finance note to safely record daily expense without any Ads. | 1.0.0-beta06 | 2.8 MB | 5.0+ | GPL-3.0-or-later |
| [Recurring Expense Tracker](https://f-droid.org/packages/de.dbauer.expensetracker/) | Keep track of your monthly spending | 0.21.5 | 4.2 MB | 8.0+ | GPL-3.0-only |
| [Simple Crypto Widget](https://f-droid.org/packages/com.brentpanther.bitcoinwidget/) | A simple widget to display prices for lots of cryptocurrencies. | 8.8.2 | 3.8 MB | 6.0+ | MIT |
| [Specie](https://f-droid.org/packages/org.billthefarmer.specie/) | Currency conversion | 1.14 | 0.5 MB | 5.0+ | GPL-3.0-only |
| [TabGreater](https://f-droid.org/packages/com.neatcode.tabgreater/) | Track spot pairs, perpetuals and events with charts and home-screen widgets | 1.4.1 | 4.0 MB | 8.0+ | GPL-3.0-or-later |
| [Vectorint](https://f-droid.org/packages/io.github.kamui2040.vectorint/) | See how much you can safely spend right now | 0.0.11 | 3.9 MB | 6.0+ | GPL-3.0-only |
| [Who Has My Stuff](https://f-droid.org/packages/de.freewarepoint.whohasmystuff/) | Manager for lent items | 1.1.3 | 5.9 MB | 8.0+ | GPL-3.0-only |

## 05-Tools.zip: Tools

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [ArityCalc](https://f-droid.org/packages/org.woheller69.arity/) | Scientific calculator for Android 5+ | 1.59 | 2.3 MB | 5.0+ | Apache-2.0 |
| [CalcYou](https://f-droid.org/packages/net.youapps.calcyou/) | Privacy Focused Calculator app built with MD3 | 5.3 | 2.3 MB | 6.0+ | GPL-3.0-only |
| [Candle](https://f-droid.org/packages/com.elasticrock.candle/) | A display flashlight | 1.7.1 | 1.3 MB | 7.0+ | GPL-3.0-only |
| [Chooser](https://f-droid.org/packages/com.uravgcode.chooser/) | Select random fingers on the screen | 1.5.0 | 1.5 MB | 8.0+ | GPL-3.0-only |
| [Dicer Privacy Friendly](https://f-droid.org/packages/org.secuso.privacyfriendlydicer/) | Roll dices | 2.0.0 | 2.9 MB | 4.2+ | GPL-3.0-only |
| [Flashy](https://f-droid.org/packages/rocks.poopjournal.flashy/) | Simple and Privacy-Friendly Flashlight App | 3.7 | 2.4 MB | 6.0+ | Apache-2.0 |
| [Game Counter](https://f-droid.org/packages/net.multun.gamecounter.fdroid/) | A customizable game point counter | 2.6.0 | 2.1 MB | 7.0+ | GPL-3.0-only |
| [GameMaster Dice](https://f-droid.org/packages/de.duenndns.gmdice/) | Dice Generator | 1.2-3-g973297a | 1.8 MB | 3.0+ | GPL-2.0-only |
| [gttrpg](https://f-droid.org/packages/com.feko.generictabletoprpg/) | Quick access for your DnD data with a built in way to track your character data. | 1.3.0 | 2.7 MB | 5.0+ | GPL-3.0-only |
| [Inflation Calculator](https://f-droid.org/packages/fr.corenting.convertisseureurofranc/) | Inflation calculator for various countries | 2.19 | 1.6 MB | 6.0+ | MIT |
| [OneTwo](https://f-droid.org/packages/com.nicue.onetwo/) | Provides you with dices, counter and timers | 2.2.0 | 3.9 MB | 5.0+ | MIT |
| [OpenCalc](https://f-droid.org/packages/com.darkempire78.opencalculator/) | Simple and beautiful calculator for Android | 3.2.0 | 2.4 MB | 5.0+ | GPL-3.0-only |
| [PassAndroid](https://f-droid.org/packages/org.ligi.passandroid/) | View Passbook files | 3.7.3 | 3.7 MB | 4.0+ | GPL-3.0-only |
| [Ripple](https://f-droid.org/packages/info.guardianproject.ripple/) | Trigger apps to protect your privacy when in anxious or panic situations | 0.3.2 | 2.3 MB | 4.0+ | GPL-3.0-or-later |
| [RPN](https://f-droid.org/packages/com.ath0.rpn/) | Reverse Polish Notation Calculator | 2.0.4 | 0.2 MB | 4.0.3+ | GPL-3.0-or-later |
| [Schulrechner](https://f-droid.org/packages/io.cardijey.schulrechner/) | The calculator you know from school | 1.15.0 | 3.4 MB | 7.0+ | GPL-3.0-only |
| [Torchlight Privacy Friendly](https://f-droid.org/packages/com.secuso.torchlight2/) | (SECUSO) Torchlight app with minimal permissions (CAMERA) and no advertisement | 1.3.5 | 2.7 MB | 4.2+ | GPL-3.0-only |
| [TTS Util](https://f-droid.org/packages/com.danefinlay.ttsutil/) | Text-to-Speech Utility Application | 4.1.1 | 2.4 MB | 5.0+ | Apache-2.0 |
| [Unit Converter Ultimate](https://f-droid.org/packages/com.physphil.android.unitconverterultimate/) | Convert between units with ease | 5.7.3 | 3.5 MB | 6.0+ | Apache-2.0 |
| [VAT Calculator](https://f-droid.org/packages/biz.binarysolutions.vatcalculator/) | Calculate VAT for any country in the world | 2.0.5 | 2.5 MB | 5.0+ | MIT |

## 06-Clock-and-Calendar.zip: Clock and calendar

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [10-bit Clock Widget](https://f-droid.org/packages/com.github.ashutoshgngwr.tenbitclockwidget/) | A beautiful BCD clock for your home screen | 2.2-1 | 1.3 MB | 4.0+ | GPL-3.0-only |
| [Analog Clock Widget](https://f-droid.org/packages/eu.nemui.ailin.uclock/) | Simple analog clock widget | 1.02j | 0.2 MB | 6.0+ | MIT |
| [Boardgame Clock Privacy Friendly](https://f-droid.org/packages/org.secuso.privacyfriendlyboardgameclock/) | (SECUSO) Boardgame Clock offers timers for boardgame time tracking | 1.2.0 | 3.1 MB | 5.0+ | GPL-3.0-or-later |
| [CalEF Calendar Entry Formatter](https://f-droid.org/packages/de.k3b.android.calef/) | Create and send Appointment-Confirmation-Message from Android-Calendar-Entry. | 1.1.2.1 | 0.6 MB | 4.0+ | GPL-3.0-or-later |
| [Calendar Import-Export](https://f-droid.org/packages/org.sufficientlysecure.ical/) | Import, Export & Backup your calendars using ics files | 2.8.1 | 1.7 MB | 4.0+ | GPL-3.0-only |
| [Chess Clock](https://f-droid.org/packages/com.chess.clock/) | Adjust your favorite timer to play chess online with friends! | 1.2.2 | 3.3 MB | 4.1+ | MPL-2.0 |
| [Clock31](https://f-droid.org/packages/com.dosse.clock31/) | Clock + Calendar combo widget for Android | 1.0.3 | 0.0 MB | 5.0+ | GPL-3.0-only |
| [Cofi](https://f-droid.org/packages/com.omelan.cofi/) | Open-source coffee timer. Easy-to-use interface. Perfect cup every time! | 1.21.5 | 3.4 MB | 7.1+ | GPL-3.0-only |
| [Flashy Alarm](https://f-droid.org/packages/com.github.whyrising.flashyalarm/) | Turn on flashlight/torch when alarm goes off. | 1.0.0 | 1.9 MB | 6.0+ | GPL-3.0-or-later |
| [Giggity](https://f-droid.org/packages/net.gaast.giggity/) | Schedule viewer for conferences and other events | 3.0.3 | 0.5 MB | 8.0+ | GPL-2.0-only |
| [LifeDots](https://f-droid.org/packages/com.mdiqentw.lifedots/) | Diary in 8 dimensions | 2.2.4 | 3.9 MB | 7.0+ | GPL-3.0-only |
| [MinCal Widget](https://f-droid.org/packages/cat.mvmike.minimalcalendarwidget/) | Minimal Calendar Widget | 2.23.0 | 1.4 MB | 8.0+ | BSD-3-Clause |
| [Nanji clock widget](https://f-droid.org/packages/com.kazufukurou.nanji/) | Clock widget for language learners | 1.4.3 | 2.0 MB | 5.0+ | Apache-2.0 |
| [OnTime](https://f-droid.org/packages/si.jakobkreft.ontime/) | Presentation timer for speakers at live events | 3.4 | 1.4 MB | 7.0+ | GPL-3.0-or-later |
| [Periodical](https://f-droid.org/packages/de.arnowelzel.android.periodical/) | A menstrual calender with calculation of fertile days according to Knaus-Ogino. | 1.97 | 3.1 MB | 6.0+ | GPL-3.0-or-later |
| [ProgressBars](https://f-droid.org/packages/org.mattvchandler.progressbars/) | A simple timer / countdown app | 2.1.2 | 2.5 MB | 4.4+ | MIT |
| [Self Attendance Tracker](https://f-droid.org/packages/com.github.rahul_gill.attendance/) | Attendance Tracker for students with focus on UI and usability | 1.1.0 | 2.0 MB | 8.0+ | GPL-3.0-only |
| [SimpleReminder](https://f-droid.org/packages/felixwiemuth.simplereminder/) | Quickly create reminders and get notified later | 0.9.15 | 3.1 MB | 5.0+ | GPL-3.0-or-later |
| [Sleep Timer](https://f-droid.org/packages/fr.smarquis.sleeptimer/) | Simplest Sleep Timer | 1.6.3 | 0.0 MB | 8.0+ | Apache-2.0 |
| [Stopwatch](https://f-droid.org/packages/com.github.muellerma.stopwatch/) | Stopwatch as quick tile | 1.7 | 0.8 MB | 7.0+ | Apache-2.0 |

## 07-Notes-and-Tasks.zip: Notes and tasks

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [BetterCounter](https://f-droid.org/packages/org.kde.bettercounter/) | A simple, multi-purpose counter app | 6.3.0 | 2.8 MB | 6.0+ | GPL-2.0-only |
| [Editor](https://f-droid.org/packages/org.billthefarmer.editor/) | Simple generic text editor | 1.98 | 0.3 MB | 5.0+ | GPL-3.0-only |
| [Habit-Maker](https://f-droid.org/packages/com.dessalines.habitmaker/) | A reward-based habit tracker for android. | 1.0.2-fdroid | 2.9 MB | 8.0+ | AGPL-3.0-only |
| [Habits](https://f-droid.org/packages/com.willbsp.habits/) | Habits is an app for tracking and helping to maintain good habits. | 1.2.0 | 1.8 MB | 8.0+ | GPL-3.0-or-later |
| [InfiniList](https://f-droid.org/packages/uk.sensoryunderload.infinilist/) | Nesting-List Application. | 1.3.0 | 2.2 MB | 4.4+ | GPL-3.0-or-later |
| [Karui ToDo](https://f-droid.org/packages/io.github.ronynn.karui/) | 200kB aesthetic notes app with pomodoro, calendar, reminders and widgets | 2.3 | 0.2 MB | 5.0+ | GPL-3.0-only |
| [neutriNote CE](https://f-droid.org/packages/com.appmindlab.nano/) | A hub of written thoughts in fast searchable plain text | 4.7.0 | 3.7 MB | 8.0+ | GPL-3.0-or-later |
| [Notally](https://f-droid.org/packages/com.omgodse.notally/) | A simple and elegant open source notes app | 6.2 | 1.9 MB | 5.0+ | GPL-3.0-only |
| [Page](https://f-droid.org/packages/com.page.bizzle/) | The simplest note taking app. | 1.2 | 0.0 MB | 5.0+ | GPL-3.0-only |
| [Rank-My-Favs](https://f-droid.org/packages/com.dessalines.rankmyfavs/) | Rank your favorite things, using simple pair-wise matchups. | 0.6.23 | 3.1 MB | 7.0+ | AGPL-3.0-only |
| [Shop With Mom](https://f-droid.org/packages/org.jdfossapps.android.shopwithmom/) | Create price and unit comparisons and create a shopping list. | 0.0.6 | 1.9 MB | 5.0+ | GPL-3.0-only |
| [ShoppingList](https://f-droid.org/packages/pl.edu.pjwstk.s999844.shoppinglist/) | a simple shopping list application | v1.21.0 | 1.4 MB | 7.1+ | GPL-2.0-only |
| [SimpleMarkdown](https://f-droid.org/packages/com.wbrawner.simplemarkdown.free/) | A simple markdown editor | 2026.10-free | 3.3 MB | 6.0+ | Apache-2.0 |
| [SimpleTextEditor](https://f-droid.org/packages/com.maxistar.textpad/) | This is simple text editor that can help you with editing text files. | 1.31.4 | 2.2 MB | 5.0+ | GPL-3.0-or-later |
| [Tickmate](https://f-droid.org/packages/de.smasi.tickmate/) | One bit journal | 1.4.15 | 2.4 MB | 5.0+ | GPL-3.0-only |
| [To Do](https://f-droid.org/packages/com.xmission.trevin.android.todo/) | Create checklists | 1.6.4 | 2.0 MB | 5.0+ | GPL-3.0-only |
| [TodoTree](https://f-droid.org/packages/nl.tsmeets.todotree/) | The tree based todo and note taking app | 1.5 | 2.3 MB | 8.0+ | GPL-3.0-only |
| [uNote](https://f-droid.org/packages/app.varlorg.unote/) | Lightweight and minimalist notepad | 1.9.2 | 0.2 MB | 8.0+ | GPL-3.0-only |
| [VerveDo](https://f-droid.org/packages/cn.super12138.todo/) | A concise to-do app that follows Material 3 Expressive. | 3.6.1 | 3.4 MB | 8.0+ | GPL-3.0-only |
| [Yatoo](https://f-droid.org/packages/com.paultirk.yatoo/) | Yet another todo app | 0.12.1 | 3.4 MB | 5.1+ | AGPL-3.0-or-later |

## 08-Music-Video-and-Photos.zip: Music, video and photos

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [Audio Spectrum Analyzer](https://f-droid.org/packages/org.woheller69.audio_analyzer_for_android/) | A handy real-time audio spectrum and spectrogram analyzer | 3.2 | 1.7 MB | 4.0+ | Apache-2.0 |
| [Camera Date Folders](https://f-droid.org/packages/de.kromke.andreas.cameradatefolders/) | Sort photos from camera folder into a date specific subfolder structure | 1.5.3 | 2.9 MB | 6.0+ | GPL-3.0-only |
| [CameraAlign](https://f-droid.org/packages/org.jshobbysoft.cameraalign/) | Align your phone with a previously taken photo | 3.4 | 2.1 MB | 7.0+ | AGPL-3.0-or-later |
| [ChromaDoze](https://f-droid.org/packages/net.pmarks.chromadoze/) | Noise generator | 4.4 | 1.3 MB | 4.0+ | GPL-3.0-only |
| [Classical Music Tagger](https://f-droid.org/packages/de.kromke.andreas.musictagger/) | A plain audio file metadata editor especially for classical music | 1.11 | 3.0 MB | 5.0+ | GPL-3.0-only |
| [Doodle Dudette](https://f-droid.org/packages/ardash.doodledudette/) | Doodle, drawing and painting for children in an Android App | 1.0.8 | 3.4 MB | 4.4+ | GPL-3.0-or-later |
| [Metronome](https://f-droid.org/packages/com.bobek.metronome/) | A simple and elegant metronome | 2.3.0 | 3.4 MB | 7.0+ | GPL-3.0-only |
| [Microphone](https://f-droid.org/packages/net.bitplane.android.microphone/) | Feeds audio from the mic right out of the speaker | 1.0.3 | 1.6 MB | 6.0+ | MIT |
| [Musekit](https://f-droid.org/packages/com.kwasow.musekit/) | A simple tuner and metronome, no distractions | 3.0.0 | 2.9 MB | 6.0+ | GPL-3.0-or-later |
| [Music Player Lite](https://f-droid.org/packages/com.atul.musicplayer/) | An elegant and light weight music player | 0.17 | 2.0 MB | 6.0+ | Unlicense |
| [Open Camera](https://f-droid.org/packages/net.sourceforge.opencamera/) | Camera App | 1.57 | 5.2 MB | 6.0+ | GPL-3.0-or-later |
| [Opus 1 Music Player](https://f-droid.org/packages/de.kromke.andreas.opus1musicplayer/) | Feature enhanced sibling of the "Unpopular Music Player" | 2.66 | 2.9 MB | 5.0+ | GPL-3.0-only |
| [Oscilloscope](https://f-droid.org/packages/org.billthefarmer.scope/) | Audio Oscilloscope and Spectrum | 1.40 | 0.1 MB | 6.0+ | GPL-3.0-only |
| [Sheepy Horn](https://f-droid.org/packages/com.mendhak.sheepyhorn/) | Plays the "wah wah waaah" sound. Use this when someone tells a bad joke. | 5 | 0.9 MB | 6.0+ | MIT |
| [Stream Player](https://f-droid.org/packages/nl.sonck.streamplayer/) | A simple HTTP stream player | 1.2.4 | 2.9 MB | 5.0+ | GPL-3.0-or-later |
| [Tiny Music Player](https://f-droid.org/packages/com.martinmimigames.tinymusicplayer/) | Android 1.0+ minimal (&lt;20KB) notification based audio player | 1.3 | 0.0 MB | 1.0+ | GPL-3.0-only |
| [Transistor](https://f-droid.org/packages/org.y20k.transistor/) | Transistor is an app for listening to radio stations over the internet. | 4.3.11 | 3.5 MB | 7.1+ | MIT |
| [Tuning fork](https://f-droid.org/packages/io.github.poretsky.tuningfork/) | Reference tones source for musical instruments tuning | 1.0.4 | 1.0 MB | 6.0+ | MIT |
| [Unpopular Music Player](https://f-droid.org/packages/de.kromke.andreas.unpopmusicplayerfree/) | Plain music player especially for classical music, for locally stored files | 2.85 | 2.4 MB | 5.0+ | GPL-3.0-only |
| [Video Diary](https://f-droid.org/packages/com.lukeneedham.videodiary/) | Video Diary - record your life in one short video a day | 1.0.8 | 2.9 MB | 5.0+ | GPL-3.0-only |

## 09-Security-and-Privacy.zip: Security and privacy

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [Aegis Authenticator](https://f-droid.org/packages/com.beemdevelopment.aegis/) | Free, secure and open source 2FA app to manage tokens for your online services | 3.4.3 | 6.9 MB | 6.0+ | GPL-3.0-only |
| [Aer](https://f-droid.org/packages/alt.nainapps.aer/) | Private storage utility for android with support for external storage media | 2024.12.25 | 1.4 MB | 8.0+ | GPL-3.0-only |
| [Anemo](https://f-droid.org/packages/exe.bbllw8.anemo/) | A private local storage utility application for android. | 2.7.1 | 0.1 MB | 8.0+ | GPL-3.0-only |
| [App Lock](https://f-droid.org/packages/dev.pranav.applock/) | Secure your sensitive apps with powerful biometric protection using AppLock! | 2.5.1 | 2.3 MB | 8.0+ | MIT |
| [BLACKBOX](https://f-droid.org/packages/com.blackbox.app/) | File Encryption & Vault | 2.1.0 | 1.4 MB | 5.1+ | MIT |
| [Derandom](https://f-droid.org/packages/org.asnelt.derandom/) | Pseudo random number predictor | 2.7 | 3.2 MB | 5.0+ | Apache-2.0 |
| [DNS Hero](https://f-droid.org/packages/com.gianlu.dnshero/) | Inspect DNS zones like a superhero | 1.7.0 | 3.6 MB | 5.0+ | GPL-3.0-only |
| [KeePassDroid](https://f-droid.org/packages/com.android.keepass/) | KeePass-compatible password safe | 2.8.1 | 3.9 MB | 6.0+ | GPL-2.0-or-later |
| [Mage](https://f-droid.org/packages/dev.mage.age/) | Android GUI for age file encryption, built on kage. | 0.1.13 | 3.1 MB | 8.0+ | Apache-2.0 |
| [MemoryGuardian](https://f-droid.org/packages/ara.memoryguardian/) | Take Control of Your Clipboard | 1.5.0 | 1.2 MB | 5.0+ | GPL-3.0-only |
| [NetGuard](https://f-droid.org/packages/eu.faircode.netguard/) | A simple way to block access to the internet per application | 2.337 | 2.9 MB | 6.0+ | GPL-3.0-only |
| [Password Generator](https://f-droid.org/packages/com.vecturagames.android.app.passwordgenerator/) | Password Generator is an app for generating secure passwords | 1.12.2 | 1.4 MB | 6.0+ | Apache-2.0 |
| [Password Monitor](https://f-droid.org/packages/com.password.monitor/) | Ensure your password safety by scanning for potential breaches. | 1.0.7 | 2.8 MB | 8.0+ | GPL-3.0-only |
| [personalDNSfilter](https://f-droid.org/packages/dnsfilter.android/) | DNS request based Host Blocker over local VPN using a Blocklist | 1.50.61.5 | 0.6 MB | 4.2+ | GPL-2.0-only |
| [PINcredible](https://f-droid.org/packages/de.cyb3rko.pincredible/) | Modern and secure Android app to help you remember any PIN | 1.0.1 | 3.5 MB | 6.0+ | Apache-2.0 |
| [Ruam Mij](https://f-droid.org/packages/com.akexorcist.ruammij/) | Suspicious app scanner with privacy respects | 1.3.0 | 2.8 MB | 6.0+ | Apache-2.0 |
| [Simple Text Crypt](https://f-droid.org/packages/com.aidinhut.simpletextcrypt/) | Encrypts plain text using AES256 | 6.0 | 2.2 MB | 8.0+ | GPL-3.0-or-later |
| [Spass](https://f-droid.org/packages/org.asafonov.spass/) | Small but effective password manager for android. | 2.3 | 1.1 MB | 5.0+ | MIT |
| [Vault](https://f-droid.org/packages/com.arsvechkarev.vault/) | Simple, secure and fast password manager compatible with KeePass | 1.0.4 | 2.3 MB | 8.0+ | GPL-3.0-only |
| [Virtual Host](https://f-droid.org/packages/com.github.xfalcon.vhosts/) | hosts for android,implement by vpn mode,supports wildcard DNS records | 2.2.2 | 1.2 MB | 4.4+ | GPL-3.0-only |

## 10-Files-and-System.zip: Files and system

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [AlwaysOn](https://f-droid.org/packages/io.github.domi04151309.alwayson/) | Android app which adds an always on display. Free, no ads and open source. | 3.10.0 | 3.4 MB | 7.0+ | GPL-3.0-only |
| [Auto Auto-Rotate](https://f-droid.org/packages/com.jarsilio.android.autoautorotate/) | Automatically remembers your auto-rotate setting for every app | 1.2.4 | 3.0 MB | 6.0+ | GPL-3.0-only |
| [Battery Notification](https://f-droid.org/packages/com.ominous.batterynotification/) | Battery stats at a glance! | 1.4.7 | 1.0 MB | 4.2+ | GPL-3.0-or-later |
| [Cache Cleaner](https://f-droid.org/packages/com.github.bmx666.appcachecleaner/) | Clean cache of installed user and system apps using Accessibility | 2.3.0 | 3.4 MB | 6.0+ | AGPL-3.0-only |
| [DataStats](https://f-droid.org/packages/jp.takke.datastats/) | View bandwith usage | 4.1.0 | 2.2 MB | 6.0+ | Apache-2.0 |
| [DiskUsage](https://f-droid.org/packages/com.google.android.diskusage/) | Disk usage explorer | 5.0-alpha1 | 1.6 MB | 5.0+ | GPL-2.0-or-later |
| [Extirpater](https://f-droid.org/packages/us.spotco.extirpater/) | A free space eraser | 1.8 | 0.1 MB | 4.0+ | AGPL-3.0-or-later |
| [Floating Mute](https://f-droid.org/packages/com.github.mkalmousli.floating_mute/) | Quickly mute and unmute your device. | 4.0.1 | 2.3 MB | 5.0+ | GPL-3.0-only |
| [Ghost Commander](https://f-droid.org/packages/com.ghostsq.commander/) | Dual-panel file manager | 1.64.2b4 | 5.0 MB | 5.0+ | GPL-3.0-only |
| [Healthy Battery Charging](https://f-droid.org/packages/biz.binarysolutions.healthybatterycharging/) | Prolong the life of your battery by keeping it charged between 40% and 80% | 2.2 | 2.4 MB | 4.0.3+ | MIT |
| [Mute reminder](https://f-droid.org/packages/com.github.muellerma.mute_reminder/) | Remind you to mute media | 2.15 | 2.7 MB | 5.0+ | Apache-2.0 |
| [NotificationLog](https://f-droid.org/packages/de.jl.notificationlog/) | Logs system notifications | 1.21 | 2.8 MB | 5.0+ | GPL-3.0-or-later |
| [OpenPods](https://f-droid.org/packages/com.dosse.airpods/) | The Free and Open Source app for monitoring your AirPods on Android | 1.11 | 3.4 MB | 8.0+ | GPL-3.0-only |
| [PingOff](https://f-droid.org/packages/com.jarsilio.android.pingoff/) | Silence your phone automatically when using selected apps. | 1.0.4 | 3.1 MB | 6.0+ | GPL-3.0-only |
| [QRshare](https://f-droid.org/packages/com.wchung.qrshare/) | Generate QR codes on share intent | 1.0.22 | 0.8 MB | 5.0+ | Apache-2.0 |
| [Shelter](https://f-droid.org/packages/net.typeblog.shelter/) | Isolate and run multiple instances of apps using Work Profiles | 1.9.1 | 2.8 MB | 7.0+ | GPL-3.0-only |
| [Sound Toggle](https://f-droid.org/packages/com.grmasa.soundtoggle/) | quickly switch the audio mode of your device | 1.3.6 | 3.0 MB | 7.0+ | GPL-3.0-or-later |
| [Voice Notify](https://f-droid.org/packages/com.pilot51.voicenotify/) | Spoken notifications | 1.4.4 | 3.9 MB | 5.0+ | Apache-2.0 |
| [WiFi Widget](https://f-droid.org/packages/com.w2sv.wifiwidget/) | Monitor your Wi-Fi connection at a glance with a sleek, customizable widget. | 1.9.0 | 3.8 MB | 8.0+ | GPL-3.0-only |
| [WiFiAnalyzer](https://f-droid.org/packages/com.vrem.wifianalyzer/) | Optimize your Wi-Fi network | 3.3.1 | 2.1 MB | 7.0+ | GPL-3.0-only |

## 11-Reading-and-Learning.zip: Reading and learning

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [1List](https://f-droid.org/packages/com.lolo.io.onelist/) | Simple app to manage several lists from only one screen | 1.5.3 | 2.5 MB | 6.0+ | MIT |
| [Areada](https://f-droid.org/packages/app.areada/) | A lightweight offline reader for EPUB, PDF, TXT, and FB2. | 1.1.4 | 2.3 MB | 6.0+ | Apache-2.0 |
| [Blitzortung Lightning Monitor](https://f-droid.org/packages/org.blitzortung.android.app/) | Get an overview of the current thunderstorm situation | 2.6.1 | 3.2 MB | 6.0+ | Apache-2.0 |
| [Bubble](https://f-droid.org/packages/org.woheller69.level/) | Spirit level and ruler | 3.5 | 1.3 MB | 4.0.3+ | GPL-3.0-or-later |
| [Dahdidahdit](https://f-droid.org/packages/com.paddlesandbugs.dahdidahdit/) | An Actual Morse Code Trainer — Not Just A Morse Code Generator | 1.19.0 | 3.2 MB | 7.0+ | GPL-3.0-only |
| [freeDictionaryApp](https://f-droid.org/packages/io.github.yamin8000.owl/) | a dictionary app for Free Dictionary API and Wiktionary API | 1.8.5 | 3.2 MB | 7.0+ | GPL-3.0-only |
| [Geological Time Scale](https://f-droid.org/packages/org.tengel.timescale/) | Display the geological time scale of the Earth's history. | 0.7.1 | 0.1 MB | 6.0+ | GPL-3.0-or-later |
| [Jargon](https://f-droid.org/packages/com.hackerapps.jargon/) | Offline reader for the Jargon File, the original hacker culture dictionary | 1.2.0 | 2.0 MB | 8.0+ | GPL-3.0-only |
| [JMdict droid](https://f-droid.org/packages/fr.ryder.benoit.jmdictdroid/) | A Japanese to English dictionary, based on JMdict. | 1.5 | 1.4 MB | 7.0+ | GPL-3.0-only |
| [Morse Trainer](https://f-droid.org/packages/es.eoinrul.ecwt/) | Learn to receive morse code | 4.6 | 1.6 MB | 5.0+ | MIT |
| [Myne](https://f-droid.org/packages/com.starry.myne/) | Android application to download & read ebooks from the Project GutenBerg. | 5.1.0 | 6.4 MB | 8.0+ | Apache-2.0 |
| [News Reader](https://f-droid.org/packages/livio.rssreader/) | Minimalistic yet powerful news reader with text to speech capability | 1.4.1 | 3.4 MB | 7.0+ | GPL-2.0-only |
| [Notification Dictionary](https://f-droid.org/packages/com.xtreak.notificationdictionary/) | An Android app to display meaning of the word as notification. | 0.0.24 | 2.0 MB | 7.0+ | MIT |
| [OSS-Dict](https://f-droid.org/packages/com.akylas.aard2/) | Offline Dictionaries | 2.1.0 | 2.9 MB | 7.0+ | GPL-3.0-only |
| [Quick Calculation](https://f-droid.org/packages/io.github.subhamtyagi.quickcalculation/) | Improve your Maths Calculation Speed | 1.4 | 2.1 MB | 5.0+ | GPL-3.0-only |
| [QuickWord](https://f-droid.org/packages/io.github.jtrv.quickword/) | Select a word anywhere, get its definition as a notification. Offline. | 1.0.3 | 2.4 MB | 8.0+ | MIT |
| [Readrops](https://f-droid.org/packages/com.readrops.app/) | multi-services RSS client | 2.1.1 | 5.1 MB | 5.0+ | GPL-3.0-only |
| [StudyDesk](https://f-droid.org/packages/com.StudyDesk.app/) | Know what to study next — a decision-free study tracker | 1.23.0 | 2.1 MB | 7.0+ | MIT |
| [The Kana Quiz](https://f-droid.org/packages/com.noprestige.kanaquiz/) | Learning Japanese? Test and train your knowledge in Hiragana or Katakana | 0.15.1-pure | 2.1 MB | 5.1+ | Apache-2.0 |
| [WikiReader](https://f-droid.org/packages/org.nsh07.wikireader/) | Read Wikipedia pages distraction-free | 2.5.5 | 3.4 MB | 8.0+ | GPL-3.0-only |

## 12-Health-and-Fitness.zip: Health and fitness

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [Counter](https://f-droid.org/packages/me.tsukanov.counter/) | Tally counter that makes counting easier. | 36 | 2.5 MB | 7.0+ | Apache-2.0 |
| [Daily Screen Time](https://f-droid.org/packages/com.soberdigital.screentimetracker/) | Track your daily screen time and regain control of your attention. | 1.0 | 2.5 MB | 8.0+ | GPL-3.0-or-later |
| [Decisions](https://f-droid.org/packages/de.markusfisch.android.libra/) | Helps in decision making by weighing arguments | 1.13.2 | 2.7 MB | 4.0+ | MIT |
| [Exercise Reminders](https://f-droid.org/packages/nodo.crogers.exercisereminders/) | Notifications to do simple exercises at regular intervals. | 1.7.4 | 4.9 MB | 8.0+ | GPL-3.0-only |
| [hEARtest](https://f-droid.org/packages/org.woheller69.audiometry/) | Quick and simple hearing evaluation | 2.3 | 1.4 MB | 6.0+ | GPL-3.0-only |
| [LimeLog](https://f-droid.org/packages/com.limecore.workouttracker/) | Track your lifts and beat your personal records | 1.23.0 | 4.7 MB | 8.0+ | MIT |
| [MedicLog](https://f-droid.org/packages/org.paladyn.mediclog/) | Log basic medical information | 0.2.19 | 2.5 MB | 4.0+ | GPL-3.0-only |
| [Meditation Assistant](https://f-droid.org/packages/sh.ftp.rocketninelabs.meditationassistant.opensource/) | Feature packed meditation session timer and recorder | 1.6.9 | 5.1 MB | 5.0+ | GPL-3.0-only |
| [Mindful Attention Awareness Scale](https://f-droid.org/packages/biz.binarysolutions.mindfulscale/) | Find out how mindful you are on a scale of 1 to 6 | 1.0.8 | 0.9 MB | 5.0+ | MIT |
| [OpenPillReminder](https://f-droid.org/packages/dev.mariinkys.OpenPillReminder/) | Open source lady pill (birth control) tracker | 1.0.8 | 1.8 MB | 8.0+ | GPL-3.0-only |
| [Paseo](https://f-droid.org/packages/ca.chancehorizon.paseo/) | A free and open source step counting app. | 1.8.1 | 6.5 MB | 6.0+ | MIT |
| [Perceived Stress Scale](https://f-droid.org/packages/biz.binarysolutions.stress/) | Are you stressed? Take the test to find out how stressed you are. | 1.1.3 | 1.0 MB | 5.0+ | MIT |
| [PIM](https://f-droid.org/packages/com.pleaseinconvenienceme.pim/) | Fight phone addiction by making distracting apps inconvenient | 1.8.6 | 2.3 MB | 8.0+ | GPL-3.0-or-later |
| [RacketGhost](https://f-droid.org/packages/com.markusborg.test/) | Ghosting Coach for Squash, Badminton and Racketlon | 1.8.6 | 4.1 MB | 4.0+ | MIT |
| [Screen Time](https://f-droid.org/packages/com.atharok.screentime/) | Easily track the time you spend on your device and apps. | 1.4.2 | 2.5 MB | 7.0+ | GPL-3.0-or-later |
| [Screen Time](https://f-droid.org/packages/de.markusfisch.android.screentime/) | Display your screen time in a permanent notification | 1.4.0 | 0.2 MB | 3.0+ | Unlicense |
| [Simpill](https://f-droid.org/packages/com.winston69.simpill/) | Easily set reminders for your medications. | 1.3.4 | 3.4 MB | 5.0+ | GPL-3.0-only |
| [Smart EggTimer](https://f-droid.org/packages/org.woheller69.eggtimer/) | With Smart EggTimer you can cook eggs perfectly. | 3.2 | 5.9 MB | 5.0+ | GPL-3.0-only |
| [Umpire Assistant](https://f-droid.org/packages/com.adiamas.umpireassistant/) | Pitch count and score tracker for baseball, softball, and kickball officials. | 1.1.0 | 2.0 MB | 8.0+ | Apache-2.0 |
| [Zazen](https://f-droid.org/packages/com.zazen/) | A minimal, offline meditation timer with interval bells. | 1.6.1 | 2.6 MB | 8.0+ | MIT |

## 13-Weather-and-Maps.zip: Weather and maps

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [Adresilo](https://f-droid.org/packages/com.adresilo.android/) | Search for places | v1.3.0 | 1.7 MB | 7.0+ | GPL-3.0-or-later |
| [BikeSharingHub](https://f-droid.org/packages/fr.fdesousa.bikesharinghub/) | Shared bikes availability in your city | 2.1.5 | 3.9 MB | 4.0+ | GPL-3.0-or-later |
| [Blue Square Speedometer](https://f-droid.org/packages/net.nhiroki.bluesquarespeedometer/) | Simple speedometer & GPS viewer | 1.2.1 | 0.8 MB | 6.0+ | Apache-2.0 |
| [Bura](https://f-droid.org/packages/com.davidtakac.bura/) | Modern weather app with graphs and thoughtful data visualization | 1.9.3 | 3.4 MB | 9+ | GPL-3.0-or-later |
| [Compass](https://f-droid.org/packages/com.bobek.compass/) | A simple and clean compass | 2.3.1 | 3.0 MB | 7.0+ | GPL-3.0-only |
| [Forecastie](https://f-droid.org/packages/cz.martykan.forecastie/) | A simple, copylefted libre software weather app for Android. | 1.23 | 4.5 MB | 4.4+ | GPL-3.0-or-later |
| [GPS Cockpit](https://f-droid.org/packages/org.woheller69.gpscockpit/) | GPS Cockpit & Head-Up Display | 3.0 | 2.3 MB | 7.0+ | AGPL-3.0-or-later |
| [GPS Locker](https://f-droid.org/packages/com.github.mrrar.gps_locker/) | Keep the GPS locked at all times on an Android device. | 0.1.1 | 0.0 MB | 3.0+ | GPL-2.0-only |
| [GPSTest](https://f-droid.org/packages/com.android.gpstest.osmdroid/) | An app for testing GPS and GNSS capabilities of a device | 3.11.0 | 3.7 MB | 7.0+ | Apache-2.0 |
| [Luftlinie](https://f-droid.org/packages/de.westnordost.luftlinie/) | Navigation for Birds | 1.8 | 3.0 MB | 5.0+ | GPL-3.0-only |
| [MapFlip](https://f-droid.org/packages/de.goork.mapflip/) | Open map links in navigation apps: automatic redirect, route & directions. | 1.5.3 | 1.2 MB | 8.0+ | MIT |
| [MBCompass](https://f-droid.org/packages/com.mubarak.mbcompass/) | Compass, GPS tracker & offline maps. No ads, no tracking. | 1.1.19 | 2.3 MB | 6.0+ | GPL-3.0-only |
| [Offi](https://f-droid.org/packages/de.schildbach.oeffi/) | King of public transit planning! | 14.0.12 | 2.0 MB | 8.0+ | GPL-3.0-only |
| [OpenTopoMap Viewer](https://f-droid.org/packages/org.nitri.opentopo/) | Online client for maps from OTM project, import GPX and show own location | 1.43.1 | 3.9 MB | 7.0+ | Apache-2.0 |
| [osm2gmaps](https://f-droid.org/packages/net.retiolus.osm2gmaps/) | Convert coordinates and map links between formats, services and apps | 0.13.1 | 2.3 MB | 8.0+ | GPL-3.0-only |
| [PeakOrama](https://f-droid.org/packages/org.woheller69.PeakOrama/) | PeakOrama shows mountains around a location | 3.7 | 2.1 MB | 8.0+ | GPL-3.0-only |
| [Rando GPX](https://f-droid.org/packages/fr.pierre.randogpx/) | Record your hikes and export them as GPX, no Google Play Services required. | 0.4.5 | 3.5 MB | 8.0+ | GPL-3.0-or-later |
| [Stateful Speedometer](https://f-droid.org/packages/com.github.timboode.statefulspeedometer/) | Stateful speedometer & GPS viewer | 0.2.0 | 1.0 MB | 4.0.3+ | Apache-2.0 |
| [Status Bar Speedometer](https://f-droid.org/packages/ch.rmy.android.statusbar_tacho/) | Displays your current speed in your status bar | 3.15.1 | 3.4 MB | 6.0+ | MIT |
| [World Weather](https://f-droid.org/packages/com.haringeymobile.ukweather/) | View weather forecast | 1.2.6 | 1.7 MB | 4.0+ | Apache-2.0 |

## 14-Communication.zip: Communication

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [Call Limiter](https://f-droid.org/packages/com.thirumalai.calllimiter/) | Limit call duration per contact and automatically hang up when time is up | 0.3.10 | 2.9 MB | 7.0+ | GPL-3.0-only |
| [CodeCatcher](https://f-droid.org/packages/co.ec.cnsyn.codecatcher/) | Filter Sms Messages and Automate Your Device | 1.0.131 | 2.6 MB | 7.0+ | GPL-3.0-or-later |
| [Emerald Dialer](https://f-droid.org/packages/ru.henridellal.dialer/) | Make calls, view call log | 1.0.23 | 0.5 MB | 5.0+ | GPL-3.0-only |
| [Ethic One Call](https://f-droid.org/packages/org.jpi59.ethichandoff/) | Lend your phone for one call while keeping the rest private. | 0.1.1 | 0.0 MB | 8.0+ | GPL-3.0-or-later |
| [Fossify Messages](https://f-droid.org/packages/org.fossify.messages/) | Open-source and Ad-free SMS/MMS messaging app | 1.10.3 | 6.8 MB | 8.0+ | GPL-3.0-only |
| [Friend Alert](https://f-droid.org/packages/xyz.crucitti.friendalert/) | Nurture distant friendships with timely reminders | 1.2.0 | 6.0 MB | 7.0+ | AGPL-3.0-only |
| [Keep Alive](https://f-droid.org/packages/io.keepalive.android/) | Notify others if you haven't used your device in a given period of time | 1.5.1 | 2.6 MB | 5.1+ | Apache-2.0 |
| [Keep SIM Alive](https://f-droid.org/packages/app.kotowski.keepsimalive.vanilla/) | Scheduled keep-alive SMS so prepaid, roaming or backup SIMs stay active | 1.0.1 | 2.7 MB | 7.0+ | GPL-3.0-or-later |
| [Kiosk](https://f-droid.org/packages/com.shapeshed.kiosk/) | A Hacker News reader for Android. | 0.1.1 | 5.5 MB | 8.0+ | Apache-2.0 |
| [Koler](https://f-droid.org/packages/com.chooloo.www.koler/) | uniquely stylized phone app with customizable features | v1.6.1 | 5.0 MB | 7.1+ | GPL-3.0-only |
| [Libre Contacts Backup](https://f-droid.org/packages/com.ashkanrafiee.librecontactsbackup/) | Offline contact backups with optional encryption | 2.9.0 | 0.2 MB | 8.0+ | GPL-3.0-only |
| [Libre SMS Backup](https://f-droid.org/packages/com.ashkanrafiee.libresmsbackup/) | Private backups of SMS, MMS, and call logs with optional encryption. | 1.0.4 | 0.3 MB | 8.0+ | GPL-3.0-only |
| [Materialistic Nouveau](https://f-droid.org/packages/com.growse.android.io.github.hidroh.materialistic/) | Material design Hacker News client for Android | v4.0.11 | 3.4 MB | 6.0+ | Apache-2.0 |
| [OpenContacts](https://f-droid.org/packages/opencontacts.open.com.opencontacts/) | A different database for contacts to keep them private only to you. | 32.0 | 4.5 MB | 4.1+ | GPL-3.0-only |
| [Raise To Answer](https://f-droid.org/packages/me.hackerchick.raisetoanswer/) | Simply hold your phone to your ear to answer an incoming call | 3.6.6 | 3.0 MB | 8.0+ | MIT |
| [SimpleEmail](https://f-droid.org/packages/org.dystopia.email/) | Simple and minimalistic email app | 1.5.4 | 2.9 MB | 5.0+ | GPL-3.0-only |
| [Skylib](https://f-droid.org/packages/dev.bg.skylib/) | An alternative Bluesky frontend | 1.3.4 | 4.0 MB | 7.0+ | AGPL-3.0-or-later |
| [SmartFind](https://f-droid.org/packages/com.smartfind.app/) | Find your phone with an SMS from a trusted contact | 1.1.3 | 2.9 MB | 8.0+ | GPL-3.0-only |
| [SMS Import Export](https://f-droid.org/packages/com.github.tmo1.sms_ie/) | Imports and exports SMS and MMS messages and other data. | 2.13.0-standard | 5.0 MB | 7.0+ | GPL-3.0-or-later |
| [Vibe](https://f-droid.org/packages/me.lucky.vibe/) | Vibrate on a call answer or end | 1.2.0 | 5.5 MB | 6.0+ | GPL-3.0-only |

## 15-Home-Screen-and-Keyboard.zip: Home screen and keyboard

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [Activity Launcher](https://f-droid.org/packages/de.szalkowski.activitylauncher/) | Create shortcuts for apps and activities | 2.5.1 | 3.6 MB | 4.1+ | ISC |
| [Blurred Lines](https://f-droid.org/packages/cxa.lineswallpaper/) | Live wallpaper | 1.6 | 3.1 MB | 7.0+ | MIT |
| [Ethic Keyboard](https://f-droid.org/packages/org.jpi59.teclado/) | An app for those who only need a keyboard and nothing more | 6.6.6 | 0.6 MB | 7.0+ | GPL-3.0-or-later |
| [GIF Live Wallpaper](https://f-droid.org/packages/net.redwarp.gifwallpaper/) | A Live Wallpaper that will display animated GIFs as your phone background. | 2.2.0 | 2.2 MB | 5.0+ | Apache-2.0 |
| [KISS Launcher](https://f-droid.org/packages/fr.neamar.kiss/) | Blazingly fast launcher focused on search | 3.30.1 | 2.9 MB | 5.0+ | GPL-3.0-only |
| [Limitless grid](https://f-droid.org/packages/cxa.gridwallpaper/) | Live wallpaper | 1.6 | 3.0 MB | 7.0+ | MIT |
| [Lunar Launcher](https://f-droid.org/packages/rasel.lunar.launcher/) | Feature rich android home with minimal look. | 2.8.2 | 2.7 MB | 8.0+ | GPL-3.0-only |
| [Materials Live Wallpaper](https://f-droid.org/packages/com.reminimalism.materialslivewallpaper/) | A live wallpaper that renders materials | 1.10 | 3.7 MB | 5.0+ | GPL-3.0-only |
| [Matrix Rain Live Wallpaper](https://f-droid.org/packages/app.matrixrain/) | Customizable Matrix code rain live wallpaper with 6 themes & true OLED black. | 1.0.2 | 1.6 MB | 7.0+ | MIT |
| [Pie Launcher](https://f-droid.org/packages/de.markusfisch.android.pielauncher/) | Control your phone with a dynamic pie menu instead of fixed positioned icons. | 1.29.0 | 0.3 MB | 2.3+ | MIT |
| [Shader Editor](https://f-droid.org/packages/de.markusfisch.android.shadereditor/) | Create and edit GLSL shaders | 2.36.3 | 3.6 MB | 6.0+ | MIT |
| [Simple Keyboard](https://f-droid.org/packages/rkr.simplekeyboard.inputmethod/) | An app for those who only need a keyboard and nothing more | 6.9 | 0.7 MB | 7.0+ | Apache-2.0 |
| [Son of Hackers Keyboard](https://f-droid.org/packages/lu.knaff.alain.son_of_hacker/) | Son of Hacker's Keyboard: a PC style keyboard and the ideal companion for Termux | 1.43.16 | 2.4 MB | 7.0+ | Apache-2.0 |
| [Taskbar](https://f-droid.org/packages/com.farmerbb.taskbar/) | Use a start menu to access apps | 6.2.2-r2 | 2.8 MB | 5.0+ | Apache-2.0 |
| [Text Launcher](https://f-droid.org/packages/ademar.textlauncher/) | A lightweight Android Launcher. | 1.4.1 | 0.0 MB | 4.0+ | MIT |
| [Traditional T9](https://f-droid.org/packages/io.github.sspanak.tt9/) | A T9 keyboard inspired by the classic Nokia phones of the 2000s. | 63.0 | 2.7 MB | 7.0+ | Apache-2.0 |
| [Unexpected Keyboard](https://f-droid.org/packages/juloo.keyboard2/) | Lightweight and privacy-conscious virtual keyboard for Android. | 2.2.1 | 0.9 MB | 5.0+ | GPL-3.0-only |
| [Unlauncher](https://f-droid.org/packages/com.jkuester.unlauncher/) | Freedom from your phone - a clean and simple Android launcher experience! | 2.1.1 | 2.0 MB | 5.0+ | MIT |
| [Wave Lines Live Wallpaper](https://f-droid.org/packages/de.markusfisch.android.wavelines/) | Wavy wallpaper | 1.13.7 | 1.3 MB | 5.0+ | MIT |
| [Your very own Sun](https://f-droid.org/packages/com.ghisguth.sun/) | Live wallpaper | 1.3 | 3.8 MB | 7.0+ | MIT |

## 16-System-Tools.zip: System tools

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [API Flow](https://f-droid.org/packages/io.github.jeffin_v.apiflow/) | A focused mobile workspace for testing HTTP APIs | 1.0.4 | 0.0 MB | 8.0+ | MIT |
| [Battery Tool](https://f-droid.org/packages/io.github.domi04151309.batterytool/) | Automatically stop apps running in the background. Free, no ads and open source. | 1.2.0 | 2.1 MB | 6.0+ | GPL-3.0-only |
| [BinEd](https://f-droid.org/packages/org.exbin.bined.editor.android/) | Editor for binary data (hex viewer/editor) | 0.2.12 | 2.8 MB | 4.0+ | Apache-2.0 |
| [Clipboard Cleaner](https://f-droid.org/packages/io.github.deweyreed.clipboardcleaner/) | Check and clean your clipboard | 1.8.1 | 1.1 MB | 4.1+ | MIT |
| [Contacts](https://f-droid.org/packages/net.stargw.contacts/) | Contacts Organised by Group | 4 | 1.7 MB | 6.0+ | Apache-2.0 |
| [CPU Info](https://f-droid.org/packages/com.kgurgul.cpuinfo/) | Information about device hardware and software | 6.7.0 | 2.8 MB | 7.0+ | Apache-2.0 |
| [DevSwitch](https://f-droid.org/packages/app.devswitch/) | Toggle developer options, USB and wireless debugging, with Quick Settings tiles | 1.4 | 2.2 MB | 8.0+ | GPL-3.0-or-later |
| [FakeStandby](https://f-droid.org/packages/android.jonas.fakestandby/) | Turn off your screen while keeping apps running | 1.4.0 | 1.8 MB | 6.0+ | GPL-3.0-or-later |
| [Intent Intercept](https://f-droid.org/packages/de.k3b.android.intentintercept/) | Dev tool to view inter-app communication | 4.1.0 | 1.3 MB | 4.1+ | Apache-2.0 |
| [Keep Screen On](https://f-droid.org/packages/com.elasticrock.keepscreenon/) | A screen timeout quick settings tile | 1.29.1 | 3.2 MB | 7.0+ | GPL-3.0-only |
| [Lock](https://f-droid.org/packages/name.seguri.android.lock/) | Lock the screen | 1.4.1 | 0.1 MB | 4.0+ | Apache-2.0 |
| [Micro REPL](https://f-droid.org/packages/micro.repl.ma7moud3ly/) | MicroPython IDE: live REPL, file explorer and code editor for your USB board | 4.1.0 | 3.3 MB | 7.0+ | MIT |
| [NFC Reader](https://f-droid.org/packages/com.github.muellerma.nfcreader/) | Read NFC tags | 1.1 | 2.2 MB | 5.0+ | Apache-2.0 |
| [Print](https://f-droid.org/packages/org.billthefarmer.print/) | Print utility | 1.08 | 0.1 MB | 5.0+ | GPL-3.0-only |
| [Simple Counter](https://f-droid.org/packages/org.quicksc0p3r.simplecounter/) | Keep track of things | 1.3 | 2.4 MB | 5.0+ | Apache-2.0 |
| [Tarnhelm](https://f-droid.org/packages/cn.ac.lz233.tarnhelm/) | The magic to clean sharing links up | 1.8.3 | 2.5 MB | 8.1+ | GPL-3.0-only |
| [Terminal Emulator](https://f-droid.org/packages/com.termoneplus/) | Turn your device into a computer terminal | 5.7.1/X | 5.7 MB | 4.1+ | Apache-2.0 |
| [TouchDroid](https://f-droid.org/packages/com.akshayaap.touchdroid/) | Use your Android Device as Touchpad. | 2.0.1 | 2.0 MB | 6.0+ | GPL-3.0-only |
| [Treble Info](https://f-droid.org/packages/tk.hack5.treblecheck/) | Helps you check Project Treble, A/B and Architecture for GSI installation | 5.1.1 | 1.4 MB | 5.1+ | GPL-3.0-or-later |
| [UML Class Editor](https://f-droid.org/packages/com.nathaniel.motus.umlclasseditor/) | Design your app using UML | 1.1 | 2.7 MB | 4.4+ | GPL-3.0-only |

## 17-Apps-Files-and-Battery.zip: Apps, files and battery

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [AppList](https://f-droid.org/packages/net.stargw.applist/) | A free simple app to list all Apps | 17 | 1.8 MB | 7.0+ | Apache-2.0 |
| [Batch Uninstaller](https://f-droid.org/packages/com.saha.batchuninstaller/) | Uninstall multiple applications at once | 1.0 | 2.6 MB | 4.1+ | GPL-3.0-only |
| [BatteryBot Pro](https://f-droid.org/packages/com.darshancomputing.BatteryIndicatorPro/) | Battery monitoring tool, "pro" version | 12.1.3-dev | 2.8 MB | 8.0+ | GPL-3.0-only |
| [Bubble Share](https://f-droid.org/packages/fr.s1m.share/) | Share files and clipboard to devices nearby you | 0.2.1 | 2.6 MB | 10+ | AGPL-3.0-only |
| [Chairlock](https://f-droid.org/packages/com.oF2pks.chairlock/) | Complete onboard _permissions explorer & summary. | 1.7-18 | 2.6 MB | 4.1+ | Apache-2.0 |
| [ClassyShark3xodus](https://f-droid.org/packages/com.oF2pks.classyshark3xodus/) | Checks apk(s) for known trackers (provided by Exodus) +other warnings and specs. | 2.0-34 | 2.6 MB | 5.0+ | Apache-2.0 |
| [Copy SMS Code](https://f-droid.org/packages/io.github.jd1378.otphelper/) | an open-source app that can detect and copy any code for you | 1.20.7 | 3.3 MB | 7.0+ | AGPL-3.0-only |
| [Decibel](https://f-droid.org/packages/com.rr.numio.decibel/) | Make your phone louder. Volume booster for speakers, videos and calls. No ads. | 1.0.0 | 1.0 MB | 8.0+ | GPL-3.0-only |
| [F-Droid Basic](https://f-droid.org/packages/org.fdroid.basic/) | The minimal client app for the app store that respects freedom and privacy | 2.0.3 | 9.0 MB | 7.0+ | GPL-3.0-or-later |
| [Flip 2 DND](https://f-droid.org/packages/dev.robin.flip_2_dnd/) | Toggle Do Not Disturb mode by flipping your phone face down | 12.1.2-free | 2.5 MB | 6.0+ | MIT |
| [Fossify File Manager](https://f-droid.org/packages/org.fossify.filemanager/) | Handy, lightweight, open-source file explorer with essential features. | 1.6.5 | 10.0 MB | 8.0+ | GPL-3.0-only |
| [Little File Explorer](https://f-droid.org/packages/com.martinmimigames.simplefileexplorer/) | Android 1.0+ mini simple file manager/explorer | 4.18 | 0.0 MB | 1.0+ | GPL-3.0-only |
| [Package Manager](https://f-droid.org/packages/com.smartpack.packagemanager/) | A powerful application to manage your apps! | v8.2 | 3.0 MB | 7.0+ | GPL-3.0-or-later |
| [Permissions Manager](https://f-droid.org/packages/open.com.permissionsmanager/) | Warns user about dangerous permissions given to installed apps | 8.0 | 2.4 MB | 6.0+ | GPL-3.0-only |
| [Quick Settings Sound Profile](https://f-droid.org/packages/com.curryplayer.quicksettingssoundprofile/) | Change your sound profile (ring, vibrate, mute) via a Quick Settings tile. | 2.1.0 | 1.4 MB | 7.0+ | GPL-3.0-only |
| [Sharing](https://f-droid.org/packages/com.ammar.sharing/) | Share files and apps via browser with a solution to apps with multiple APK files | v1.5.3 | 2.5 MB | 5.0+ | AGPL-3.0-only |
| [Sound Quick Settings](https://f-droid.org/packages/fr.smarquis.soundquicksettings/) | A simple Quick Settings Tile to control the sound volume. | 1.1.0 | 0.0 MB | 7.0+ | Apache-2.0 |
| [SuperFreezZ](https://f-droid.org/packages/superfreeze.tool.android/) | Entirely freeze all background activities of apps. | 1.1 | 2.5 MB | 4.0+ | GPL-3.0-or-later |
| [Volume Icon](https://f-droid.org/packages/org.koitharu.volumeicon/) | Tiny Android app that show a volume icon in the status bar | 1.4 | 0.1 MB | 7.0+ | GPL-3.0-or-later |
| [Wattz](https://f-droid.org/packages/dubrowgn.wattz/) | A real time battery power consumption and charging indicator in your status bar | 1.20 | 0.7 MB | 9+ | MIT |

## 18-Network-Tools.zip: Network tools

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [Average data usage widget](https://f-droid.org/packages/com.trianguloy.continuousDataUsage/) | Check your data usage and compare it with an indicator of the average usage. | 4.2.1 | 0.1 MB | 10+ | MIT |
| [Child Monitor](https://f-droid.org/packages/de.rochefort.childmonitor/) | Child Monitor allows two Android devices to act as a baby monitor. | 1.4 | 1.4 MB | 5.0+ | GPL-3.0-only |
| [FairSpeed](https://f-droid.org/packages/org.fairspeed.test/) | A lightweight, privacy-focused network performance monitor. | 1.1.0 | 3.0 MB | 7.0+ | AGPL-3.0-or-later |
| [Find my IP](https://f-droid.org/packages/com.maksimowiczm.findmyip/) | Monitor your IP addresses | 4.1.2 | 3.1 MB | 8.0+ | GPL-3.0-or-later |
| [Headphone indicator](https://f-droid.org/packages/de.cweiske.headphoneindicator/) | Shows a notification icon in the status bar when headphones are plugged in | 1.1.1 | 0.0 MB | 4.4+ | GPL-3.0-or-later |
| [JabraLibre](https://f-droid.org/packages/com.plum0.jabralibre/) | Offline ANC / HearThrough switcher and battery monitor for Jabra Elite 10 | 0.3.8 | 2.6 MB | 8.0+ | GPL-3.0-or-later |
| [Karma Firewall](https://f-droid.org/packages/net.stargw.fok/) | Karma Firewall blocks apps from accessing the Internet | 66 | 1.6 MB | 5.0+ | Apache-2.0 |
| [Miroir](https://f-droid.org/packages/com.miroir/) | Stream your Android screen to any browser on your Wi-Fi. No cloud, no accounts. | 2.4 | 1.6 MB | 6.0+ | MPL-2.0 |
| [NFC Quick Settings](https://f-droid.org/packages/au.id.colby.nfcquicksettings/) | View NFC status, and quickly access NFC settings, from the Quick Settings menu | 1.5.4-pre | 1.6 MB | 7.0+ | GPL-3.0-or-later |
| [Nightbell](https://f-droid.org/packages/me.river.nightbell/) | Uptime monitoring that runs on your phone. No server, no account. | 3.26.0 | 2.9 MB | 8.0+ | Apache-2.0 |
| [NodeLook](https://f-droid.org/packages/ir.ammari.nodelook/) | A general website checker for users facing internet restrictions. | 1.5.0 | 0.1 MB | 1.0+ | MIT |
| [OG Network Tools](https://f-droid.org/packages/xyz.pisoj.og.nettools/) | A modern network toolbox built to feel like original android apps. | 1.0.0 | 0.1 MB | 3.0+ | Apache-2.0 |
| [OUI Lookup and Database](https://f-droid.org/packages/org.alberto97.ouilookup/) | Find a device's manufacturer by its MAC address and browse OUIs assignments | 1.6.7 | 3.0 MB | 8.0+ | GPL-3.0-only |
| [Roaming Borders](https://f-droid.org/packages/com.sleistikow.roamingborders/) | Avoid unexpected roaming charges | 1.0.0 | 2.1 MB | 6.0+ | GPL-3.0-or-later |
| [Share 2 Archive Today](https://f-droid.org/packages/org.gnosco.share2archivetoday/) | Share a URL to Archive.today and Archive.Is | 6.1 | 0.7 MB | 6.0+ | GPL-3.0-or-later |
| [ShareAsQR](https://f-droid.org/packages/com.github.mikulash.shareasqr/) | A lightweight app for QR code generation from text or sharing from other apps. | 1.0.3 | 1.1 MB | 7.0+ | MIT |
| [SignalSense](https://f-droid.org/packages/com.signalsense.app/) | Know the instant your network switches between 5G, 4G, 3G, or 2G | 1.0.0 | 2.3 MB | 8.0+ | GPL-3.0-only |
| [Skysparkle DNS](https://f-droid.org/packages/cc.skysparkle.sparkledns/) | Encrypt DNS requests without routing all your traffic through a VPN. | 1.4.1 | 1.8 MB | 8.0+ | GPL-3.0-only |
| [SSTV Encoder](https://f-droid.org/packages/om.sstvencoder/) | Image encoder for Slow-Scan Television (SSTV) audio signals | 2.14 | 2.9 MB | 6.0+ | Apache-2.0 |
| [WiFiScanner](https://f-droid.org/packages/org.bitbatzen.wlanscanner/) | Analyse the WiFi networks in range. | 1.3.2 | 0.5 MB | 1.0+ | GPL-3.0-only |

## 19-Internet-and-Communication.zip: Internet and communication

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [BonjourBrowser](https://f-droid.org/packages/de.wellenvogel.bonjourbrowser/) | Browse Bonjour services for http | 1.15 | 2.2 MB | 4.4+ | MIT |
| [Buran](https://f-droid.org/packages/corewala.gemini.buran/) | Simple Gemini browser for Android | v1.12 | 2.1 MB | 5.0+ | GPL-3.0-only |
| [Call Blocker](https://f-droid.org/packages/com.callblocker/) | Block unwanted calls, spam and telemarketing | 0.3.6 | 3.2 MB | 9+ | GPL-3.0-only |
| [Contacts Import](https://f-droid.org/packages/net.stargw.contactsimport/) | Import your CSV contacts from a desktop client without any cloud syncing. | 37 | 2.1 MB | 4.0+ | Apache-2.0 |
| [Ethic QR Scanner](https://f-droid.org/packages/org.jpi59.ethicqrscanner/) | An offline QR and barcode scanner that never opens links automatically. | 1.0.3 | 1.2 MB | 7.0+ | GPL-3.0-or-later |
| [Fossify Contacts](https://f-droid.org/packages/org.fossify.contacts/) | Manage your contacts privately and efficiently with vCard support | 1.6.0 | 8.6 MB | 8.0+ | GPL-3.0-only |
| [Fossify Phone](https://f-droid.org/packages/org.fossify.phone/) | Unlock a secure, open-source calling experience with Fossify Phone | 1.11.1 | 9.2 MB | 8.0+ | GPL-3.0-only |
| [HN](https://f-droid.org/packages/com.manuelmaly.hn/) | Read and comment on tech news | 1.9.16 | 3.1 MB | 4.0+ | MIT |
| [K-9 Mail](https://f-droid.org/packages/com.fsck.k9/) | Full-featured email client | 26.0 | 11.2 MB | 7.0+ | Apache-2.0 |
| [Link Clear](https://f-droid.org/packages/app.linkclear/) | Strip tracking parameters from links. Offline, private, no permissions. | 1.0.3 | 1.3 MB | 8.0+ | GPL-3.0-only |
| [Link QR Wallet](https://f-droid.org/packages/com.cocode.linkqrwallet/) | Turn URLs into QR codes and save them in a searchable offline library | 1.0.11 | 2.4 MB | 7.0+ | MIT |
| [SD Contacts](https://f-droid.org/packages/cx.vmx.sdcontacts/) | Automatically store your contacts to your SD card | 1.0.0 | 1.6 MB | 8.0+ | Apache-2.0 |
| [Select Text to Search](https://f-droid.org/packages/me.zhanghai.android.textselectionwebsearch/) | Add a "Web search" action to the text selection toolbar | 1.1.3 | 0.1 MB | 6.0+ | GPL-3.0-or-later |
| [Simple Search](https://f-droid.org/packages/de.tobiasbielefeld.searchbar/) | Simple and customizable search bar | 2.7.0 | 2.8 MB | 5.0+ | GPL-3.0-or-later |
| [Smither](https://f-droid.org/packages/org.nuclearfog.smither/) | Lightweight Mastodon client | 3.7.1 | 2.9 MB | 5.0+ | GPL-3.0-or-later |
| [SmsReply](https://f-droid.org/packages/hu.kadatsoft.smsreply/) | Automatic SMS replies with customizable templates | 1.4 | 2.6 MB | 10+ | MIT |
| [Thor](https://f-droid.org/packages/threads.thor/) | The Thor app is a web browser with the focus on speed and usability. | 2.0.0 | 3.3 MB | 10+ | Apache-2.0 |
| [Untracker](https://f-droid.org/packages/me.zhanghai.android.untracker/) | Remove tracking information before sharing links | 1.0.8 | 3.4 MB | 5.0+ | Apache-2.0 |
| [URLSanitizer](https://f-droid.org/packages/moe.dic1911.urlsanitizer/) | A simple tool to get rid of all those annoying tracking GET query from URLs. | 3.0.4 | 2.3 MB | 6.0+ | GPL-3.0-only |
| [Webby Images Downloader](https://f-droid.org/packages/io.github.aiya000.webbyimagesdownloader/) | Pick images from a web page and download them all at once | 0.1.1 | 1.6 MB | 8.0+ | MIT |

## 20-Notes-and-Lists.zip: Notes and lists

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [Alarmetrics](https://f-droid.org/packages/co.adityarajput.alarmetrics/) | Track your snoozes | 2.6.0 | 2.8 MB | 10+ | GPL-3.0-only |
| [Another notes app](https://f-droid.org/packages/com.maltaisn.notes.sync/) | Another notes app, like there have been tens of thousands before. | 1.6.2 | 3.2 MB | 5.0+ | Apache-2.0 |
| [Bakers Percentage Calculator](https://f-droid.org/packages/com.pep1lo.bakerspercentagecalculator/) | Calculate baker's percentages and scale recipes with ease. | 1.6.1 | 2.0 MB | 7.0+ | Apache-2.0 |
| [Captains Log](https://f-droid.org/packages/com.frabon.captainslog/) | Your Personal Log for Navigating the Inner Cosmos | 1.0 | 2.0 MB | 8.0+ | MIT |
| [Do It](https://f-droid.org/packages/at.co.schwaerzler.maximilian.doit/) | A modern to-do app built with Jetpack Compose and Material Design 3. | 1.7 | 3.4 MB | 8.0+ | Apache-2.0 |
| [Fossify Notes Beta](https://f-droid.org/packages/org.fossify.notes/) | To do list widget with a notebook organizer, checklist, simple shopping list | 1.7.0 | 9.5 MB | 8.0+ | GPL-3.0-only |
| [LARGE TEXT](https://f-droid.org/packages/dev.safi.largetext/) | Quickly display large text | 1.1.2 | 3.2 MB | 8.0+ | GPL-3.0-or-later |
| [Markor](https://f-droid.org/packages/net.gsantner.markor/) | Text editor - Notes & ToDo. Lightweight. Markdown and todo.txt support. | 2026.10.0 | 11.8 MB | 5.0+ | Apache-2.0 |
| [MyFastingApp](https://f-droid.org/packages/org.myfastingapp.app/) | Fully offline fasting tracker with an Android widget | 1.0.1 | 1.6 MB | 8.0+ | GPL-3.0-only |
| [NotePad](https://f-droid.org/packages/com.xmission.trevin.android.notes/) | Make notes | 1.7.3 | 1.6 MB | 5.0+ | GPL-3.0-only |
| [Notepad](https://f-droid.org/packages/com.farmerbb.notepad/) | A simple, bare-bones, no-frills note taking app | 3.0.6 | 2.3 MB | 5.0+ | Apache-2.0 |
| [Open Markdown Notes OMN](https://f-droid.org/packages/net.basov.omn.fdroid/) | Notes taken application with Markdown, HTML, CSS and JavaScript support | 00.34.00 | 0.4 MB | 4.2+ | MIT |
| [p n](https://f-droid.org/packages/de.nproth.pin/) | Pin notes to the notification area. | 1.2.13 | 3.0 MB | 4.1+ | GPL-3.0-or-later |
| [PTO](https://f-droid.org/packages/de.ferreum.pto/) | Stay organized with one plaintext file per day. | 3.6.1 | 1.7 MB | 8.0+ | GPL-3.0-only |
| [Remindrop](https://f-droid.org/packages/com.shadowuro.remindrop/) | Share anything now and get reminded about it later. | 0.1.4 | 1.1 MB | 7.0+ | GPL-3.0-only |
| [Shopping List Calculator](https://f-droid.org/packages/io.github.buildsbyben.shoppinglistcalc/) | Plan your grocery trips, add up costs, and keep track of your budget. | 2.5 | 0.2 MB | 6.0+ | MIT |
| [Signboard](https://f-droid.org/packages/com.veszelovszki.signboard/) | Shows big full-screen text on your phone. No ads | 1.4 | 0.0 MB | 8.0+ | MIT |
| [traced it](https://f-droid.org/packages/app.traced_it/) | Quick notes with time & amounts | 1.7.1 | 1.8 MB | 7.1+ | GPL-3.0-or-later |
| [Txori](https://f-droid.org/packages/com.rama.txori/) | Privacy-first focus session app. | 2026.18 | 1.1 MB | 5.0+ | GPL-3.0-or-later |
| [Yahora](https://f-droid.org/packages/com.podxboq.yahora/) | One tap records that something happened. There is nothing else to fill in | 0.2.0 | 1.5 MB | 7.0+ | GPL-3.0-or-later |

## 21-Clock-Alarms-and-Calendar.zip: Clock, alarms and calendar

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [Birday](https://f-droid.org/packages/com.minar.birday/) | A simple yet useful birthday manager. Birday is free and ad-free! 🥳 | 5.0.0 | 7.2 MB | 8.0+ | MIT |
| [BoxingClock](https://f-droid.org/packages/com.antoinelabpixel.boxingclock/) | Interval timer for boxing training with audio cues and configurable rounds. | 1.0.4 | 1.7 MB | 7.0+ | MIT |
| [Compose Stopwatch](https://f-droid.org/packages/com.justdeax.composeStopwatch/) | Stopwatch in the Material You theme, designed for ease of use and best features | 1.9.1 | 1.5 MB | 8.0+ | Apache-2.0 |
| [CountAway](https://f-droid.org/packages/com.santiagorodriguez.countaway/) | Count days to or from dates with local home-screen widgets | 1.2.8 | 0.9 MB | 8.0+ | Apache-2.0 |
| [FallASleep](https://f-droid.org/packages/me.gloeckl.fallasleep/) | Lock the screen after a timer runs out. | 1.0 | 1.9 MB | 8.0+ | MIT |
| [Flash Alert Calls and SMS](https://f-droid.org/packages/fr.jnda.android.flashalert/) | Blink the terminal when receiving a call, SMS or an application notification | 3.0.3 | 2.6 MB | 7.0+ | GPL-3.0-only |
| [Fossify Clock Beta](https://f-droid.org/packages/org.fossify.clock/) | Handy, lightweight, open-source clock app with essential features. | 1.6.0 | 9.1 MB | 8.0+ | GPL-3.0-only |
| [GPA Whiz](https://f-droid.org/packages/com.deehem.gpawhiz/) | Offline academic tracker: GPA, CGPA, timetable, and scholarship deadlines | 1.2.2 | 2.3 MB | 7.0+ | GPL-3.0-only |
| [HRLY](https://f-droid.org/packages/com.ltrademark.hourly/) | A minimalist hourly chime. | 1.81 | 2.2 MB | 8.0+ | GPL-3.0-or-later |
| [Just 24 Hours](https://f-droid.org/packages/com.chancehorizon.just24hoursplus/) | A free and open source app that shows a large digital clock | 1.4.1 | 3.1 MB | 4.4+ | MIT |
| [Micro Timer](https://f-droid.org/packages/dubrowgn.microtimer/) | A tiny, microwave-inspired timer app for Android | 1.9 | 0.2 MB | 9+ | MIT |
| [NoNonsense Notes](https://f-droid.org/packages/com.nononsenseapps.notepad/) | A simple notepad and to-do app with an excellent navigation | 7.2.7 | 3.3 MB | 6.0+ | GPL-3.0-or-later |
| [OneTimeAlarm](https://f-droid.org/packages/pl.ascendit.onetimealarm/) | Alarm reminders which delete themselves automatically after firing. | 1.2 | 2.3 MB | 8.1+ | GPL-3.0-or-later |
| [Phone Sense](https://f-droid.org/packages/ca.mattmccormick.phone_sense/) | Understand your phone habits and make mindful choices about your time | 0.1.2 | 1.9 MB | 8.0+ | GPL-3.0-or-later |
| [PolyCal](https://f-droid.org/packages/com.gyorog.polycal/) | colorful, text-based calendar widget | 1.7 | 3.4 MB | 7.0+ | GPL-2.0-only |
| [RegEventos](https://f-droid.org/packages/es.aropero.regeventos/) | Quickly log actions and events with date and time | 1.4 | 2.3 MB | 7.1+ | Apache-2.0 |
| [Remind Me](https://f-droid.org/packages/com.vishnu.remindme/) | Set alarms for a specific date in the future (alarm, not a reminder!). | v1.4.2 | 1.6 MB | 8.0+ | GPL-3.0-or-later |
| [Screen Off Timer](https://f-droid.org/packages/com.inod.screenofftimer/) | Clean sleep timer to stop media and lock screen. | 1.3.9 | 1.5 MB | 7.0+ | Apache-2.0 |
| [Timer plus X](https://f-droid.org/packages/net.xisberto.timerpx/) | Create alarms for predefined time increments | 1.4.2 | 2.2 MB | 7.1+ | Apache-2.0 |
| [Warpclock](https://f-droid.org/packages/com.antonok.warpclock/) | Quick shortcut for setting alarms based on your preferred amount of sleep. | 1.2 | 2.6 MB | 4.0.3+ | GPL-3.0-only |

## 22-Music-and-Audio.zip: Music and audio

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [508.dev Soundboard](https://f-droid.org/packages/dev.co508.soundboard/) | Mix looping ambient sounds, each at its own volume. Offline, free, no ads. | 0.3.0 | 2.3 MB | 8.0+ | GPL-3.0-only |
| [Apollo](https://f-droid.org/packages/org.nuclearfog.apollo/) | Apollo Music Player | 1.7.9 | 1.9 MB | 5.0+ | GPL-3.0-or-later |
| [BabakPlayer](https://f-droid.org/packages/com.cocode.babakplayer/) | Plays shared media parts back in order, as one continuous playlist | 15 | 2.7 MB | 7.0+ | Apache-2.0 |
| [Com-Phone Story Maker](https://f-droid.org/packages/ac.robinson.mediaphone/) | Create, tell, share and enjoy multimedia digital stories | 1.8.2 | 2.2 MB | 4.0+ | LGPL-3.0-only |
| [DialogMusicPlayer](https://f-droid.org/packages/phone.vishnu.dialogmusicplayer/) | A simple and minimal music player dialog :) | v2.1.4 | 2.2 MB | 5.0+ | GPL-3.0-only |
| [Diatronome](https://f-droid.org/packages/org.kalinisa.diatronome/) | A tuner, a visual metronome and a synthesizer | 1.0.15 | 3.4 MB | 5.0+ | GPL-3.0-or-later |
| [drejo player](https://f-droid.org/packages/com.drejo.androidvideoplayer.fdroid/) | Tiny ad-free player with reliable next/previous across mp4 + mkv folders | 1.0.0-fdroid | 2.4 MB | 10+ | MIT |
| [Escapepod](https://f-droid.org/packages/org.y20k.escapepod/) | Escapepod is a simple and lightweight app for listening to podcasts. | 1.6.9 | 3.4 MB | 7.1+ | MIT |
| [Fossify Voice Recorder Beta](https://f-droid.org/packages/org.fossify.voicerecorder/) | Record anything with this Open-source and Ad-free recorder | 1.7.5 | 7.3 MB | 8.0+ | GPL-3.0-only |
| [HSTempo](https://f-droid.org/packages/hsware.neo/) | With this app, users can tap to music beats and obtain it's bpm. | 1.3.0 | 1.4 MB | 5.0+ | GPL-3.0-only |
| [Little Music Player](https://f-droid.org/packages/com.martinmimigames.littlemusicplayer/) | Android 1.0+ mini notification based audio player | 2.13 | 0.0 MB | 1.0+ | GPL-3.0-only |
| [LiveTempo](https://f-droid.org/packages/it.livetempo.app/) | Manage song playlists with BPM references for live performances | 1.1.4 | 3.2 MB | 6.0+ | MIT |
| [LRC Editor](https://f-droid.org/packages/com.cg.lrceditor/) | Create and edit lyric files with ease | 3.2.7 | 1.2 MB | 5.0+ | GPL-3.0-only |
| [Noise Timer](https://f-droid.org/packages/com.chmouel.noisetimer/) | Calming white, pink, and brown noise with a sleep timer | 1.0.2 | 1.4 MB | 8.0+ | MIT |
| [PlusPlay](https://f-droid.org/packages/com.plusplay.app/) | A minimal, lightweight Android video player app written in Kotlin | 1.0.70 | 1.0 MB | 5.0+ | MIT |
| [Recording Studio Lite](https://f-droid.org/packages/io.github.leonidius20.recorder.lite/) | Audio recorder | 0.2.1 | 3.2 MB | 5.0+ | GPL-3.0-only |
| [Simple Voice Tool for Trans](https://f-droid.org/packages/com.theforeveriris.simplevoicetool/) | Offline voice pitch, formant and voice-quality tracking for voice training | 0.11.3 | 3.1 MB | 6.0+ | MIT |
| [SoundAura](https://f-droid.org/packages/com.cliffracertech.soundaura/) | A background audio player for studying / working. | 1.6.4 | 3.2 MB | 7.0+ | Apache-2.0 |
| [Sublaky](https://f-droid.org/packages/org.sublaky.player/) | Local music player with a cassette design and audio spectrum | 1.2.0 | 3.3 MB | 8.0+ | MIT |
| [Tuner](https://f-droid.org/packages/org.billthefarmer.tuner/) | Musical instrument pitch tuning | 1.58 | 0.2 MB | 6.0+ | GPL-3.0-only |

## 23-Photos-Video-and-Drawing.zip: Photos, video and drawing

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [BeatBridge](https://f-droid.org/packages/com.beatbridge/) | Auto-play music when your Bluetooth car, headphones, or speakers connect. | 1.0.88 | 1.7 MB | 8.0+ | GPL-3.0-only |
| [Camera Folder](https://f-droid.org/packages/de.k3b.android.camerafolder/) | Allows all jpg apps to take a photo from the camera and process it. | 1.0.3 | 0.1 MB | 4.4+ | GPL-3.0-or-later |
| [Coloring Book](https://f-droid.org/packages/eu.quelltext.coloring/) | Coloring book - pictures from examples and photos | 1.1.8 | 3.4 MB | 4.0+ | GPL-3.0-or-later |
| [DrawAnywhere](https://f-droid.org/packages/com.shezik.drawanywhere/) | Floating canvas for drawing, annotating, and highlighting over other apps. | 2.3 | 2.4 MB | 8.0+ | AGPL-3.0-or-later |
| [Episodes](https://f-droid.org/packages/com.redcoracle.episodes/) | Keep track of which episodes you’ve watched of your favourite TV shows. | 0.16.1 | 2.5 MB | 5.0+ | GPL-3.0-or-later |
| [EXIF Remove](https://f-droid.org/packages/si.jakobkreft.exifremove/) | Remove or scramble photo metadata before sharing, with configurable templates | 1.4.0 | 1.8 MB | 8.0+ | GPL-3.0-or-later |
| [Husk](https://f-droid.org/packages/co.xplat.husk/) | Turn a spare Android phone into a remote camera and control rig | 1.4 | 0.1 MB | 8.0+ | GPL-3.0-or-later |
| [Imagepipe](https://f-droid.org/packages/de.kaffeemitkoffein.imagepipe/) | removes exif data and modifies images to reduce size before sharing. | 0.78 | 0.6 MB | 4.0+ | GPL-3.0-or-later |
| [InkOrb](https://f-droid.org/packages/com.wian.inkorb/) | Physical ball painting: layers, pigment mixing, export. | v509 · 2026-10-03 | 0.4 MB | 7.0+ | GPL-3.0-or-later |
| [LuxMeter](https://f-droid.org/packages/com.nsheremet.luxmeter/) | Meter light, plan film exposures and keep a photographic roll log | 1.0.6 | 2.5 MB | 7.0+ | Apache-2.0 |
| [Magnifica](https://f-droid.org/packages/com.jarsilio.android.magnifica/) | A magnificent magnifier | 1.4 | 2.9 MB | 7.0+ | GPL-3.0-only |
| [MediaDateFix](https://f-droid.org/packages/com.srkovnar.mediadatefix/) | Put your photos back in the correct order! | 1.2.1 | 3.3 MB | 8.0+ | AGPL-3.0-only |
| [NightLight light](https://f-droid.org/packages/com.gluege.nightlight/) | A simple night light. | 1.0.0 | 0.8 MB | 5.0+ | GPL-3.0-only |
| [ProjectM Android](https://f-droid.org/packages/nl.neerdael.projectm/) | MilkDrop music visuals for phones and tablets | 2.3.57 | 2.3 MB | 5.0+ | LGPL-2.1-only |
| [Quotes](https://f-droid.org/packages/phone.vishnu.quotes/) | Quotes Status Creator lets you share quotations as images on social media | v3.1.3 | 2.6 MB | 5.1+ | GPL-3.0-or-later |
| [RetroDrawing](https://f-droid.org/packages/com.github.msx80.retrodrawing/) | A simple drawing app with big pixels and fixed palette. | 0.0.4 | 1.4 MB | 8.0+ | Apache-2.0 |
| [Seenema](https://f-droid.org/packages/sitavi.seenema/) | Track and rate the films and series you have watched. No account, no ads. | 1.2.3 | 3.2 MB | 8.0+ | GPL-3.0-or-later |
| [Send Reduced](https://f-droid.org/packages/mobi.omegacentauri.SendReduced/) | Reduce image size | 0.28 | 0.1 MB | 4.0+ | Apache-2.0 |
| [Signal Generator](https://f-droid.org/packages/org.billthefarmer.siggen/) | Audio Signal Generator | 1.37 | 0.1 MB | 6.0+ | GPL-3.0-only |
| [VES](https://f-droid.org/packages/com.vincentengelsoftware.vesandroidimagecompare/) | Compare photos by side-by-side, overlay, slider, transparent, differences, zoom | 2.3.6 | 1.9 MB | 9+ | GPL-3.0-only |

## 24-Launchers.zip: Launchers

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [Blue Line Console](https://f-droid.org/packages/net.nhiroki.bluelineconsole/) | Keyboard based launcher | 1.2.26 | 1.2 MB | 6.0+ | Apache-2.0 |
| [Clauncher](https://f-droid.org/packages/app.clauncher/) | Yet Another Olauncher Fork, But With All Apps Hidden | v5.3.0 | 2.1 MB | 7.0+ | GPL-3.0-only |
| [Discreet Launcher](https://f-droid.org/packages/com.vincent_falzon.discreetlauncher/) | Enjoy a clean home screen while accessing everything in an instant | v7.8.4 | 1.4 MB | 5.0+ | GPL-3.0-only |
| [Fokus Launcher](https://f-droid.org/packages/io.github.luantak.fokuslauncher/) | Minimal launcher with clock, weather, fast app search, and gesture navigation. | 1.9.9 | 4.2 MB | 8.0+ | GPL-3.0-only |
| [folder launcher](https://f-droid.org/packages/me.robbyblue.mylauncher/) | A file structure inspired launcher | 0.3.6hotfix | 2.3 MB | 7.0+ | MIT |
| [Fossify Launcher Beta](https://f-droid.org/packages/org.fossify.home/) | Customize your home screen with a fast, ad-free, open-source launcher | 1.10.0 | 5.2 MB | 8.0+ | GPL-3.0-only |
| [Hex Launcher](https://f-droid.org/packages/com.mrmannwood.hexlauncher/) | A minimalist launcher that puts your apps under your thumb | 1.4.12 | 2.0 MB | 8.0+ | Apache-2.0 |
| [HomeTiles](https://f-droid.org/packages/dev.kicker.hometiles/) | Big, calm home screen with phone and messages built in | 0.1.21 | 2.1 MB | 8.0+ | GPL-3.0-or-later |
| [Ion Launcher](https://f-droid.org/packages/one.zagura.IonLauncher/) | A beautiful, functional and customizable launcher | y25-v3 | 1.6 MB | 5.0+ | GPL-3.0-or-later |
| [LaunchTime Homescreen](https://f-droid.org/packages/com.quaap.launchtime/) | An easy and customizable categorizing homescreen/launcher | 0.8.6 | 3.9 MB | 9+ | GPL-3.0-or-later |
| [Murine Launcher](https://f-droid.org/packages/app.murinelauncher/) | A modern, lightweight Launcher3 fork for an enhanced stock++ Android experience. | 1.3.0 | 4.6 MB | 8.0+ | Apache-2.0 |
| [NeatLauncher](https://f-droid.org/packages/de.theiling.neatlauncher/) | A neat and convenient launcher without icons. | 2.1 | 2.4 MB | 7.0+ | BSD-2-Clause |
| [Olauncher](https://f-droid.org/packages/app.olauncher/) | Minimal launcher app with daily new wallpaper | v6.10.27 | 2.5 MB | 7.0+ | GPL-3.0-only |
| [PaperLaunch](https://f-droid.org/packages/de.devmil.paperlaunch/) | Side launcher in material design that launches apps with one gesture | 2.1.1 | 3.3 MB | 5.0+ | Apache-2.0 |
| [Quedalle](https://f-droid.org/packages/dev.mlg.quedalle/) | Quedalle in ads, tracking, accounts. Just a tile launcher. | 3.0.1 | 1.8 MB | 8.0+ | GPL-3.0-only |
| [Scratchpad Launcher](https://f-droid.org/packages/app.scratchpad.launcher/) | A minimal launcher with an always-visible scratchpad. Zero ads. | 2026.12.0 | 3.2 MB | 7.0+ | GPL-3.0-only |
| [Slate](https://f-droid.org/packages/com.slate.launcher/) | Minimal text-only Android home screen. No icons. No analytics. Zero network. | 1.6 | 2.8 MB | 8.0+ | MIT |
| [TinyBit Launcher](https://f-droid.org/packages/rocks.tbog.tblauncher/) | Small memory footprint, icon pack support, color and behaviour customizable | 7.5 | 3.8 MB | 4.4+ | GPL-3.0-only |
| [UnlicenseLauncher](https://f-droid.org/packages/unlicense.launcher/) | Simple and secure FOSS launcher with fully FREE🐍 license | 5.0 | 0.1 MB | 10+ | Unlicense |
| [YAM Launcher](https://f-droid.org/packages/eu.ottop.yamlauncher/) | YAM (Yet Another Minimalist) Launcher is a minimalist, open, customisable and te | 2.3 | 2.9 MB | 7.0+ | MIT |

## 25-Wallpapers-and-Keyboards.zip: Wallpapers and keyboards

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [APODroid](https://f-droid.org/packages/io.github.buerlino.apodroid/) | Sets NASA's pictures of the day as your wallpaper, on its own | 1.0.1 | 2.3 MB | 10+ | GPL-3.0-only |
| [BroadBoard](https://f-droid.org/packages/com.galagidae.broadboard/) | Large, high-contrast on-screen keyboard designed for low vision users | 2.2 | 4.1 MB | 8.0+ | GPL-3.0-or-later |
| [Code Rain Wallpaper](https://f-droid.org/packages/one.zagura.CodeRainWall/) | A live wallpaper inspired by the matrix falling code effect | y24-v2 | 1.3 MB | 5.0+ | GPL-3.0-or-later |
| [Dark Mode Live Wallpaper](https://f-droid.org/packages/com.github.cvzi.darkmodewallpaper/) | Live wallpaper that respects dark theme mode | 1.9.3 | 2.7 MB | 10+ | GPL-3.0-or-later |
| [Ghost Rain](https://f-droid.org/packages/org.ghostrain/) | Digital-rain live wallpaper with a configurable system HUD | 3.1 | 0.1 MB | 8.0+ | GPL-3.0-or-later |
| [kboard](https://f-droid.org/packages/com.adgad.kboard/) | Keyboard with customisable one-click responses and powerful automation commands. | 5.0.1 | 1.3 MB | 4.4+ | GPL-3.0-only |
| [Keyboard Switcher](https://f-droid.org/packages/com.kunzisoft.keyboard.switcher/) | Easily switch between virtual keyboards. | 4.2 | 5.8 MB | 4.4+ | GPL-3.0-or-later |
| [KeyTab](https://f-droid.org/packages/com.piotv.keytab/) | Keyboard (IME) with tabbed file manager, offline word prediction and TAB key. | 0.27 | 4.2 MB | 7.0+ | MIT |
| [Modern T9](https://f-droid.org/packages/io.github.jcastell7.modernt9/) | Predictive T9 keyboard with no network access and no telemetry | 1.1.0 | 3.8 MB | 8.0+ | GPL-3.0-or-later |
| [Mondstern Acrylic Icons](https://f-droid.org/packages/de.moooon.acrylicons/) | Mondstern's acrylic art as an Android icon pack | 21.0 | 4.3 MB | 5.0+ | CC0-1.0 |
| [Muzei](https://f-droid.org/packages/net.nurik.roman.muzei/) | Live wallpaper of famous art | 3.7.1 | 5.6 MB | 7.0+ | Apache-2.0 |
| [Nebula HDR screensaver](https://f-droid.org/packages/com.jordanadema.nebula/) | GPU-accelerated HDR nebula fly-through screensaver | 4.12.0 | 0.2 MB | 5.0+ | GPL-3.0-only |
| [Particles Live Wallpaper](https://f-droid.org/packages/com.reminimalism.particleslivewallpaper/) | A live wallpaper that renders floating particles | 2.1 | 1.4 MB | 7.0+ | GPL-3.0-only |
| [Peristyle](https://f-droid.org/packages/app.simple.peri/) | Simple wallpaper manager app with Auto Wallpaper and Multi Folder support. | v9.8.7 | 4.4 MB | 7.0+ | Apache-2.0 |
| [Slideshow Wallpaper](https://f-droid.org/packages/io.github.doubi88.slideshowwallpaper/) | A Live Wallpaper showing a slideshow of user-selected images | 1.2.5 | 5.1 MB | 5.0+ | GPL-3.0-only |
| [Video Live Wallpaper](https://f-droid.org/packages/io.github.codeg0blin.videowallpaper/) | Set a video or animated GIF as a looping live wallpaper | 1.3.0 | 5.0 MB | 8.0+ | Apache-2.0 |
| [Wall You](https://f-droid.org/packages/com.bnyro.wallpaper/) | Privacy focused wallpaper app built with MD3 | 17.1 | 4.1 MB | 7.0+ | GPL-3.0-only |
| [WallApp](https://f-droid.org/packages/com.debojit.wallapp/) | Clean & minimal wallpaper app without any ads and paywall. | 1.1.3 | 1.5 MB | 5.0+ | GPL-3.0-or-later |
| [WallpaperExport](https://f-droid.org/packages/com.github.cvzi.wallpaperexport/) | Export the current and the default wallpaper | 1.1.5 | 2.4 MB | 9+ | GPL-3.0-or-later |
| [Zades wallpaper](https://f-droid.org/packages/net.viggers.zade.wallpaper/) | Draw on your home screen with coloured shapes | 15.9 | 2.0 MB | 8.1+ | AGPL-3.0-or-later |

## 26-More-Games.zip: More games

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [12345](https://f-droid.org/packages/eu.quelltext.counting/) | Learn counting in different languages with pictures | 1.3 | 2.4 MB | 1.0+ | AGPL-3.0-or-later |
| [Accelerrace](https://f-droid.org/packages/org.asafonov.accelerace/) | Simple HTML5 racing game made just for fun. | 0.12 | 0.9 MB | 10+ | MIT |
| [Battleship Game Privacy Friendly](https://f-droid.org/packages/org.secuso.privacyfriendlybattleship/) | (SECUSO) Play the battleship game on your smartphone without ads or permissions. | 2.0.0 | 5.8 MB | 4.2+ | GPL-3.0-or-later |
| [BlockBuster](https://f-droid.org/packages/org.asafonov.blockbuster/) | Simple HTML5 arkanoid-type game | 1.6 | 0.2 MB | 10+ | MIT |
| [Checkers Privacy Friendly](https://f-droid.org/packages/org.secuso.privacyfriendlydame/) | (SECUSO) Strategy board game for 2 players. Play against an AI or each other! | 1.3.4 | 6.5 MB | 5.0+ | GPL-3.0-or-later |
| [Dodge](https://f-droid.org/packages/com.dozingcatsoftware.dodge/) | Guide a ball to safety avoiding swarms of enemies. | 1.5.1 | 0.1 MB | 1.6+ | GPL-3.0-only |
| [DotsnBoxes](https://f-droid.org/packages/de.stefan_oltmann.kaesekaestchen/) | Classic puzzle game | 0.7.7 | 2.1 MB | 4.1+ | GPL-3.0-only |
| [Freebloks](https://f-droid.org/packages/de.saschahlusiak.freebloks/) | Strategy board game similar to the famous board game Blokus | 1.8.7 | 5.8 MB | 8.0+ | GPL-2.0-only |
| [Go To Sleep](https://f-droid.org/packages/com.kaeruct.gotosleep/) | Count sheep until you fall asleep! | 1.4 | 1.9 MB | ?+ | GPL-3.0-only |
| [krassesSpiel](https://f-droid.org/packages/com.autismprime.krassesSpiel/) | A little Game where you shoot bullets at squares | 1.1.4 | 3.2 MB | 4.1+ | AFL-1.1 |
| [Learning Memory](https://f-droid.org/packages/eu.quelltext.memory/) | Play memory and solve different challenges: Numbers, Letters & more | 1.7 | 3.0 MB | 1.0+ | AGPL-3.0-or-later |
| [Ludo Privacy Friendly](https://f-droid.org/packages/org.secuso.privacyfriendlyludo/) | (SECUSO) Boardgame for 4 up to 6 players (persons or computer opponents) | 2.3.3 | 7.6 MB | 4.2+ | GPL-3.0-or-later |
| [Mancala](https://f-droid.org/packages/com.willie.mancala/) | Mancala Game | 1.2 | 2.2 MB | 5.0+ | AGPL-3.0-only |
| [Minesweeper Privacy Friendly](https://f-droid.org/packages/org.secuso.privacyfriendlyminesweeper/) | (SECUSO) Privacy friendly Minesweeper without ads or permissions | 1.2.3 | 6.2 MB | 5.0+ | GPL-3.0-or-later |
| [PipePanic](https://f-droid.org/packages/org.olgsoft.apipepanic/) | A plumbers favorite game | 0.21 | 0.5 MB | 4.0+ | MIT |
| [Retro Stack](https://f-droid.org/packages/ro.hume.cosmin.retrostack/) | Build a tower with a moving set of bricks | 0.2.6 | 2.0 MB | 4.0+ | GPL-3.0-or-later |
| [Solitaire Privacy Friendly](https://f-droid.org/packages/org.secuso.privacyfriendlysolitaire/) | (SECUSO) Privacy Friendly Solitiare is a Klondike Solitaire Game. | 1.1 | 5.8 MB | 5.0+ | GPL-3.0-or-later |
| [Sudoku Privacy Friendly](https://f-droid.org/packages/org.secuso.privacyfriendlysudoku/) | (SECUSO) Privacy Friendly Sudoku without permissions or advertising | 3.2.6 | 5.2 MB | 4.2+ | GPL-3.0-only |
| [SudoQ](https://f-droid.org/packages/de.sudoq/) | Play many sudoku types, with many assistances, all offline. | 3.3.3 | 3.0 MB | 5.0+ | GPL-3.0-or-later |
| [ToberQuizz](https://f-droid.org/packages/com.robertmengual.toberquizz/) | Challenges that will put your imagination in check. | 1.3.1 | 2.7 MB | 5.0+ | GPL-3.0-only |

## 27-Calculators-and-Everyday-Tools.zip: Calculators and everyday tools

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [Bitcoin Ticker plus Widget](https://f-droid.org/packages/dev.steamy.bitcointicker/) | Ad-free Bitcoin home-screen widget: EUR/USD price, 24h change and charts | 2.7.1 | 0.4 MB | 8.0+ | MIT |
| [Bitcoin Wallet](https://f-droid.org/packages/de.schildbach.wallet/) | Your own Bitcoins, in your own pocket! | 11.03 | 3.2 MB | 9+ | GPL-3.0-only |
| [Blitz](https://f-droid.org/packages/net.leodesouza.blitz/) | A minimalist Fischer chess clock for Android. | 2.1.0 | 0.8 MB | 7.0+ | Apache-2.0 |
| [Calculator Notification](https://f-droid.org/packages/com.tananaev.calculator/) | Move your Calculator into the notification drawer | 1.10 | 1.4 MB | 4.1+ | Apache-2.0 |
| [Calculator You](https://f-droid.org/packages/com.marktka.calculatorYou/) | Calculator You is a beautiful calculator for solving simple tasks. | 3.1.2 | 3.2 MB | 8.1+ | GPL-3.0-only |
| [DayCalcy](https://f-droid.org/packages/com.daycalculator.dynamic.app/) | Fully offline date calculator with reminders and to-dos. | 3.44.4 | 2.0 MB | 7.0+ | GPL-3.0-only |
| [Expression Evaluator](https://f-droid.org/packages/dudeofx.eval/) | A simple math expression evaluator. | 1.2 | 0.0 MB | 8.1+ | PublicDomain |
| [Ghest](https://f-droid.org/packages/dev.margani.ghest/) | Track loans and fixed payments: where you are and when they end, fully offline | 1.0.10 | 1.1 MB | 7.0+ | GPL-3.0-only |
| [Gruzzolo](https://f-droid.org/packages/io.github.cinocinorob.gruzzolo/) | Gamified savings: a regular goal, medals and spending read from statements | 1.0.2 | 0.7 MB | 8.0+ | GPL-3.0-or-later |
| [Material Flashlight](https://f-droid.org/packages/co.garmax.materialflashlight/) | Flashlight with some cool features | 2.8 | 2.0 MB | 4.1+ | Apache-2.0 |
| [Monly](https://f-droid.org/packages/org.asafonov.monly/) | Monly is an awesome budget planner | 2.15 | 0.3 MB | 10+ | MIT |
| [NerdCalci](https://f-droid.org/packages/com.vishaltelangre.nerdcalci/) | Calculator for nerds with variables, syntax highlighting, and file sessions | 4.9.8 | 2.2 MB | 6.0+ | GPL-3.0-or-later |
| [Numio Calculator](https://f-droid.org/packages/com.rr.numio/) | A clean, open-source calculator with live results and unit conversion | 1.1.0 | 1.5 MB | 7.0+ | GPL-3.0-only |
| [QR Scanner PFA](https://f-droid.org/packages/com.secuso.privacyFriendlyCodeScanner/) | (SECUSO) Privacy Friendly QR-Scanner with minimal permissions | 4.6.19 | 7.3 MB | 4.2+ | GPL-3.0-only |
| [RapidSplit](https://f-droid.org/packages/app.rapidsplit/) | Split trip costs fairly, leg by leg – not one flat share. Offline, no account. | 4.2.3 | 1.2 MB | 5.0+ | GPL-3.0-only |
| [RPG NPC Generator](https://f-droid.org/packages/me.kerooker.rpgcharactergenerator/) | Generate random D&D-style NPCs for your tabletop RPG sessions. | 5.12.0 | 2.5 MB | 8.0+ | AGPL-3.0-or-later |
| [Simple Calculator](https://f-droid.org/packages/hpl.apps.android.math/) | A simple all-in-one calculator and unit converter for Android | 1.0.2 | 2.2 MB | 7.0+ | GPL-3.0-or-later |
| [Six Shooter](https://f-droid.org/packages/dk.dustytales.sixshooter/) | Western revolver drum spinner — pick a winner among up to six players | 1.2 | 0.3 MB | 8.0+ | MIT |
| [SplitSmart](https://f-droid.org/packages/com.splitsmart/) | Offline expense splitting with fair shares and fewest-transfer settlements | 1.0.4 | 3.2 MB | 8.0+ | Apache-2.0 |
| [TripleCamel](https://f-droid.org/packages/com.ebaschiera.triplecamel/) | Check price history of Amazon products | 1.0.16 | 2.8 MB | 4.0+ | GPL-3.0-only |

## 28-Science-and-Learning.zip: Science and learning

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [Aftergleam](https://f-droid.org/packages/si.jakobkreft.aftergleam/) | A private reader for new research papers, ranked on your phone. | 1.8.1 | 2.1 MB | 8.0+ | GPL-3.0-or-later |
| [Baby Name](https://f-droid.org/packages/fr.hnit.babyname/) | Search for baby names in a collection +10000 names organized by genre and origin | 2.0.5 | 5.9 MB | 5.0+ | GPL-3.0-or-later |
| [FastTrack](https://f-droid.org/packages/com.darkrockstudios.apps.fasttrack/) | Track what your body is doing while fasting | 5.1.1 | 4.6 MB | 8.0+ | MIT |
| [FlashCards](https://f-droid.org/packages/com.quchen.flashcard/) | Make cards with csv files as input to memorize things | v1.7.1 | 5.0 MB | 5.0+ | MIT |
| [ForgetMeNot](https://f-droid.org/packages/com.odnovolov.forgetmenot/) | A flashcard app that won't let you forget anything. | 1.9.0 | 5.2 MB | 5.0+ | GPL-3.0-only |
| [Fractals by Girino FOSS](https://f-droid.org/packages/org.girino.frac.android.foss/) | Explore Mandelbrot and related fractals offline | 1.2.0 | 5.2 MB | 5.0+ | BSD-2-Clause |
| [Kanji draw](https://f-droid.org/packages/ch.seto.kanjirecog/) | A simple drawn kanji character recognition application | 2.1 | 1.8 MB | 4.0+ | GPL-3.0-only |
| [Look4Sat](https://f-droid.org/packages/com.rtbishop.look4sat/) | Satellite tracker and pass predictor for Android | 4.4.9 | 8.0 MB | 7.0+ | GPL-3.0-or-later |
| [MarkReader](https://f-droid.org/packages/com.markreader/) | Document reader for Markdown, code and text files. Offline, with an editor. | 1.2.0 | 5.5 MB | 7.0+ | GPL-3.0-only |
| [Mnemosyne](https://f-droid.org/packages/com.zarathustra.mnemosyne/) | A memorization app designed for lists as opposed to traditional flashcards | 1.2.3 | 6.0 MB | 4.4+ | GPL-3.0-only |
| [Nani](https://f-droid.org/packages/eu.lepiller.nani/) | Offline Japanese dictionary | 0.5.2 | 5.2 MB | 4.0.3+ | GPL-3.0-or-later |
| [Ohms Now](https://f-droid.org/packages/com.ktprograms.ohmsnow/) | Helps you decode resistor colour bands | v0.2.1-beta | 2.1 MB | 4.1+ | GPL-3.0-or-later |
| [Particle Physics Simulator](https://f-droid.org/packages/com.tss.android/) | Particle Physics Simulator offers a physics sandbox with n-body capabilities whe | 3.8.2 | 0.3 MB | 10+ | GPL-2.0-only |
| [Pepper and Carrot Reader](https://f-droid.org/packages/nightlock.peppercarrot/) | A multi-language reader for CC-BY licensed Pepper & Carrot Webcomic | 1.4 | 5.6 MB | 5.0+ | GPL-3.0-or-later |
| [Planisphere](https://f-droid.org/packages/org.tengel.planisphere/) | A simple star chart that shows stars, constellations and planets. | 1.13.1 | 6.1 MB | 5.0+ | GPL-3.0-or-later |
| [Qonvert](https://f-droid.org/packages/org.tessoft.qonvert/) | Converting rational numbers between different bases and representations | 1.8.0 | 5.3 MB | 4.1+ | GPL-3.0-only |
| [RevisaCiclo](https://f-droid.org/packages/br.com.revisaciclo/) | Offline spaced repetition with study projects and statistics | 0.1.7 | 2.2 MB | 8.0+ | GPL-3.0-or-later |
| [Timetable](https://f-droid.org/packages/com.asdoi.timetable/) | An App for students to save their timetable, homework, notes and exams. | 1.7 | 4.2 MB | 5.0+ | GPL-3.0-or-later |
| [Urn](https://f-droid.org/packages/com.illiouchine.jm/) | Offline polls to decide and vote using Majority Judgment | 1.7.0 | 2.8 MB | 8.1+ | GPL-3.0-or-later |
| [VocableTrainer](https://f-droid.org/packages/vocabletrainer.heinecke.aron.vocabletrainer/) | Flashcard like memorization app to learn and remember words or vocables of forei | 0.8.2 | 2.7 MB | 5.1+ | Apache-2.0 |

## 29-Health-Sport-and-Outdoors.zip: Health, sport and outdoors

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [AutoScroller](https://f-droid.org/packages/com.freelanzer.autoscroller/) | Auto-scroll videos with digital wellbeing | 0.1.1 | 1.9 MB | 8.0+ | Apache-2.0 |
| [Cycluna](https://f-droid.org/packages/net.quietflare.cycluna/) | Your cycle and the moon, tracked privately on your phone. | 1.1 | 2.5 MB | 8.0+ | MIT |
| [Datum](https://f-droid.org/packages/org.freemaps.datum/) | Offline topo, satellite and public land maps. No account, no ads, no tracking. | 1.6.11 | 3.0 MB | 5.1+ | MIT |
| [DeepWave](https://f-droid.org/packages/de.binauralbeats.app.foss/) | Binaural beats & isochronic tones for sleep, focus and relaxation | 1.5.1 | 2.2 MB | 8.0+ | GPL-3.0-only |
| [Focus Launcher](https://f-droid.org/packages/com.focus.launcher/) | A text-only, black and white launcher with app timers and a weekly review | 1.1.78 | 1.4 MB | 8.0+ | GPL-3.0-or-later |
| [GetBack GPS](https://f-droid.org/packages/com.github.ruleant.getback_gps/) | Find your way back to a previously visited location using GPS coordinates. | 0.8 | 0.7 MB | 4.0+ | GPL-3.0-or-later |
| [Health Disconnect](https://f-droid.org/packages/com.monkopedia.healthdisconnect/) | View your Health Connect data in charts and widgets. Offline. Private. No ads. | 1.2.4 | 2.3 MB | 8.0+ | Apache-2.0 |
| [Location Share](https://f-droid.org/packages/ca.cmetcalfe.locationshare/) | Share your current location | 1.4.2 | 1.2 MB | 4.0+ | GPL-3.0-only |
| [Lplanner](https://f-droid.org/packages/com.landerlab.lplanner.fdroid/) | Mixed-gas decompression planner: ZHL-16C, VVAL-79 and VPM-B. Works offline. | 1.9.0 | 1.6 MB | 8.0+ | GPL-3.0-only |
| [Mapple](https://f-droid.org/packages/com.pluscubed.am2geo.foss/) | Open Apple Maps links in your default maps app | 1.0.3 | 3.0 MB | 9+ | GPL-3.0-only |
| [MinimalSF](https://f-droid.org/packages/io.github.dhiraj_j_s.minimalsf/) | Minimal launcher built for speed: type one letter, your app is already open. | 1.3.4 | 0.9 MB | 8.0+ | MIT |
| [OSMTracker](https://f-droid.org/packages/net.osmtracker/) | GPS Track Recorder | 2026.11 | 8.0 MB | 7.1+ | GPL-3.0-only |
| [RunnerUp](https://f-droid.org/packages/org.runnerup.free/) | RunnerUp - an open source GPS tracker with advanced workout and audio cues. | 2.11.0.1 | 8.4 MB | 6.0+ | GPL-3.0-only |
| [Show Articles in Map](https://f-droid.org/packages/de.k3b.android.geo2articlesmap/) | Show articles from Wikipedia near a given location in an interactive map. | v1.6 | 0.2 MB | 4.4+ | GPL-3.0-or-later |
| [StarGW Weight](https://f-droid.org/packages/net.stargw.fat/) | A free simple app to record your weight | 15 | 1.7 MB | 5.0+ | Apache-2.0 |
| [Trail Sense](https://f-droid.org/packages/com.kylecorry.trail_sense/) | Use your phone's sensors to assist with wilderness treks | 8.3.1 | 13.6 MB | 7.0+ | MIT |
| [Tranquil Stopwatch](https://f-droid.org/packages/tibarj.tranquilstopwatch/) | Stopwatch with current time display for long, non-interactive sessions. | 1.12.1 | 2.5 MB | 8.1+ | GPL-3.0-only |
| [ViBRo Navigator](https://f-droid.org/packages/vibro.navigator.foss/) | Offline GPS navigation with vibration guidance and BRouter routes | 1.0.2 | 1.7 MB | 6.0+ | MIT |
| [Weather](https://f-droid.org/packages/org.asafonov.weather/) | Another weather app | 1.4 | 3.0 MB | 10+ | MIT |
| [Weather Forecast](https://f-droid.org/packages/uk.org.boddie.android.weatherforecast/) | This application downloads and displays weather forecasts available from the api | 1.7.3 | 2.5 MB | 10+ | GPL-3.0-or-later |

## 30-Security-and-Privacy.zip: More security and privacy

| App | What it does | Version | Size | Needs Android | License |
|---|---|---|---|---|---|
| [Advanced PassGen](https://f-droid.org/packages/com.codedead.advancedpassgen/) | Generate passwords with ease. | 1.1.0 | 2.9 MB | 10+ | GPL-3.0-only |
| [Clockwork](https://f-droid.org/packages/io.github.keco216.clockwork/) | Offline 2FA authenticator: TOTP codes, no network permission, no accounts. | 2.0.1 | 3.3 MB | 8.0+ | MIT |
| [Droynis](https://f-droid.org/packages/io.github.capitan0n.droynis/) | Read-only security and privacy audit for your phone | 1.4.0 | 2.1 MB | 8.0+ | GPL-3.0-or-later |
| [FreeOTP plus](https://f-droid.org/packages/org.liberty.android.freeotpplus/) | Two-factor authenticator (2FA) with one-time password protocols (OTP) | 3.8 | 5.4 MB | 7.0+ | Apache-2.0 |
| [GPG Key Manager](https://f-droid.org/packages/com.gpgapp/) | GPG Tool for Android | 2.0.0 | 4.2 MB | 8.0+ | MIT |
| [IYPS](https://f-droid.org/packages/com.iyps/) | Evaluate passwords, predict crack times, and get tips for stronger passwords. | 1.6.1 | 4.6 MB | 8.0+ | GPL-3.0-only |
| [Mauth](https://f-droid.org/packages/com.xinto.mauth/) | A Beautiful Two-factor Authentication app. | 0.11.0 | 4.8 MB | 6.0+ | GPL-3.0-or-later |
| [MetaPurge](https://f-droid.org/packages/com.metapurge.app/) | Locally strip sensitive EXIF/metadata from your photos. | 1.0 | 1.4 MB | 7.0+ | GPL-3.0-or-later |
| [Nearby Glasses](https://f-droid.org/packages/ch.pocketpc.nearbyglasses/) | Smart Glasses are often hard to spot. This app scans for their Bluetooth ID. | 1.0.12 | 1.6 MB | 8.0+ | AGPL-3.0-only |
| [Neruppu](https://f-droid.org/packages/org.havenapp.neruppu/) | Offline-first physical security monitoring using device sensors | 26.28 | 4.7 MB | 8.0+ | GPL-3.0-or-later |
| [PilferShush Jammer](https://f-droid.org/packages/cityfreqs.com.pilfershushjammer/) | Block unwanted use of onboard microphone | 4.6.2 | 3.7 MB | 5.0+ | Apache-2.0 |
| [PIN Mnemonic Privacy Friendly](https://f-droid.org/packages/org.secuso.privacyfriendlypin/) | Helps you to memorize PIN codes | 2.0.6 | 4.9 MB | 4.2+ | GPL-3.0-or-later |
| [PixelKnot](https://f-droid.org/packages/info.guardianproject.pixelknot/) | Have a secret that you want to share? Why not hide it in a picture? | 1.0.2.1 | 3.0 MB | 5.0+ | GPL-3.0-only |
| [Port Authority](https://f-droid.org/packages/com.aaronjwood.portauthority/) | Port scanner | 2.4.5 | 1.2 MB | 4.4+ | GPL-3.0-only |
| [Privamatic](https://f-droid.org/packages/com.techtrest.privamatic/) | Your phone's privacy, scored 0–100. 50 checks, no internet permission. | 1.5.3 | 3.4 MB | 8.0+ | GPL-3.0-only |
| [SOS Alerter](https://f-droid.org/packages/org.sosalerter.app/) | Privacy-focused emergency app with SMS location tracking and silent recording. | 1.1.1 | 5.0 MB | 8.0+ | GPL-3.0-or-later |
| [Sweep](https://f-droid.org/packages/io.github.munzzyy.sweep/) | Plain-language stalkerware checkup. On-device, nothing stored or sent | 0.11.2 | 1.0 MB | 9+ | GPL-3.0-or-later |
| [TrovePass](https://f-droid.org/packages/io.github.u_20240816.trovepass/) | Offline password generator — one master password for every site | 1.0.0 | 0.3 MB | 5.0+ | GPL-3.0-or-later |
| [Valentins PowerTools 002](https://f-droid.org/packages/v4lpt.vpt.pwg/) | Generates human speakable and readable passwords | 1.0.7 | 4.9 MB | 7.0+ | GPL-3.0-only |
| [VaultX](https://f-droid.org/packages/com.chiranth7.vaultx/) | Secure offline password and identity wallet manager | 2.0.0 | 3.3 MB | 8.0+ | MIT |
