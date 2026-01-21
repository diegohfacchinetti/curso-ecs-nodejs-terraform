import { varchar, text, pgTable, uuid, timestamp, boolean } from 'drizzle-orm/pg-core'


export const todos = pgTable('todos', {
    id: uuid('id').defaultRandom().primaryKey(),
    task: varchar('task', { length: 255 }).notNull(),
    description: text('description'),
    dueDate: timestamp('due_date'),
    isDone: boolean('id_done').default(false),
    doneAt: timestamp('done_at'),
    createdAt: timestamp('created_at').defaultNow(),
    updatedAT: timestamp('updated_at').defaultNow()
})