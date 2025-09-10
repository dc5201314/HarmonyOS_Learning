import { UserInfo } from "../model/UserInfo"
import { pasteboard } from '@kit.BasicServicesKit'
import { promptAction } from "@kit.ArkUI"

@Component
export struct UserProfile {
  @Prop userInfo: UserInfo = {
    id: 1,
    name: 'dc',
    age: 19,
    avatar: $r('app.media.background'),
    active: true,
    bio: "1231231312312312312311321"
  }

  // 复制用户信息到剪贴板
  private copyToClipboard() {
    // 格式化用户信息
    const userInfoText = `姓名：${this.userInfo.name}\n年龄：${this.userInfo.age}\n${this.userInfo.email ? `邮箱：${this.userInfo.email}\n` : ''}简介：${this.userInfo.bio}`

    // 创建剪贴板数据
    let pasteData = pasteboard.createData(pasteboard.MIMETYPE_TEXT_PLAIN, userInfoText)

    // 获取系统剪贴板并写入数据
    let systemPasteboard = pasteboard.getSystemPasteboard()
    systemPasteboard.setData(pasteData).then(() => {
      // 复制成功提示
      promptAction.showToast({
        message: '用户信息已复制到剪贴板',
        duration: 2000
      })
    })
  }

  build() {
    Column({ space: 10 }) {
      Image(this.userInfo.avatar)
        .width(80)
        .height(80)
        .borderRadius(40)

      Text(`姓名：${this.userInfo.name}`)
        .fontSize(20)
        .fontColor(Color.Black)

      Text(`年龄：${this.userInfo.age}`)
        .fontSize(18)
        .fontColor('#666666')

      if (this.userInfo.email) {
        Text(`邮箱：${this.userInfo.email}`)
          .fontSize(16)
          .fontColor('#666666')
      }

      Text(`简介：${this.userInfo.bio}`)
        .width(250)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .maxLines(1)
        .fontSize(12)
        .padding(10)

      // 启用/禁用用户按钮
      Button(this.userInfo.active ? '禁用用户' : '启用用户')
        .onClick(() => {
          // 更新特定用户的active状态
          this.userInfo.active = !this.userInfo.active
        })
        .type(ButtonType.Normal)
        .backgroundColor(this.userInfo.active ? '#C74533' : '#3698a0')
        .fontColor(Color.White)
        .width(120)
        .margin({ top: 10 })

      // 复制到剪贴板按钮
      Button('复制信息')
        .onClick(() => {
          this.copyToClipboard()
        })
        .type(ButtonType.Normal)
        .backgroundColor('#007DFF')
        .fontColor(Color.White)
        .width(120)
        .margin({ top: 10 })
    }
    .padding(15)
    .backgroundColor(Color.White)
    .borderRadius(12)
    .width('90%')
    .alignItems(HorizontalAlign.Center)


  }

}