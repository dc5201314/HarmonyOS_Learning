@Entry
@Component
struct EnhancedListPage {
  @State private data: string[] = [
    '北京', '上海', '广州', '深圳', '杭州',
    '南京', '成都', '武汉', '西安', '重庆'
  ];
  @State private scrollOffset: number = 0;

  build() {
    List({ space: 10 }) {
      ForEach(this.data, (item: string, index: number) => {
        ListItem() {
          Row() {
            Text(`${index + 1}. `)
              .fontColor(Color.Gray)
              .margin({ right: 10 })
            Text(item)
              .fontSize(18)
            Blank()
            Text('详情 >')
              .fontSize(14)
              .fontColor(Color.Blue)
          }
          .width('100%')
          .padding(15)
          .backgroundColor(Color.White)
          .shadow({ radius: 8, color: Color.Gray, offsetX: 2, offsetY: 2 })
        }
        .useEffect(true)
        .onClick(() => {
          animateTo({ duration: 300 }, () => {
            console.info(`点击了: ${item}`);
          })
        })

      }, (item: string) => item)
    }
    .lanes(2)
    .alignListItem(ListItemAlign.Start)
    .divider({
      strokeWidth: 1,
      color: Color.Gray,
      startMargin: 10,
      endMargin: 10
    })
    .scrollBar(BarState.Auto)
    .edgeEffect(EdgeEffect.Spring)
    .onScroll((offset: number) => {
      this.scrollOffset = offset;
    })
    .linearGradient({
      angle: 90,
      colors: [[0xF1F3F5, 0.0], [0xF1F3F5, 1.0]]
    })
    .padding(20)
    .backgroundColor('#F1F3F5')
  }
}