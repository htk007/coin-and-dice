import lottie, { AnimationItem } from '@ohos/lottie';
import vibrator from '@ohos.vibrator';
import Logger from '../utils/Logger';
import { generateSecureRandomNumber } from '../utils/Utils';

@Component
export struct DiceComponent {
  @Prop @Watch('onShakeTrigger') shakeTrigger: number;
  private timeoutId: number | null = null;
  private frameToShow: number = -1;
  private canvasRenderingContext: CanvasRenderingContext2D = new CanvasRenderingContext2D();
  private animateName: string = 'dice';
  private animateItem: AnimationItem | null = null;

  private onShakeTrigger() {
    if (this.shakeTrigger > 0) {
      this.clearTimeOutId();
      this.rollDice();
      this.setTimeOut();
    }
  }

  build() {
    Stack() {
      Canvas(this.canvasRenderingContext)
        .onReady(() => {
          this.loadAnimation();
        })
        .onDisAppear(() => {
          this.cleanupAnimation();
        })
        .width('180vp')
        .height('180vp')
    }
    .alignContent(Alignment.Center)
    .onClick(() => {
      this.clearTimeOutId();
      this.rollDice();
      this.setTimeOut();
    })
    .width('100%')
    .height('100%')
  }

  /**
   * Generate random number to go to as animation frame.
   */
  private rollDice() {
    this.animateItem?.goToAndPlay(0, true);
    try {
      vibrator.startVibration({ type: 'time', duration: 50 }, { id: 0, usage: 'touch' });
    } catch (e) {
      Logger.error(`Failed to vibrate on start: ${e}`);
    }
    let diceNumber: number = generateSecureRandomNumber(0, 5); // 0 to 5
    const rounded = Math.round(diceNumber);
    this.frameToShow = rounded * 6 + 1; // Start frame of that dice face
  }

  /**
   * Sets timeout and sets the go-to-frame with stopping animation.
   */
  private setTimeOut() {
    this.timeoutId = setTimeout(() => {
      this.animateItem?.goToAndStop(this.frameToShow, true);
      this.clearTimeOutId();
      try {
        vibrator.startVibration({ type: 'time', duration: 100 }, { id: 0, usage: 'touch' });
      } catch (e) {
        Logger.error(`Failed to vibrate on complete: ${e}`);
      }
    }, 1800);
  }

  /**
   * Clears time out by ids if exists.
   */
  private clearTimeOutId() {
    if (this.timeoutId) {
      clearTimeout(this.timeoutId);
      this.timeoutId = null;
    }
  }

  /**
   * Initializes and loads the Lottie animation.
   */
  private loadAnimation() {
    try {
      this.animateItem = lottie.loadAnimation({
        container: this.canvasRenderingContext,
        renderer: 'canvas', // canvas renderer
        loop: true,
        autoplay: false,
        name: this.animateName,
        contentMode: 'Contain',
        path: 'common/dice.json'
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
      this.animateItem.destroy();
      this.animateItem = null;
    }
  }
}