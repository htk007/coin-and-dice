import Logger from '../utils/Logger';
import { generateSecureRandomNumber } from '../utils/Utils';
import { SensorUtils } from '../utils/SensorUtils';
import { VibrationUtils } from '../utils/VibrationUtils';

@Component
export struct Magic8BallComponent {
  @State private answer: string = '8';
  @State private isAnimating: boolean = false;
  @Prop @Watch('onShake') shakeTrigger: number;

  private answers: string[] = [
    'Yes',
    'No',
    'Maybe',
    'Ask Again',
    'Definitely',
    'Unlikely'
  ];

  private onShake() {
    this.askQuestion();
  }

  private askQuestion() {
    if (this.isAnimating) return;
    this.isAnimating = true;
    this.answer = '';
    VibrationUtils.triggerTickVibration();

    // Simulate thinking/shaking time
    setTimeout(() => {
      const rand = generateSecureRandomNumber(0, this.answers.length - 1);
      const rounded = Math.round(rand);
      this.answer = this.answers[rounded];
      VibrationUtils.triggerThudVibration();
      this.isAnimating = false;
    }, 1500);
  }

  build() {
    Stack() {
      Circle()
        .width('200px')
        .height('200px')
        .fill(Color.Black)

      Circle()
        .width('100px')
        .height('100px')
        .fill(Color.White)

      Text(this.answer)
        .fontSize(this.answer === '8' ? '60px' : '20px')
        .fontColor(Color.Black)
        .fontWeight(FontWeight.Bold)
        .textAlign(TextAlign.Center)
    }
    .alignContent(Alignment.Center)
    .onClick(() => {
      this.askQuestion();
    })
    .width('466px')
    .height('466px')
    // Add simple shake animation
    .scale({ x: this.isAnimating ? 1.1 : 1, y: this.isAnimating ? 1.1 : 1 })
    .animation({
      duration: 100,
      iterations: 15,
      curve: Curve.EaseInOut
    })
  }
}
