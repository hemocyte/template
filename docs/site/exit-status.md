---
title: Exit status
description: What each exit status of Mytool means, for scripts and CI.
---

| Exit status | Meaning |
| ---: | --- |
| 0 | It worked |
| 1 | The output couldn't be written |
| 2 | The command line isn't right |

`mytool update` ends with 0 if you have the newest version now, and with 2 if the update didn't work. `mytool update
--check` ends with 0 if you have the newest version, 1 if there's a newer one, and 2 if it couldn't find out.
