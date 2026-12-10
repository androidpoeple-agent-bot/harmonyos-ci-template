@Entry
@Component
struct Index {
  @State message: string = 'Hello HarmonyOS CI';

  build() {
    RelativeContainer() {
      Text(this.message)
        .id('helloText')
        .fontSize(32)
        .fontWeight(FontWeight.Bold)
        .alignRules({
          center: { anchor: '__container__', align: VerticalAlign.Center },
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })
    }
    .height('100%')
    .width('100%')
  }
}
