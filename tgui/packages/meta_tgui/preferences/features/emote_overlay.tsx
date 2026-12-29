// Emote overlay visibility toggle (Bubber emote port).
//
// PORTED FROM: Bubberstation
// tgui/packages/tgui/interfaces/PreferencesMenu/preferences/features/
// game_preferences/skyrat/emote_overlay.tsx.

import { CheckboxInput, type FeatureToggle } from 'tgui/interfaces/PreferencesMenu/preferences/features/base';

export const do_emote_overlay: FeatureToggle = {
  name: 'Show/Hide my emote effect overlays',
  category: 'CHAT',
  description:
    'This shows/hides the animated overlays displayed on emotes for yourself.',
  component: CheckboxInput,
};