@Component
@Preview
export struct MyButton {
  // 使用Prop接收按钮文字和背景色
  @Prop text :string
  @Prop color: Color

  build() {
    Button(this.text)
      .type(ButtonType.Normal)
      .backgroundColor(this.color)
      .fontColor(Color.White)
      .fontSize(16)
      .height(40)
      .width(140)
      .margin(5)
  }
}