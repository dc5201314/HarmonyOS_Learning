//MyButton
import {MyButton} from '../components/MyButton'
import {UserCard} from '../components/userCard'
import {UserProfile} from '../components/UserProfile'
import {UserList} from '../components/UserList'
import { UserInfo } from '../model/UserInfo'
import { DataWatchExample } from '../components/DataWatchExample'
import { router } from '@kit.ArkUI'

@Entry
@Component

struct Index {
  // @State isOnline: boolean = true
  // build() {
  //   Column({ space: 20 }) {
  //       // 标题
  //     Column() {
  //       Text('个人信息展示')
  //         .fontSize(24)
  //         .fontWeight(FontWeight.Bold)
  //         .fontColor('#0018A5')
  //       Divider()
  //         .strokeWidth(1)
  //         .color('#0018A533')
  //         .margin({ top: 5, bottom: 10 })
  //     }.width('90%')
  //
  //       // 用户卡片
  //       UserCard({
  //         userName: '张思',
  //         userAge: 28,
  //         userGender: '男',
  //         userDescription:'喜欢睡觉' ,
  //
  //       })
  //         .width('90%')
  //         .borderRadius(12)
  //         .shadow({
  //           radius: 8,
  //           color: '#0018A510',
  //           offsetX: 2,
  //           offsetY: 4
  //         })
  //     Row() {
  //       Circle()
  //         .size({ width: 10, height: 10 })
  //         .fill(this.isOnline ? '#00FF00' : '#FF0000')
  //         .margin({ right: 8 })
  //       Text(this.isOnline ? "在线" : "离线")
  //         .fontSize(18)
  //         .fontColor('#333333')
  //     }
  //     .padding(10)
  //     .backgroundColor('#FFFFFF')
  //     .borderRadius(20)
  //     .shadow({ radius: 4, color: '#00000010' })
  //     Column({ space: 15 }) {
  //       // 切换在线状态按钮
  //       Button('切换在线状态')
  //         .onClick(() => {
  //           this.isOnline = !this.isOnline
  //         })
  //         .type(ButtonType.Normal)
  //         .backgroundColor('#007DFF')
  //         .fontColor(Color.White)
  //         .height(40)
  //         .width(200)
  //         .margin({ top: 30 })
  //     }
  //     .width('100%')
  //     .height('100%')
  //     .backgroundColor('#F5F5F5')
  //     .alignItems(HorizontalAlign.Center)
  //
  //
  //   }
  //
  //
  //     // UserProfile()
  //     // UserList()
  //
  //   }
  //



  // @Prop user:UserInfo = {
  //   id: 111,
  //   name: '张三',
  //   age: 28,
  //   avatar: $r('app.media.fj'),
  //   email: 'zhangsan@qq.com',
  //   active: false
  // }
  //
  // build() {
  //   Column(){
  //     DataWatchExample()
  //   }.padding(20)
  //
  // }
  // 定义导航数据源
  private pages: string[] = [
    'ButtonPage', 'LoginPage', 'ProductListPage',
    'SettingsPage', 'ImagePage', 'TextPage',
    'TextInputPage', 'ListPage'
  ];

  build() {
    Column({ space: 10 }) {
      // 导航标题
      Text('组件案例导航')
        .fontSize(24)
        .fontColor('#0018A5')
        .margin({ bottom: 20 })

      // 导航列表
      List({ space: 8 }) {
        ForEach(this.pages, (item: string) => {
          ListItem() {
            Button(item)
              .width('90%')
              .height(60)
              .type(ButtonType.Normal)
              .backgroundColor('#007DFF')
              .fontColor(Color.White)
              .fontSize(18)
              .borderRadius(8)
              .onClick(() => {
                router.pushUrl({ url: `pages/${item}` });
              })
          }
        })
      }
      .width('100%')
      .height('80%')
    }
    .padding(20)
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}
