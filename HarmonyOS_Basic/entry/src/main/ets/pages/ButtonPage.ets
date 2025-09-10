// ButtonExample.ets
@Entry
@Component
struct ButtonPage {
  @State count: number = 0;
  @State isWaiting: boolean = false;

  build() {
    Column({ space: 20 }) {
      // 1. 胶囊按钮 (Capsule):cite[2]:cite[6]
      Button('胶囊按钮', { type: ButtonType.Capsule })
        .width(150)
        .height(40)
        .backgroundColor(Color.Blue)
        .fontColor(Color.White)
        .onClick(() => {
          this.count++;
        })

      // 2. 圆形按钮 (Circle):cite[2]:cite[6]
      Button({ type: ButtonType.Circle }) {
        Image($r('app.media.add'))
          .width(20)
          .height(20)
      }
      .width(50)
      .height(50)
      .backgroundColor(Color.Green)

      // 3. 普通按钮 (Normal):cite[2]:cite[6]
      Button('普通按钮', { type: ButtonType.Normal })
        .width(120)
        .height(36)
        .borderRadius(8)
        .stateEffect(true) // 开启按压态效果:cite[2]

      // 4. 带图标的按钮
      Button() {
        Row() {
          Image($r('app.media.add'))
            .width(20)
            .height(20)
            .margin({ right: 8 })
          Text('下载')
        }
      }
      .width(140)
      .height(40)
      .type(ButtonType.Normal)

      // 5. 等待状态按钮
      Button('处理中', { type: ButtonType.Normal })
        .width(120)
        .height(36)
        .enabled(false)
        .backgroundColor(Color.Gray)

      Text(`点击次数: ${this.count}`)
        .fontSize(18)
        .margin({ top: 20 })
    }
    .padding(20)
    .width('100%')
  }
}