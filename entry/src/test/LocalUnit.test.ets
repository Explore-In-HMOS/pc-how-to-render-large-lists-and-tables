import { describe, it, expect } from '@ohos/hypium';

export default function localUnitTest() {
  describe('localUnitTest', () => {
    it('runs the local test runner', 0, () => {
      expect(1 + 1).assertEqual(2);
    });
  });
}
