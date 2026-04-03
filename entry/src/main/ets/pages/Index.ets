import { CoinFlipComponent } from '../components/CoinFlipComponent';
import { DiceComponent } from '../components/DiceComponent';
import { Magic8BallComponent } from '../components/Magic8BallComponent';
import { SensorUtils } from '../utils/SensorUtils';

@Entry
@Component
struct Index {
  private controller: SwiperController = new SwiperController()
  @State private currentIndex: number = 0
  @State private shakeTrigger0: number = 0
  @State private shakeTrigger1: number = 0
  @State private shakeTrigger2: number = 0

  aboutToAppear() {
    SensorUtils.startShakeDetection(() => {
      this.handleShake();
    });
  }

  aboutToDisappear() {
    SensorUtils.stopShakeDetection();
  }

  private handleShake() {
    if (this.currentIndex === 0) {
      this.shakeTrigger0++;
    } else if (this.currentIndex === 1) {
      this.shakeTrigger1++;
    } else if (this.currentIndex === 2) {
      this.shakeTrigger2++;
    }
  }

  build() {
    Swiper(this.controller) {
      CoinFlipComponent({ shakeTrigger: this.shakeTrigger0 })
      DiceComponent({ shakeTrigger: this.shakeTrigger1 })
      Magic8BallComponent({ shakeTrigger: this.shakeTrigger2 })
    }
    .vertical(false)
    .indicator(new DotIndicator().maxDisplayCount(3)
      .color($r('app.color.primary_color'))
      .selectedColor($r('app.color.on_primary_color'))
    )
    .onChange((index: number) => {
      this.currentIndex = index;
    })
    .height('100%')
    .width('100%')
  }
}