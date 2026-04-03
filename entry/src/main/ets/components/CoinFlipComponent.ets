import lottie, { AnimationItem } from '@ohos/lottie';
import Logger from '../utils/Logger';
import { generateSecureRandomNumber } from '../utils/Utils';
import { SensorUtils } from '../utils/SensorUtils';
import { VibrationUtils } from '../utils/VibrationUtils';

@Component
export struct CoinFlipComponent {
  @State private showCoinResult: boolean = false;
  @State private isHeadCoin: boolean = false;
  private canvasRenderingContext: CanvasRenderingContext2D = new CanvasRenderingContext2D();
  private animateName: string = 'coin';
  private animateItem: AnimationItem | null = null;
  @Prop @Watch('onShake') shakeTrigger: number;

  private onShake() {
    this.flipCoin();
  }

  private flipCoin() {
    this.showCoinResult = false;
    VibrationUtils.triggerTickVibration();
    this.animateItem?.goToAndPlay(0, true);
    const rand = generateSecureRandomNumber(1, 2)
    const rounded = Math.round(rand);
    this.isHeadCoin = rounded === 1;
  }

  build() {
    Stack() {
      Canvas(this.canvasRenderingContext)
        .borderRadius(3)
        .onReady(() => {
          this.loadAnimation();
        })
        .onDisAppear(() => {
          this.cleanupAnimation();
        })
        .onClick(() => {
          this.flipCoin();
        });
      if (this.showCoinResult) {
        Image(this.isHeadCoin ? $r('app.media.ic_coin_head') : $r('app.media.ic_coin_tail'))
          .aspectRatio(1)
          .width('100px')
          .height('100px')
      }
    }
    .alignContent(Alignment.Center)
    .width('466px')
    .height('466px')
  }

  /**
   * Initializes and loads the Lottie animation.
   */
  private loadAnimation() {
    try {
      this.animateItem = lottie.loadAnimation({
        container: this.canvasRenderingContext,
        renderer: 'canvas', // canvas renderer
        loop: false,
        autoplay: false,
        name: this.animateName,
        contentMode: 'Contain',
        path: 'common/coin.json'
      });

      this.animateItem.addEventListener('complete', () => {
        this.showCoinResult = true;
        VibrationUtils.triggerThudVibration();
      });
    } catch (error) {
      Logger.error(`Error loading Lottie animation: ${error}`);
    }
  }

  /**
   * Cleans up the Lottie animation when the component is removed.
   */
  private cleanupAnimation() {
    if (this.animateItem) {
      this.animateItem.removeEventListener('complete');
      this.animateItem.destroy();
      this.animateItem = null;
    }
  }
}