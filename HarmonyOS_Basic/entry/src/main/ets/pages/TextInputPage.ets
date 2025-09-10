// TextInputExample.ets
@Entry
@Component
struct TextInputPage {
  @State username: string = '';
  @State password: string = '';
  @State email: string = '';
  @State phone: string = '';
  @State message: string = '';
  private validateEmail(email: string): boolean {
    const emailRegex = /^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/;
    return emailRegex.test(email);
  }
  // 创建控制器:cite[3]
  private controller: TextInputController = new TextInputController();

  build() {
    Column({ space: 15 }) {
      Text("input")
      // 1. 基本文本输入
      TextInput({ placeholder: '请输入用户名', text: this.username })
        .width('90%')
        .height(40)
        .fontSize(16)
        .onChange((value: string) => {
          this.username = value;
        })

      // 2. 密码输入框
      TextInput({ placeholder: '请输入密码', text: this.password })
        .width('90%')
        .height(40)
        .fontSize(16)
        .type(InputType.Password)
        .maxLength(16)
        .showPasswordIcon(true) // 显示密码可见性图标:cite[3]
        .onChange((value: string) => {
          this.password = value;
        })

      // 3. 邮箱输入框
      TextInput({ placeholder: '请输入邮箱', text: this.email })
        .width('90%')
        .height(40)
        .fontSize(16)
        .type(InputType.Email)
        .enterKeyType(EnterKeyType.Next)
        .onChange((value: string) => {
          this.email = value // 实时更新输入内容
        })
        .onEditChanged((isEditing: boolean) => {
          if (!isEditing && this.email) { // 失焦时触发验证
            if (!this.validateEmail(this.email)) {
              AlertDialog.show({ message: '邮箱格式不正确，示例：user@example.com' })
            }
          }
        })


      // 4. 电话号码输入框
      TextInput({ placeholder: '请输入电话号码', text: this.phone })
        .width('90%')
        .height(40)
        .fontSize(16)
        .type(InputType.PhoneNumber)
        .enterKeyType(EnterKeyType.Done)

      // 5. 使用控制器控制光标位置:cite[3]
      TextInput({ placeholder: '带光标控制的输入框', controller: this.controller })
        .width('90%')
        .height(40)
        .fontSize(16)

      Button('移动光标到开头')
        .margin({ top: 10 })
        .onClick(() => {
          this.controller.caretPosition(0); // 移动光标到开头:cite[3]
        })

      // 6. 输入过滤
      TextInput({ placeholder: '不能输入数字', text: this.message })
        .width('90%')
        .height(40)
        .fontSize(16)
        .inputFilter(
          '[^0-9]', // 正则表达式，匹配非数字字符
          (value: string) => { // 错误回调函数，用于处理过滤的字符
            console.info(`过滤的字符: ${value}`);
            AlertDialog.show({ message: `输入的字符${value}不符合要求，请输入数字` });
          }

        )

      Button('提交', { type: ButtonType.Capsule })
        .width(200)
        .height(40)
        .margin({ top: 20 })
        .onClick(() => {
          this.message = `用户名: ${this.username}`;
        })

      Text(this.message)
        .fontSize(16)
        .margin({ top: 20 })
    }
    .padding(20)
    .width('100%')
  }
}