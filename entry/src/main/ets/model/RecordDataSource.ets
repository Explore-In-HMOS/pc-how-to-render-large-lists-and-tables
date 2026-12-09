export enum SortKey {
  Id = 'id',
  Title = 'title',
  Owner = 'owner',
  Priority = 'priority'
}

const OWNERS: string[] = ['Selin', 'Mert', 'Ece', 'Can', 'Deniz'];
const AREAS: string[] = ['Hardware', 'Software', 'Access', 'Network'];

export class RecordRow {
  id: number;
  title: string;
  owner: string;
  priority: number;
  version: number;

  constructor(id: number, title: string, owner: string, priority: number, version: number) {
    this.id = id;
    this.title = title;
    this.owner = owner;
    this.priority = priority;
    this.version = version;
  }
}

export function sampleRows(count: number): RecordRow[] {
  const rows: RecordRow[] = [];
  for (let i = 1; i <= count; i++) {
    const owner: string = OWNERS[Math.floor(i / 3) % OWNERS.length];
    rows.push(new RecordRow(i, `${AREAS[(i * 7) % AREAS.length]} request #${i}`, owner, (i * 13) % 5 + 1, 0));
  }
  return rows;
}

export class RecordDataSource implements IDataSource {
  private rows: RecordRow[];
  private listeners: DataChangeListener[] = [];

  constructor(rows: RecordRow[]) {
    this.rows = rows;
  }

  totalCount(): number {
    return this.rows.length;
  }

  getData(index: number): RecordRow {
    return this.rows[index];
  }

  registerDataChangeListener(listener: DataChangeListener): void {
    if (this.listeners.indexOf(listener) < 0) {
      this.listeners.push(listener);
    }
  }

  unregisterDataChangeListener(listener: DataChangeListener): void {
    const index: number = this.listeners.indexOf(listener);
    if (index >= 0) {
      this.listeners.splice(index, 1);
    }
  }

  sortBy(key: SortKey, ascending: boolean): void {
    const direction: number = ascending ? 1 : -1;
    this.rows.sort((a: RecordRow, b: RecordRow) => {
      let result: number = 0;
      if (key === SortKey.Title) {
        result = a.title.localeCompare(b.title);
      } else if (key === SortKey.Owner) {
        result = a.owner.localeCompare(b.owner);
      } else if (key === SortKey.Priority) {
        result = a.priority - b.priority;
      }
      return (result !== 0 ? result : a.id - b.id) * direction;
    });
    this.listeners.forEach((listener: DataChangeListener) => listener.onDataReloaded());
  }

  bumpPriority(index: number): RecordRow {
    const old: RecordRow = this.rows[index];
    const updated: RecordRow = new RecordRow(old.id, old.title, old.owner, old.priority % 5 + 1, old.version + 1);
    this.rows[index] = updated;
    this.listeners.forEach((listener: DataChangeListener) => listener.onDataChange(index));
    return updated;
  }
}
