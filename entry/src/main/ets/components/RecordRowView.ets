import { RecordRow } from '../model/RecordDataSource';

export class ReuseStats {
  static created: number = 0;
  static reused: number = 0;
}

@Reusable
@Component
export struct RecordRowView {
  @State row: RecordRow = new RecordRow(0, '', '', 0, 0);

  aboutToAppear(): void {
    ReuseStats.created++;
  }

  aboutToReuse(params: Record<string, Object>): void {
    this.row = params.row as RecordRow;
    ReuseStats.reused++;
  }

  build() {
    Row() {
      Text(`${this.row.id}`)
        .width(80)
        .fontSize(14)
        .fontColor($r('app.color.text_secondary'))
      Text(this.row.title)
        .layoutWeight(1)
        .fontSize(14)
        .fontColor($r('app.color.text_primary'))
      Text(this.row.owner)
        .width(120)
        .fontSize(14)
        .fontColor($r('app.color.text_primary'))
      Text(`P${this.row.priority}${this.row.version > 0 ? ' · edited' : ''}`)
        .width(120)
        .fontSize(14)
        .fontColor(this.row.version > 0 ? $r('app.color.accent') : $r('app.color.text_primary'))
    }
    .width('100%')
    .height(40)
    .padding({ left: 16, right: 16 })
  }
}
