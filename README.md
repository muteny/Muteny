<p align="center">
  <img src="docs/muteny.webp" width="820" alt="A TV in a living room. A loud sofa ad interrupts the show, Muteny jumps past it, and the show is back. Then an ad interrupts live TV, and Muteny mutes it until the show returns.">
</p>

<h1 align="center">Muteny</h1>

<p align="center">
  <b>Skips TV ads when it can, and mutes them when it can’t.</b><br>
  An Android app for LG smart TVs. No extra box, no subscription, no account.
</p>

<p align="center">
  <a href="https://github.com/muteny/Muteny/raw/main/Muteny.apk"><b>Download for Android</b></a>
  &nbsp;·&nbsp; <a href="#get-started">Get started</a>
  &nbsp;·&nbsp; <a href="#what-works-today">What works today</a>
  &nbsp;·&nbsp; <a href="https://github.com/muteny/Muteny/issues">Get help</a>
</p>

<p align="center">
  <img alt="Latest version" src="https://img.shields.io/badge/dynamic/json?url=https%3A%2F%2Fraw.githubusercontent.com%2Fmuteny%2Fmuteny%2Fmain%2Flatest.json&query=%24.version&label=version&color=354bd1">
  <img alt="Android 6 or later" src="https://img.shields.io/badge/Android-6%2B-354bd1">
  <img alt="LG webOS" src="https://img.shields.io/badge/TV-LG%20webOS-354bd1">
</p>

Turn on the TV and watch. When an ad comes on in a YouTube TV recording, Muteny jumps to where your show picks up again. On live TV, where nothing can be skipped, it turns the sound off until the ads are over.

It works over your home Wi-Fi, using the same skip, play and mute buttons as your remote.

<p align="center">
  <img src="docs/app.png" width="760" alt="Three screens of the app with sample numbers: watching for ads, skipping ads, and settings.">
</p>

## What works today

Muteny is young. It’s built and tested in one home, on one TV: a 2026 LG OLED B6. Other LG smart TVs may work, and [hearing how yours does](https://github.com/muteny/Muteny/issues/new?template=tv.yml) helps a lot.

| What’s on | What Muteny does |
| --- | --- |
| **Ads marked “Sponsored” in YouTube TV recordings** | Skipped |
| **Ads marked “Sponsored” on live YouTube TV** | Muted |
| **Ads with no label, in recordings** | Tap **Skip ads it missed**. Muteny keeps going until the show’s own logo or colors come back |
| **Knowing ads by their sound** | An experiment. Off unless you turn it on |
| **Other streaming apps and other brands of TV** | Not yet |

## How it works

1. **It notices the ad.** YouTube TV puts a small “Sponsored” label on screen. Muteny asks the TV for a screenshot now and then, and looks for it. Your show itself comes out black in these.
2. **It mutes right away,** then works out how far to jump from how long these breaks usually run.
3. **It checks before it lands.** The player’s preview pictures show whether the ads are over, so you don’t miss the start of the next scene.
4. **It gives the sound back** when your show does. If you pick up the remote, Muteny lets go and stays out of your way.

## Get started

You need an Android phone and an LG smart TV on the same Wi-Fi.

1. On your phone, [download Muteny](https://github.com/muteny/Muteny/raw/main/Muteny.apk) and open it. Android will ask if you want to allow apps from your browser, because Muteny isn’t in the Play Store.
2. Turn on your TV. Muteny finds it.
3. Say yes to the message on the TV.

That’s all. Keep the phone at home and on Wi-Fi while you watch. Muteny updates itself, and never during a show.

Others at home can use it too: tap **Share** in the app.

<details>
<summary><b>Run it on a Raspberry Pi instead</b> (early, and not tested on a real Pi yet)</summary>

A Pi can watch for ads all the time, so no phone has to be home. It needs 64-bit Raspberry Pi OS Lite.

```
curl -fsSL https://raw.githubusercontent.com/muteny/muteny/main/install-box.sh | sudo bash
```

It’s good to [read a script](install-box.sh) before you run it. Afterwards, open Muteny on your phone, go to **Settings**, tap **Runs on**, and choose the box.
</details>

## Your privacy

- Muteny talks to your TV over your home network, and to GitHub to look for updates. There’s no account, no tracking and no server of ours.
- Screenshots are looked at and thrown away. They’re only kept if you tap **Record ad break**, and then only where you choose to save them.
- If you turn on listening, sound is handled on your phone and never saved or sent. Muteny only keeps number patterns, about 17 hours of them, so it can tell when an ad plays again. If you also turn on **Help train the ad model**, a few rough numbers about the sound are saved with your history. They’re too coarse to hear words in.
- Your history, such as how long ad breaks were, stays on your phone unless you choose a place in Google Drive.

## Questions

**Does it block ads?** No. It presses skip and mute for you. It doesn’t change, copy or record what you watch.

**Is that allowed?** Streaming services have their own terms about automated tools, so check the ones you use.

**It missed an ad, or skipped too far.** Please [tell us](https://github.com/muteny/Muteny/issues/new?template=bug.yml). What you were watching and about when is enough to start with.

## Similar projects

Other people are tackling TV ads too, each in a different way. If yours isn’t an LG TV, one of these may suit you better.

- [The Clicker](https://github.com/michigandrew/the-clicker): Apple TV with a capture card
- [Skipper](https://github.com/fivestarspicy/skipper-oss): live sports on a Raspberry Pi
- [AdHush](https://github.com/socrtwo/adhush): Raspberry Pi or Android
- [Muter](https://github.com/pkamb/Muter): Raspberry Pi, by sound

## About

Muteny started with one annoyed viewer, one TV and too many ads. It’s designed and tested at home, and coded with [Claude](https://claude.com).

## License

Muteny is free to use at home. It doesn’t have an open source license yet, so please ask before you share changed copies or use its code in something else.

<sub>Muteny is an independent project. It isn’t made, sponsored or endorsed by LG, Google or YouTube. Their names belong to them.</sub>
