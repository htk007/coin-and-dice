import sensor from '@ohos.sensor';
import Logger from './Logger';

export class SensorUtils {
  private static readonly SHAKE_THRESHOLD: number = 15;
  private static lastShakeTime: number = 0;
  private static readonly SHAKE_COOLDOWN_MS: number = 1000;

  /**
   * Registers a shake listener using the linear accelerometer.
   * @param onShake Callback when a shake is detected.
   */
  static startShakeDetection(onShake: () => void) {
    try {
      sensor.on(sensor.SensorId.LINEAR_ACCELERATION, (data: sensor.LinearAccelerationResponse) => {
        const acceleration = Math.sqrt(data.x * data.x + data.y * data.y + data.z * data.z);
        if (acceleration > this.SHAKE_THRESHOLD) {
          const currentTime = new Date().getTime();
          if (currentTime - this.lastShakeTime > this.SHAKE_COOLDOWN_MS) {
            this.lastShakeTime = currentTime;
            Logger.info('Shake detected');
            onShake();
          }
        }
      }, { interval: 100000000 }); // 100ms interval
    } catch (err) {
      Logger.error(`Error starting shake detection: ${JSON.stringify(err)}`);
    }
  }

  /**
   * Unregisters the shake listener.
   */
  static stopShakeDetection() {
    try {
      sensor.off(sensor.SensorId.LINEAR_ACCELERATION);
      Logger.info('Shake detection stopped');
    } catch (err) {
      Logger.error(`Error stopping shake detection: ${JSON.stringify(err)}`);
    }
  }
}
