# video-use-and-yt-dlp-setup
## What is here

Video editing tools for Claude Code. Run `./setup.sh` to install them. Audacity-MCP is not included.

| Folder | Source | Commit |
|---|---|---|
| `tools/add-zooms` | https://github.com/louisedesadeleer/add-zooms.git | `34db910` |
| `tools/b-roll-finder` | https://github.com/louisedesadeleer/b-roll-finder.git | `36b8a56` |
| `tools/color-grade-ai` | https://github.com/isaacrowntree/color-grade-ai.git | `b6dfdfe` |
| `tools/dissect` | https://github.com/0xpratzyy/dissect | `c18fbe2` |
| `tools/instagram-carousel-skill` | https://github.com/jeevanbavandla/instagram-carousel-skill.git | `243ba08` |
| `tools/remotion-skills` | https://github.com/remotion-dev/skills.git | `2d81424` |
| `tools/video-use` | https://github.com/browser-use/video-use.git | `43cfc56` |
| `tools/yt-dlp` (downloaded by `setup.sh`, not stored here) | https://github.com/yt-dlp/yt-dlp.git | `526601c` |
| `tools/sfx` | SFX parts of https://github.com/hassancs91/claude-youtube-editor | `d490d71` |
| `tools/remotion-project` | Demo project made here | |

The third-party code belongs to its authors and stays under their licences (see each folder).

## Changes from the originals
- `b-roll-finder/SKILL.md`: removed the standing authorization; it asks before using cookies, a browser or downloading.
- `b-roll-finder/scripts/cdp_capture.py`: the Chrome path can be set with `CHROME_PATH`.
- `color-grade-ai/SKILL.md`: removed pre-approved commands.
- `dissect`: added a dependency lock file.

## Needs
- An ElevenLabs key, saved as a network secret for `api.elevenlabs.io` (header `xi-api-key`), for transcription and new sound effects.
- Allowed hosts: `huggingface.co`, `us.aws.cdn.hf.co`, `openaipublic.azureedge.net`, `remotion.media`, `api.elevenlabs.io`. Set `HF_HUB_DISABLE_XET=1`.
- Remotion needs a company licence for for-profit companies with more than 3 employees.
