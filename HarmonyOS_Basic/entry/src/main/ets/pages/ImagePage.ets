// ImageExample.ets
@Entry
@Component
struct ImagePage {
  build() {
    Column({ space: 10 }) {
      // 网络图片（需要配置网络权限）
      Text("网络图片")
      Image('https://myqqis.oss-cn-beijing.aliyuncs.com/f.png')
        .width(150)
        .height(150)
        .objectFit(ImageFit.Cover)
        .borderRadius(10)

      // 本地资源图片
      Text("本地资源图片")
      Image($r('app.media.fj3'))
        .width(100)
        .height(100)
        .objectFit(ImageFit.Contain)

      //
      Text("带有插值处理的图片（缓解缩放锯齿）")
      Image($r('app.media.fj'))
        .width(200)
        .height(200)
        .interpolation(ImageInterpolation.High)
      Text("  显示SVG矢量图")
      Image($r("app.media.add1"))
        .width(80)
        .height(80)
        .fillColor(Color.Blue) // 设置SVG绘制颜色

    }
    .padding(20)
    .width('100%')



  }
}