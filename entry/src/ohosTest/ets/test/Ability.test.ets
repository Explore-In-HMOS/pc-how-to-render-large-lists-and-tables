import { describe, it, expect } from '@ohos/hypium';
import { abilityDelegatorRegistry } from '@kit.TestKit';
import { UIAbility } from '@kit.AbilityKit';

const BUNDLE_NAME: string = 'com.hmosdemos.how_to_render_large_lists_and_tables';

export default function abilityTest() {
  describe('entryAbilityTest', () => {
    it('launches EntryAbility in the foreground', 0, async () => {
      const delegator: abilityDelegatorRegistry.AbilityDelegator = abilityDelegatorRegistry.getAbilityDelegator();
      await delegator.startAbility({ bundleName: BUNDLE_NAME, abilityName: 'EntryAbility' });
      const ability: UIAbility = await delegator.getCurrentTopAbility();
      expect(ability.context.abilityInfo.name).assertEqual('EntryAbility');
    });
  });
}
