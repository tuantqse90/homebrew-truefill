# Truefill for Homebrew

[Truefill](https://github.com/tuantqse90/truefill) is a free, open source strategy tester for Mac: write a trading
bot in Python, test it on past candles after fees and funding, then fill every order again on the venue's recorded
order book. Download page: [getchord.xyz/truefill](https://getchord.xyz/truefill).

```
brew tap tuantqse90/truefill
brew trust tuantqse90/truefill
brew install --cask truefill
```

Homebrew loads a cask from a tap outside its own only after you trust that tap (`brew trust`; `brew untrust` undoes it).

Apple silicon and Intel, macOS 12 or later. The app carries its own Python.

Truefill is not notarised by Apple yet, so macOS asks once the first time it opens: open it, click Done, then
System Settings, Privacy & Security, Open Anyway. Or, in Terminal:

```
xattr -dr com.apple.quarantine /Applications/Truefill.app
```

Update with `brew upgrade --cask truefill`. The app also says in its bell when a newer version is out.

`brew uninstall --zap --cask truefill` also deletes the app's folder: your bots, tests, data and recordings. Export
them first (Account, Export everything) if you want to keep them.

Apache 2.0, like Truefill.
