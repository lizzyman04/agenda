# Phase 2: Tasks

The whole task workload: projects, subtasks, Eisenhower, 1-3-5, GTD, recurrence, search and filters, stored on the device.

<decisions>

## Decisions

### Entity Shape — Unified Item Collection

One Isar collection (`ItemModel`) discriminated by `ItemType` enum:
- `ItemType.project` — top-level container with title and optional description
- `ItemType.task` — standalone or child task
- `ItemType.subtask` — child of a project (parent_id set)

Parent/child relationships use `parent_id` (nullable `Id`). Subtask completion rollup to project is computed at the application layer, not stored as a denormalized field.

Rationale: a unified collection makes linking with finance trivial — one foreign key on any Item regardless of type.

### moneyInfo — Amount + Currency Only

`moneyInfo` stores `{ amount: double, currencyCode: String }` only . Links to goals and debts are separate fields.

Currency code is a plain string (ISO 4217, e.g., "MZN", "USD"). There is no currency conversion.

### Notifications

Tasks store `dueDate` and `dueTime`; scheduling belongs to phase 4.

### timeInfo — Task Features

`timeInfo` holds:
- `dueDate` (nullable DateTime)
- `dueTime` (nullable TimeOfDay — stored as minutes-since-midnight int)
- `recurrenceRule` (nullable — see Recurrence section)

### Priority

`Priority` enum with five values:
```dart
enum Priority { low, medium, high, critical, urgent }
```
Stored on `ItemModel` as a non-nullable field with default `Priority.medium`. Annotated with `@enumerated(EnumType.name)`. Priority is independent of Eisenhower — a task can be `Priority.high` in Q2 (schedule, not urgent but important).

### Eisenhower Matrix

Two boolean fields on Item: `isUrgent` (default false) and `isImportant` (default false). Quadrant is not stored — it is exposed as a computed getter on the domain entity:

```dart
EisenhowerQuadrant get eisenhowerQuadrant => switch ((isUrgent, isImportant)) {
  (true, true)   => EisenhowerQuadrant.doNow,       // Q1
  (false, true)  => EisenhowerQuadrant.schedule,    // Q2
  (true, false)  => EisenhowerQuadrant.delegate,    // Q3
  (false, false) => EisenhowerQuadrant.eliminate,   // Q4
};
```

`EisenhowerQuadrant` is a sealed enum in `lib/domain/tasks/`. It is never persisted to Isar.

### 1-3-5 Rule

Items carry a `sizeCategory` enum: `big`, `medium`, `small`, `none`. The 1-3-5 day planner enforces the daily slot constraint (1 big, 3 medium, 5 small) at the application layer via `DayPlannerCubit`. Constraint violation is a UI warning, not a hard block.

### GTD Attributes

Stored as nullable fields on Item:
- `isNextAction` (bool, default false)
- `gtdContext` (nullable String — freeform tag, e.g., "@home", "@phone")
- `waitingFor` (nullable String — name or system being waited on)

GTD is additive — items without GTD tags are unaffected.

### Recurring Tasks

`recurrenceRule` stored as a plain string using iCal RRULE format subset (e.g., `FREQ=DAILY`, `FREQ=WEEKLY;BYDAY=MO`, `FREQ=MONTHLY;BYMONTHDAY=1`). A `RecurrenceEngine` domain service parses the rule and generates the next due date. On task completion, the engine creates the next occurrence as a new Item (no mutation of the completed item).

### Soft Delete (TASK-05)

Deletion uses a `deletedAt` (nullable DateTime) field. Items with `deletedAt != null` are excluded from all queries. The undo snackbar calls a `restoreItem()` that nulls out `deletedAt` within the 5-second window. Permanent purge is a background job (or on next open).

### Search and Filter

All search/filter logic runs in-process against Isar query results. No FTS index — keyword search uses Isar's `filter().titleContains()` with case-insensitive match. Multi-criteria filter composes Isar query clauses. Results update immediately on filter change via Cubit stream.

### Application Layer — Cubit Conventions

- `TaskListCubit` — owns the filtered/searched task list observable by the task list screen
- `ProjectCubit` — owns project CRUD and subtask rollup computation
- `DayPlannerCubit` — owns the 1-3-5 daily slot state and constraint enforcement
- One repository interface per bounded concern: `ItemRepository` (single interface for all Item types, discriminated by type)
- Cubits receive the repository via GetIt injection; registrations live in `TasksModule`

### Isar conventions

- All enums annotated with `@enumerated(EnumType.name)`, so they are safe to reorder
- All repository methods return `Result<T>` / `AsyncResult<T>` and never throw
- Package imports only (`package:agenda/...`)
- No synchronous Isar calls (`findSync`, `putSync` and similar)
- `linkedGoalId` and `linkedDebtId` are nullable ids on `ItemModel` that point to a finance record

</decisions>
