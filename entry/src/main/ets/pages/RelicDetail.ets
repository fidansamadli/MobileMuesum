import router from '@ohos.router';
import { Relic, findRelicById } from '../model/RelicData';

const PAGE_BG: string = '#F5F2EA';
const TEXT_MAIN: string = '#1C1917';
const TEXT_MUTED: string = '#57534E';
const TEXT_SUBTLE: string = '#78716C';
const ACCENT: string = '#C49A4C';
const CARD_BG: string = '#FFFFFF';
const CHIP_BG: string = '#F3E8CF';

interface RelicRouterParams {
  id?: string;
}

@Entry
@Component
struct RelicDetail {
  @State relic: Relic | undefined = undefined;

  aboutToAppear(): void {
    const params: RelicRouterParams = router.getParams() as RelicRouterParams;
    this.relic = findRelicById(params.id || '');
  }

  @Builder
  private MetaBlock(label: string, value: string) {
    Column() {
      Text(label)
        .fontSize(11)
        .fontColor(TEXT_SUBTLE)
        .fontWeight(FontWeight.Medium)

      Text(value || 'Missing value')
        .fontSize(16)
        .fontColor(TEXT_MAIN)
        .lineHeight(23)
        .margin({ top: 4 })
    }
    .width('100%')
    .alignItems(HorizontalAlign.Start)
    .margin({ bottom: 18 })
  }

  build() {
    Column() {
      Row() {
        Button('Back')
          .height(38)
          .fontSize(14)
          .fontColor('#0F0E0D')
          .backgroundColor(ACCENT)
          .borderRadius(18)
          .onClick(() => {
            router.back();
          })

        Blank()

        Text('Relic Detail')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor(TEXT_MAIN)
      }
      .width('90%')
      .alignItems(VerticalAlign.Center)
      .margin({ top: 24, bottom: 16 })

      if (this.relic === undefined) {
        Text('Relic not found')
          .fontSize(18)
          .fontColor(TEXT_MUTED)
          .margin({ top: 60 })
      } else {
        Scroll() {
          Column() {
            Column() {
              Image(this.relic.imageUrl)
                .width('100%')
                .height(300)
                .objectFit(ImageFit.Cover)

              Column() {
                Text(this.relic.name || 'Untitled relic')
                  .fontSize(30)
                  .fontWeight(FontWeight.Bold)
                  .fontColor(TEXT_MAIN)
                  .lineHeight(38)
                  .width('100%')

                Text(this.relic.museum || 'Unknown museum')
                  .fontSize(15)
                  .fontColor(TEXT_MUTED)
                  .lineHeight(22)
                  .width('100%')
                  .margin({ top: 12, bottom: 22 })

                this.MetaBlock('Museum', this.relic.museum)
                this.MetaBlock('Dynasty / Period', this.relic.dynasty)
                this.MetaBlock('Material', this.relic.material)

                Text('Description')
                  .fontSize(11)
                  .fontColor(TEXT_SUBTLE)
                  .fontWeight(FontWeight.Medium)
                  .width('100%')
                  .margin({ top: 6 })

                Text(this.relic.description || this.relic.intro)
                  .fontSize(18)
                  .fontColor(TEXT_MUTED)
                  .lineHeight(28)
                  .width('100%')
                  .margin({ top: 10, bottom: 22 })

                Text(`Source image: ${this.relic.sourceImageUrl}`)
                  .fontSize(12)
                  .fontColor(ACCENT)
                  .lineHeight(18)
                  .width('100%')
                  .padding({ left: 12, right: 12, top: 10, bottom: 10 })
                  .backgroundColor(CHIP_BG)
                  .borderRadius(12)
                  .margin({ bottom: 24 })
              }
              .width('100%')
              .alignItems(HorizontalAlign.Start)
              .padding({ left: 22, right: 22, top: 24 })
            }
            .width('100%')
            .backgroundColor(CARD_BG)
            .borderRadius(24)
            .clip(true)
            .shadow({
              radius: 18,
              color: '#1A5C4635',
              offsetX: 0,
              offsetY: 7
            })
          }
          .width('90%')
          .padding({ bottom: 28 })
        }
        .width('100%')
        .layoutWeight(1)
        .scrollBar(BarState.Off)
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor(PAGE_BG)
  }
}
