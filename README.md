# RUST start bat
starts rust with certain args, finds the game folder by itself

**warning:** effect and fps boost depend on your pc, some get a boost, some dont

some settings stay in client.cfg even if you delete the bat, change them back in F1 console

## what it does

**main stuff**
- `grass.quality 0` grass only up close
- `player.footik 0` player feet dont adjust to the ground
- `legs.enablelegs 0` no own legs
- `effects.maxgibs 0`, `effects.maxgibdist 0` no gibs
- `npcwalkanimation`, `birdflockswarm`, `crabswarm`, `jellyfishswarm`, `seagullgroupbirds` less cpu time on npcs and animals

**memory and small stuff**
- `signage`, `carvablepumpkin` sign and pumpkin pics load only up close
- `tattoo.maxloaded 4`, `tattoo.fullresdistance 0` less tattoos in memory

**low boost, just removing useless stuff**
- `effects.creationeffects 0` no building animation
- `grass.shadow_distance_ratio 0` no grass shadows
- `render.building_blocked_preview_distance 50` building blocked zone shows only up close
- `ai.maxgroundaligndist 1` animals dont tilt on slopes
- `player.eye_movement 0`, `player.eye_blinking 0` no eye movement and blinking
- `player.cold_breath 0` no cold breath (bad for pvp)
- `rottingflies.hide 1` no flies on corpses
- `store.preloadweeklyskins 0` store skins dont preload
- `rgbeffects.enabled 0` no rgb lighting

**just for comfort, no fps**
- `client.headlerp 1000` camera snaps back instantly after alt look
- `graphics.branding 0` no branding text on screen
- `console.erroroverlay 0` no error popup
