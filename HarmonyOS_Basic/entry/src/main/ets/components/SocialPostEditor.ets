import { promptAction } from '@kit.ArkUI'

interface GeneratedObjectLiteralInterface_1 {
  start: number;
  end: number;
}

@Component
struct SocialPostEditor {
  controller: RichEditorController = new RichEditorController()
  // 创建RichEditorOptions对象包装controller:cite[5]
  private editorOptions: RichEditorOptions = {
    controller: this.controller
  }

  @State characterCount: number = 0
  @State maxCharacters: number = 280

  build() {
    Column() {
      // 字符计数显示
      Row() {
        Text(`${this.characterCount}/${this.maxCharacters}`)
          .fontSize(14)
          .fontColor(this.characterCount > this.maxCharacters ? Color.Red : Color.Gray)
      }
      .width('100%')
      .justifyContent(FlexAlign.End) // 将计数显示在右侧
      .margin({ bottom: 8 })

      // 富文本编辑器 - 使用editorOptions而不是直接传递controller
      RichEditor(this.editorOptions) // 修复：传递RichEditorOptions对象而非RichEditorController
        .placeholder('分享你的想法...')
        .onIMEInputComplete((value: RichEditorTextSpanResult) => {
          this.updateCharacterCount()
        })
        .onDeleteComplete(() => {
          this.updateCharacterCount()
        })
        .width('100%')
        .height(120)
        .borderRadius(8)
        .backgroundColor(Color.White)
        .padding(12)

      // 功能按钮栏
      Row() {
        Button('😊 表情')
          .backgroundColor(Color.Transparent)
          .fontColor(Color.Blue)
          .onClick(() => {
            this.showEmojiPicker()
          })

        Button('📍 位置')
          .backgroundColor(Color.Transparent)
          .fontColor(Color.Blue)
          .onClick(() => {
            this.addLocation()
          })

        Button('发布')
          .enabled(this.characterCount > 0 && this.characterCount <= this.maxCharacters)
          .onClick(() => {
            this.publishPost()
          })
      }
      .width('100%')
      .justifyContent(FlexAlign.SpaceBetween) // 分散对齐按钮
      .margin({ top: 12 })
    }
    .padding(16)
  }

  showEmojiPicker() {
    throw new Error('Method not implemented.')
  }

  updateCharacterCount() {
    // 计算当前字符数
    let spans = this.controller.getSpans()
    let totalChars = 0

    // 遍历所有span并计算字符数
    spans.forEach((span) => {
      if (typeof (span as RichEditorTextSpanResult).value !== 'undefined') {
        // 文本span
        totalChars += (span as RichEditorTextSpanResult).value.length
      } else if (typeof (span as RichEditorImageSpanResult).valueResourceStr !== 'undefined') {
        // 图片span（如表情符号），可能记为1个字符或不计入
        // 这里根据需求决定是否计入字符数
        // totalChars += 1 // 如果需要计入，取消注释这行
      }
      // 其他类型的span（如BuilderSpan）根据需要处理
    })

    this.characterCount = totalChars
  }



  insertEmoji(emoji: string) {
    // 插入表情到编辑器
    this.controller.addTextSpan(emoji, {
      style: {
        fontSize: 16 // 表情符号使用稍大的字体
      }
    })
    this.updateCharacterCount()
  }

  addLocation() {
    // 添加位置信息
    this.controller.addTextSpan(' 📍北京市朝阳区', {
      style: {
        fontColor: Color.Blue,
        fontSize: 14
      }
    })
    this.updateCharacterCount()
  }

  publishPost() {
    // 发布动态
    let content = this.getContentAsText()
    console.info('发布内容: ' + content)

    // 显示发布成功提示
    promptAction.showToast({
      message: '动态发布成功！',
      duration: 2000
    })

    // 清空编辑器内容
    this.clearEditor()
    this.characterCount = 0
  }

  // 获取编辑器内容为纯文本
  getContentAsText(): string {
    let spans = this.controller.getSpans()
    let text = ''

    spans.forEach((span) => {
      if (typeof (span as RichEditorTextSpanResult).value !== 'undefined') {
        text += (span as RichEditorTextSpanResult).value
      } else if (typeof (span as RichEditorImageSpanResult).valueResourceStr !== 'undefined') {
        // 图片span可以转换为文本表示
        text += (span as RichEditorImageSpanResult).valueResourceStr
      }
    })

    return text
  }

  // 清空编辑器
  clearEditor() {
    // 获取所有span的范围并删除
    let spans = this.controller.getSpans()
    if (spans.length > 0) {
      // 获取整个内容的范围
      let fullRange: GeneratedObjectLiteralInterface_1 = {
        start: 0,
        end: this.getContentLength()
      }
      this.controller.deleteSpans(fullRange)
    }
  }

  // 获取内容总长度
  getContentLength(): number {
    let spans = this.controller.getSpans()
    let length = 0

    spans.forEach((span) => {
      if (typeof (span as RichEditorTextSpanResult).spanPosition !== 'undefined') {
        let range = (span as RichEditorTextSpanResult).spanPosition.spanRange
        length = Math.max(length, range[1])
      }
    })

    return length
  }
}

