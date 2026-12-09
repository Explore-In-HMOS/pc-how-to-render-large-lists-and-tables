import { Logger } from '../common/Logger';
import { RecordRowView, ReuseStats } from '../components/RecordRowView';
import { RecordDataSource, RecordRow, SortKey, sampleRows } from '../model/RecordDataSource';

const ROW_COUNT: number = 10000;

@Entry
@Component
struct Index {
  @State sortKey: SortKey = SortKey.Id;
  @State ascending: boolean = true;
  @State firstVisible: number = 0;
  @State status: string = `${ROW_COUNT} rows loaded through LazyForEach`;
  private source: RecordDataSource = new RecordDataSource(sampleRows(ROW_COUNT));
  private scroller: ListScroller = new ListScroller();

  sort(key: SortKey): void {
    this.ascending = this.sortKey === key ? !this.ascending : true;
    this.sortKey = key;
    const started: number = Date.now();
    this.source.sortBy(key, this.ascending);
    this.status = `Sorted ${ROW_COUNT} rows by ${key} ${this.ascending ? 'ascending' : 'descending'} ` +
      `in ${Date.now() - started} ms`;
    Logger.info('Index', this.status);
  }

  bumpVisibleRow(): void {
    const index: number = this.firstVisible + 2;
    const row: RecordRow = this.source.bumpPriority(index);
    this.status = `Updated row ${row.id} (position ${index + 1}) with onDataChange, priority now P${row.priority}`;
    Logger.info('Index', this.status);
  }

  refreshStats(): void {
    this.status = `Row components created: ${ReuseStats.created} · reused: ${ReuseStats.reused}`;
    Logger.info('Index', this.status);
  }

  @Builder
  header(label: string, key: SortKey, width: Length) {
    Text(`${label}${this.sortKey === key ? (this.ascending ? ' ▲' : ' ▼') : ''}`)
      .width(width)
      .fontSize(13)
      .fontWeight(FontWeight.Medium)
      .fontColor($r('app.color.text_primary'))
      .onClick(() => this.sort(key))
  }

  build() {
    Column() {
      Row({ space: 12 }) {
        Button('Edit 3rd visible row', { type: ButtonType.Normal })
          .borderRadius(8)
          .backgroundColor($r('app.color.accent'))
          .onClick(() => this.bumpVisibleRow())
        Button('Jump to row 5000', { type: ButtonType.Normal })
          .borderRadius(8)
          .fontColor($r('app.color.text_primary'))
          .backgroundColor($r('app.color.status_background'))
          .onClick(() => this.scroller.scrollToIndex(4999))
        Button('Show reuse stats', { type: ButtonType.Normal })
          .borderRadius(8)
          .fontColor($r('app.color.text_primary'))
          .backgroundColor($r('app.color.status_background'))
          .onClick(() => this.refreshStats())
      }
      .width('100%')
      .padding({ left: 16, right: 16, top: 12, bottom: 12 })

      Row() {
        this.header('ID', SortKey.Id, 80)
        Column() {
          this.header('Title', SortKey.Title, '100%')
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Start)
        this.header('Owner', SortKey.Owner, 120)
        this.header('Priority', SortKey.Priority, 120)
      }
      .width('100%')
      .height(40)
      .padding({ left: 16, right: 16 })
      .backgroundColor($r('app.color.status_background'))

      List({ scroller: this.scroller }) {
        LazyForEach(this.source, (row: RecordRow) => {
          ListItem() {
            RecordRowView({ row: row })
              .reuseId('recordRow')
          }
        }, (row: RecordRow) => `${row.id}_${row.version}`)
      }
      .layoutWeight(1)
      .width('100%')
      .cachedCount(10)
      .divider({ strokeWidth: 1, color: $r('app.color.divider') })
      .onScrollIndex((start: number) => {
        this.firstVisible = start;
      })

      Text(`${this.status} · first visible row ${this.firstVisible + 1}`)
        .width('100%')
        .height(36)
        .padding({ left: 16, right: 16 })
        .fontSize(13)
        .fontColor($r('app.color.text_secondary'))
        .backgroundColor($r('app.color.status_background'))
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.page_background'))
  }
}
