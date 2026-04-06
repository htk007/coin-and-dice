import lottie, { AnimationItem } from '@ohos/lottie';
import vibrator from '@ohos.vibrator';
import Logger from '../utils/Logger';
import { generateSecureRandomNumber } from '../utils/Utils';

@Component
export struct CoinFlipComponent {
  @Prop @Watch('onShakeTrigger') shakeTrigger: number;
  @State private showCoinResult: boolean = false;
  @State private isHeadCoin: boolean = false;
  private canvasRenderingContext: CanvasRenderingContext2D = new CanvasRenderingContext2D();
  private animateName: string = 'coin';
  private animateItem: AnimationItem | null = null;

  private onShakeTrigger() {
    if (this.shakeTrigger > 0) {
      this.flipCoin();
    }
  }

  private flipCoin() {
    this.showCoinResult = false;
    this.animateItem?.goToAndPlay(0, true);
    try {
      vibrator.startVibration({ type: 'time', duration: 50 }, { id: 0, usage: 'touch' });
    } catch (e) {
      Logger.error(`Failed to vibrate on start: ${e}`);
    }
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
          .width('100vp')
          .height('100vp')
      }
    }
    .alignContent(Alignment.Center)
    .width('100%')
    .height('100%')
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
        try {
          vibrator.startVibration({ type: 'time', duration: 100 }, { id: 0, usage: 'touch' });
        } catch (e) {
          Logger.error(`Failed to vibrate on complete: ${e}`);
        }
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