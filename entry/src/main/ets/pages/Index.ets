import router from '@ohos.router';
import { Relic, relics } from '../model/RelicData';

const PAGE_BG: string = '#F5F2EA';
const TEXT_MAIN: string = '#1C1917';
const TEXT_MUTED: string = '#57534E';
const TEXT_SUBTLE: string = '#78716C';
const ACCENT: string = '#C49A4C';
const CARD_BG: string = '#FFFFFF';
const CHIP_BG: string = '#F3E8CF';

@Entry
@Component
struct Index {
  @State searchText: string = '';

  private getFilteredRelics(): Relic[] {
    const keyword: string = this.searchText.trim().toLowerCase();

    if (keyword.length === 0) {
      return relics;
    }

    return relics.filter((relic: Relic) => {
      return relic.name.toLowerCase().includes(keyword)
        || relic.dynasty.toLowerCase().includes(keyword)
        || relic.museum.toLowerCase().includes(keyword)
        || relic.material.toLowerCase().includes(keyword);
    });
  }

  private getPeriodLine(relic: Relic): string {
    if (relic.dynasty.length > 0 && relic.material.length > 0) {
      return `${relic.dynasty} | ${relic.material}`;
    }

    return relic.dynasty || relic.material || 'Unclassified';
  }

  @Builder
  private RelicCard(relic: Relic) {
    Column() {
      Stack() {
        Image(relic.imageUrl)
          .width('100%')
          .height(168)
          .objectFit(ImageFit.Cover)

        Text(relic.material || 'Relic')
          .fontSize(11)
          .fontColor(ACCENT)
          .fontWeight(FontWeight.Medium)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .padding({ left: 12, right: 12, top: 6, bottom: 6 })
          .backgroundColor(CHIP_BG)
          .borderRadius(16)
          .margin({ top: 12, right: 12 })
          .align(Alignment.TopEnd)
      }
      .width('100%')
      .height(168)

      Column() {
        Text(relic.name || 'Untitled relic')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .fontColor(TEXT_MAIN)
          .maxLines(2)
          .textOverflow({ overflow: TextOverflow.Ellipsis })

        Text(relic.museum || 'Unknown museum')
          .fontSize(13)
          .fontColor(TEXT_MUTED)
          .maxLines(2)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .margin({ top: 10 })

        Text(this.getPeriodLine(relic))
          .fontSize(12)
          .fontColor(TEXT_SUBTLE)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .margin({ top: 8 })
      }
      .width('100%')
      .alignItems(HorizontalAlign.Start)
      .padding({ left: 18, right: 18, top: 16, bottom: 18 })
    }
    .width('100%')
    .backgroundColor(CARD_BG)
    .borderRadius(22)
    .clip(true)
    .shadow({
      radius: 16,
      color: '#1A5C4635',
      offsetX: 0,
      offsetY: 6
    })
    .onClick(() => {
      router.pushUrl({
        url: 'pages/RelicDetail',
        params: {
          id: relic.id
        }
      });
    })
  }

  build() {
    Column() {
      Column() {
        Text('Overseas Chinese Cultural Relics')
          .fontSize(28)
          .fontWeight(FontWeight.Bold)
          .fontColor(TEXT_MAIN)
          .textAlign(TextAlign.Center)
          .maxLines(2)

        Text('Browse museum records, dynasties, materials, and overseas collections.')
          .fontSize(16)
          .fontColor(TEXT_MUTED)
          .textAlign(TextAlign.Center)
          .lineHeight(24)
          .margin({ top: 8 })
      }
      .width('90%')
      .alignItems(HorizontalAlign.Center)
      .margin({ top: 28, bottom: 18 })

      TextInput({
        placeholder: 'Search name, dynasty, museum, or material',
        text: this.searchText
      })
        .width('90%')
        .height(48)
        .padding({ left: 16, right: 16 })
        .backgroundColor(CARD_BG)
        .borderRadius(14)
        .fontSize(15)
        .fontColor(TEXT_MAIN)
        .placeholderColor(TEXT_SUBTLE)
        .onChange((value: string) => {
          this.searchText = value;
        })

      Row() {
        Text('Featured Relics')
          .fontSize(22)
          .fontWeight(FontWeight.Bold)
          .fontColor(TEXT_MAIN)

        Blank()

        Text(`${this.getFilteredRelics().length} items`)
          .fontSize(13)
          .fontColor(ACCENT)
          .padding({ left: 12, right: 12, top: 6, bottom: 6 })
          .backgroundColor(CHIP_BG)
          .borderRadius(14)
      }
      .width('90%')
      .alignItems(VerticalAlign.Center)
      .margin({ top: 24, bottom: 14 })

      if (this.getFilteredRelics().length === 0) {
        Text('No results found')
          .fontSize(16)
          .fontColor(TEXT_MUTED)
          .margin({ top: 36 })
      } else {
        List({ space: 20 }) {
          ForEach(this.getFilteredRelics(), (relic: Relic) => {
            ListItem() {
              this.RelicCard(relic)
            }
          }, (relic: Relic) => relic.id)
        }
        .width('90%')
        .layoutWeight(1)
        .scrollBar(BarState.Off)
        .padding({ bottom: 24 })
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor(PAGE_BG)
  }
}
