# Rollout progress (orchestrator log, 2026-11-28)
Brief: deleted 2026-12-12; its rules are in [[Classic Rigged Models]] "Rules for shaped specs". 4 agents per wave. Status per batch: pending / running / done (reviewed) / issue.

| Batch | Status | Notes |
|---|---|---|
| Q01 | done (reviewed) | all splay/QuadrupedS, drop<=0.01, Frilled depth 0.18. Unsure: Chameleon splay 16 (gait between), Komodo no side view. |
| Q03 | done (reviewed) | drop 0.14-0.28. Unsure: Lynx ruffs + Cheetah tail adjusted without a re-capture. |
| Q02 | done (reviewed) | all QuadrupedS, drop<=0.01. Unsure: Lystrosaurus splay 22 (hind legs were upright in reality); Platypus spur side; Axolotl gills merge; Tuatara close to lizards. |
| Q04 | done (reviewed) | drop 0.06-0.22. Unsure: Hyena slope only from hump (template has no front/hind height difference); Aardwolf / ManedWolf no close-up. |
| Q07 | done (reviewed) | drop 0.09-0.17. Ram horn redone twice (round 7-piece curl beside the head, eye level). Unsure: Camel neck straight (no Quadruped neck chain); Alpaca dark shins guess. |
| Q10 | done | drop 0.07-0.27 (Hippo, Mammoth 0.27). Paraceratherium body/head enlarged (reads like a tall horse, no neck chain). No row overlaps. Unsure: Warthog warts low contrast; Entelodont/Platybelodon no side view. |
| Q12 | done | drop 0.06-0.25. Weasel tail shortened 1.9->1.1. Unsure: Mongoose flecks not re-captured; Skunk tail end boxy; Badger fringe hidden; Wolverine/Raccoon no side view. |
| Q13 | done (reviewed) | drop 0.08-0.27. Spines as aimed tapered rel boxes (Hedgehog 101 csg, Echidna 114, Porcupine 138: high CSG, build time not measured). ElephantShrew legs 1.6->1.05. Shrew tail pink->brown. Unsure: Tenrec skull stripe fix not re-captured; Mole palm 0.26 above ground. |
| (orch) | note | Ground/yaw sweep: stray Springbok copy at (0,500,0) in Q05 deleted. Union bbox "below ground" hits on Dimetrodon / Mammoth / FrilledLizard are AABB false alarms (walk check passed). |
| Q06 | done (reviewed) | drop 0.06-0.16; red block mystery gone (no oversized models, no leftovers, no BOM files). Unsure: Wildebeest/Hartebeest slope only via humps; Moose antlers very pale; Kudu helix stepped. |
| Q09 | done | drop 0.04-0.29 (Chalicotherium 0.29). Okapi got knees. Unsure: Zebra mane barely shows; Babirusa tusk curl flat in 3/4; Macrauchenia llama-like. |
| B01 | done (reviewed) | drop 0.06-0.12. Unsure: Quail plume reads as a loop; Crow black beak weak in 3/4. |
| B07 | done (reviewed) | drop 0.06-0.19, all grounded. Unsure: Deinocheirus long arms / plank bill; Allosaurus vs Carnotaurus similar; Oviraptor flowerpot crest. Found sign error in old library tail fans. |
| B08 | done (reviewed) | 7 animals. Sifaka = hop gait (BipedH). drop<=0.17. Koala ear tufts both present (checked). Unsure: Therizinosaurus claws straight slats; Iguanodon head boxy; Sifaka sideways leap not possible. |
| Q05 | done (reviewed) | drop 0.07-0.12. Gerenuk/Pronghorn got knees; Gerenuk neck angle 60->14. Unsure: Antelope twist reads as rings; MuskDeer hump hand-placed. CHECK: big red studded block seen near Q06 row in a capture. |
| B04 | done | drop 0.09-0.17. Oystercatcher body changed from upright cube to leaning shorebird; Goose wing grey lightened. Unsure: Swan knob hardly shows; Goose thighs hidden in body. |
| B06 | done | drop 0.09-0.24. Hoatzin tail lifted off the ground (walk check misses resting tails). Unsure: Lyrebird tail short; Cassowary dagger claw side unchecked; Vulture legs hidden; Kiwi still boxy. |
| B09 | done | drop 0.12-0.23. Baboon / Mandrill got rump pads; ProboscisMonkey limbs cream->grey. Unsure: Orangutan walks upright (no knuckle walk); Mandrill nose+stripe one red block; Baboon ridges merge; AyeAye tail hidden. |
| Q08 | done | drop 0.10-0.20. Unsure: Bison step cape->rump; Takin horns lengthened without re-capture; Yak/MuskOx no side view. |
| Q11 | done | drop 0.02-0.26. Scutosaurus semi-sprawl (QuadrupedS, splay 18). No row overlaps. Unsure: Stegosaurus high hips only via back layers; Triceratops frill near upright; Styracosaurus frill spots read like eyes; Spinosaurus kept quadrupedal as in library. |
| Q14 | done | drop 0.06-0.27. Opossum grey lightened (read as black); ears moved apart. Pangolin 104 csg. Unsure: Anteater tail blocky; Pangolin tail level; Hyrax/Numbat faces no close-up. |
| (fix round) | done | Owner asked to fix the 5 weakest (GiantSloth, Deinocheirus, Quail, Mandrill, Paraceratherium) plus owner feedback on Hyena (hump was a 1.8-tall pillar: top-face size order mix-up), Wildebeest (head all black, few colours), Alpaca (hat-like topknot, bald back / sides). 8 agents in parallel; orchestrator re-check: all 0 warnings, zscan empty, drop 0.08-0.22. Remaining weak: GiantSloth hip seam, Mandrill muzzle tube-like, Quail beak lost against black throat, Paraceratherium neck still straight (no neck chain). |
| (owner review 2) | done | Owner: Mandrill arms detached, Alpaca bald except head/body, Stegosaurus legs not heavy (rule problem), Wildebeest belly band z-fights, GiantSloth claws inside. New `_attachcheck.luau` swept all 198: Mandrill arms + Axolotl legs loose (both fixed). Leg weight classes added; 18 heavy animals re-legged (Q10 giants, Q11 dinos, GiantSloth, Glyptodon, Tortoise, Yak, MuskOx, Buffalo, Takin). Alpaca full fleece; Wildebeest band removed; GiantSloth 3 visible hooked claws per front foot. Orchestrator re-check of all 22 changed: 0 warnings, zscan empty, drop <= 0.29; attachment check on all 198: none loose. Hippo, Glyptodon now one-piece legs (no knee). Scutosaurus now upright Quadruped. |
| (owner review 3) | done | PolarBear neck shorter/raised; GiantSloth claws rooted on the paw (shorter hooks); Chameleon legs -30%. Arm sweep: 14 bipeds had a shoulder gap 0.05-0.25 on tapered torsos (Therizinosaurus worst), sinks raised to give -0.1 overlap; 8 more with gaps 0-0.05 left as is (Koala, Gibbon, Dilophosaurus, Lemur, Mandrill, Meerkat, Compsognathus, Baboon). |
| (orch) | final | 198 models in Rollout, no duplicates, no leftovers. Independent walk re-check of all 198: max drop 0.29, max depth 0.29, none over 0.3. Sequences: QuadrupedWalk 109, QuadrupedSWalk 18, BipedWalk 70, BipedHWalk 1. |
| Q15 | done (reviewed) | drop 0.06-0.25. GiantSloth claws folded to inner side (forward claws went 0.46 under). Unsure: Coati snout turn-up not seen close; GiantSloth boxy, no foot roll; Panda ears small. |
| (orch) | timing | Porcupine build 2.35 s (138 csg), Echidna 1.92 s, Horse 0.67 s: spiny animals cost 3x build time. |
| Q02 | running | |
| B02 | done (reviewed) | drop 0.07-0.11; Quetzal re-checked by orchestrator OK. Unsure: Kookaburra tail now hangs (owner call), Woodpecker crest reads as cap, BirdOfParadise plumes old style, Hornbill tip small. |
| B03 | done (reviewed) | drop 0.05-0.24 (Jacana 0.24, long toes: first to break if the walk changes). Shoebill checked OK. Avocet got an ankle joint + wings. Unsure: Ibis/Spoonbill last changes not re-captured; Heron body boxy. |
| B05 | done | drop 0.07-0.15. Bustard body upright->level (lean 64); Peacock / Turkey fans rebuilt as separate feathers; Guineafowl tail now droops. Unsure: Grouse dark blob, Turkey bars low contrast, several without side view. |
| Q16 | done | 7 animals, drop 0.11-0.29 (Glyptodon 0.29). Tortoise semi-sprawl (QuadrupedS, splay 14). Andrewsarchus body made heavier (lean wolf-like before). Raycast: no non-foot part below 0.42. Unsure: Andrewsarchus hump direction; Beaver bear-like front; Capybara face not close-up. |

## Related
- [[Visual Style]]
- [[Classic Rigged Models]]: rollout summary, rules and the library swap steps
