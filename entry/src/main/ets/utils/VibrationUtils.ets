import vibrator from '@ohos.vibrator';
import Logger from './Logger';

export class VibrationUtils {
  /**
   * Triggers a light vibration (e.g., for ticking or an ongoing animation).
   */
  static triggerTickVibration() {
    try {
      vibrator.startVibration({
        type: 'time',
        duration: 20
      }, {
        id: 0,
        usage: 'touch'
      }).then(() => {
        Logger.info('Tick vibration successful');
      }).catch((err: Error) => {
        Logger.error(`Tick vibration failed: ${JSON.stringify(err)}`);
      });
    } catch (err) {
      Logger.error(`Error triggering tick vibration: ${JSON.stringify(err)}`);
    }
  }

  /**
   * Triggers a heavier vibration (e.g., for the final result).
   */
  static triggerThudVibration() {
    try {
      vibrator.startVibration({
        type: 'time',
        duration: 60
      }, {
        id: 0,
        usage: 'touch'
      }).then(() => {
        Logger.info('Thud vibration successful');
      }).catch((err: Error) => {
        Logger.error(`Thud vibration failed: ${JSON.stringify(err)}`);
      });
    } catch (err) {
      Logger.error(`Error triggering thud vibration: ${JSON.stringify(err)}`);
    }
  }

  /**
   * Stop all ongoing vibrations.
   */
  static stopVibration() {
    try {
      vibrator.stopVibration().then(() => {
        Logger.info('Stop vibration successful');
      }).catch((err: Error) => {
        Logger.error(`Stop vibration failed: ${JSON.stringify(err)}`);
      });
    } catch (err) {
      Logger.error(`Error stopping vibration: ${JSON.stringify(err)}`);
    }
  }
}
