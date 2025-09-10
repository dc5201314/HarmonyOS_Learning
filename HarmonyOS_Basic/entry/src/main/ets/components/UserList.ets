import {UserInfo} from "../model/UserInfo"
import { UserProfile } from "./UserProfile"

@Component
export struct UserList {
  @State userInfo: UserInfo[] = [
    {
      id: 1,
      name: '张三',
      age: 19,
      avatar: $r('app.media.fj'),
      active: true,
      email: 'zhangsan@example.com',
      bio:"我是超长文本，超出的部分显示省略号haohhg"
    },
    {
      id: 2,
      name: '李四',
      age: 25,
      avatar: $r('app.media.fj3'),
      active: false,
      email: 'lisi@example.com',
      bio:"哇哇哇哇哇哇哇哇哇哇哇哇哇哇哇哇哇哇哇哇哇哇哇哇"
    },
    {
      id: 3,
      name: '王五',
      age: 30,
      avatar: $r('app.media.fj2'),
      active: true,
      bio:"我是超长文本，超出的部分显示省略号。I am an extra long text, with ellipses displayed for any excess."

    }
  ]

  build() {
    Column(){
      TextInput()
      List({ space: 20 }) {

        ForEach(this.userInfo, (user: UserInfo, index) => {
          ListItem() {
            UserProfile({
              userInfo: user
            })
          }
          .margin({ top: 10, bottom: 10 })
        }, (user: UserInfo) => user.id.toString())
      }
    }

    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }
}