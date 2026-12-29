// Character laugh/scream voice-type preferences (Bubber emote port).
//
// PORTED FROM: Bubberstation
// tgui/packages/tgui/interfaces/PreferencesMenu/preferences/features/
// character_preferences/skyrat/character_laugh.tsx (+ character_scream.tsx).
// The exported keys must match the DM preferences' `savefile_key`.

import type { FeatureChoiced } from 'tgui/interfaces/PreferencesMenu/preferences/features/base';
import { FeatureDropdownInput } from 'tgui/interfaces/PreferencesMenu/preferences/features/dropdowns';

export const character_laugh: FeatureChoiced = {
  name: 'Character Laugh',
  component: FeatureDropdownInput,
};

export const character_scream: FeatureChoiced = {
  name: 'Character Scream',
  component: FeatureDropdownInput,
};