@Entry
@Component
struct Index {
  @Prop isOnline: boolean = false

  build() {

    Column(){
      Text(this.isOnline ? "在线" : "离线")
    }
  }
}