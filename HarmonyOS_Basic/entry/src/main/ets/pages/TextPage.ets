// TextExample.ets
@Entry
@Component
struct TextPage {
  @State message: string = 'Hello World'
  @State isBold: boolean = false
  @State textColor: Color = Color.Black

  build() {
    Column({ space: 10 }) {
      // 1. 基本文本显示
      Text('这是一段普通文本')
        .fontSize(16)
        .border({ width: 1 })
        .padding(10)
        .width('100%')

      // 2. 使用 Span 组合文本
      Text() {
        Span('我是Span1, ').fontColor(Color.Grey).fontSize(16)
          .decoration({ type: TextDecorationType.Underline, color: Color.Red })
        Span('我是Span2').fontColor(Color.Blue).fontSize(16)
          .fontStyle(FontStyle.Italic)
        Span(', 我是Span3').fontColor(Color.Green).fontSize(16)
          .textCase(TextCase.UpperCase)
      }
      .border({ width: 1 })
      .padding(10)
      .width('100%')

      // 3. 文本样式和装饰
      Text('装饰线样式示例')
        .fontSize(18)
        .decoration({ type: TextDecorationType.LineThrough, color: Color.Red })
        .margin({ top: 10 })
        .width('100%')

      // 4. 文本溢出处理
      Text('这是一段非常长的文本内容，当它超出容器宽度时会显示省略号。')
        .width(200)
        .fontSize(14)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .maxLines(1)
        .border({ width: 1 })
        .padding(10)
        .margin({ top: 10 })

      // 5. 文本事件
      Text('点我或触摸我')
        .fontSize(16)
        .textAlign(TextAlign.Center)
        .backgroundColor(Color.Orange)
        .padding(10)
        .width(150)
        .onClick(() => {
          this.message = '文本被点击了!'
          this.textColor = Color.Red
        })
        .onTouch((event: TouchEvent) => {
          if (event.type === TouchType.Down) {
            this.message = '手指按下'
          } else if (event.type === TouchType.Up) {
            this.message = '手指抬起'
          }
        })

      Text(this.message)
        .fontSize(14)
        .fontColor(this.textColor)
        .margin({ top: 10 })

      // 6. 动态改变样式
      Button('切换粗体')
        .margin({ top: 10 })
        .onClick(() => {
          this.isBold = !this.isBold
        })

      Text('字体粗细会变化')
        .fontSize(16)
        .fontWeight(this.isBold ? FontWeight.Bold : FontWeight.Normal)
        .margin({ top: 5 })
    }
    .padding(20)
    .width('100%')
    .height('100%')
  }
}