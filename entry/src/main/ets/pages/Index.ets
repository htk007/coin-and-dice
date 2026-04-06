import { CoinFlipComponent } from '../components/CoinFlipComponent';
import { DiceComponent } from '../components/DiceComponent';

import sensor from '@ohos.sensor';
import Logger from '../utils/Logger';

@Entry
@Component
struct Index {
  private controller: SwiperController = new SwiperController()
  @State private currentIndex: number = 0;
  @State private coinShakeTrigger: number = 0;
  @State private diceShakeTrigger: number = 0;

  private onSensorChange = (data: sensor.AccelerometerResponse) => {
    // Shake threshold
    const threshold = 15;
    if (Math.abs(data.x) > threshold || Math.abs(data.y) > threshold || Math.abs(data.z) > threshold) {
      if (this.currentIndex === 0) {
        this.coinShakeTrigger++;
      } else if (this.currentIndex === 1) {
        this.diceShakeTrigger++;
      }
    }
  };

  onPageShow() {
    try {
      sensor.on(sensor.SensorId.ACCELEROMETER, this.onSensorChange, { interval: 100000000 }); // 100ms
    } catch (error) {
      Logger.error(`Failed to subscribe to accelerometer. Error: ${error}`);
    }
  }

  onPageHide() {
    try {
      sensor.off(sensor.SensorId.ACCELEROMETER, this.onSensorChange);
    } catch (error) {
      Logger.error(`Failed to unsubscribe from accelerometer. Error: ${error}`);
    }
  }

  build() {
    Swiper(this.controller) {
      CoinFlipComponent({ shakeTrigger: this.coinShakeTrigger })
      DiceComponent({ shakeTrigger: this.diceShakeTrigger })
    }
    .vertical(false)
    .onChange((index: number) => {
      this.currentIndex = index;
    })
    .indicator(new DotIndicator().maxDisplayCount(2)
      .color($r('app.color.primary_color'))
      .selectedColor($r('app.color.on_primary_color'))
    )
    .height('100%')
    .width('100%')
  }
}