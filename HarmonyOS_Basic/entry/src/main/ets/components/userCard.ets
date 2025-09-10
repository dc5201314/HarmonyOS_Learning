@Component
export struct UserCard {
  // 使用Prop接收个人信息
  @Prop userName: ResourceStr
  @Prop userAge: number
  @Prop userGender: ResourceStr
  @Prop userDescription: ResourceStr
  @Prop isOnline: boolean = true

  build() {
    Column() {
      // 用户头像和基本信息
      Row() {
        Image('https://myqqis.oss-cn-beijing.aliyuncs.com/2.jpg')
          .width(60)
          .height(60)
          .borderRadius(30)
          .margin({ right: 15 })

        Column() {
          Row() {
            Text(this.userName)
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .fontColor(Color.Black)

            // 在线状态指示器
            Circle()
              .width(12)
              .height(12)
              .fill(this.isOnline ? '#00FF00' : '#FF0000')
              .margin({ left: 10 })
          }
          .alignItems(VerticalAlign.Center)

          Text(`${this.userAge}岁 · ${this.userGender}`)
            .fontSize(14)
            .fontColor('#666666')
            .margin({ top: 5 })
        }
        .alignItems(HorizontalAlign.Start)
      }

      Divider()
        .strokeWidth(1)
        .color('#EEEEEE')
        .margin({ top: 10, bottom: 10 })

      // 用户描述
      Text(this.userDescription)
        .fontSize(14)
        .fontColor('#444444')
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .maxLines(2)
    }
    .padding(15)
    .backgroundColor(Color.White)
    .borderRadius(12)
    .width('100%')
    .border({ width: 1, color: '#EEEEEE' })
  }
}