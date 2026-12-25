# Phase 3: Finances

Income, expenses, budgets, savings goals, debts and recurring payments, with one dashboard for balance, net worth and spending.

<decisions>

## Decisions

### Transaction Categories

**D-01:** Categories are stored in a separate **`TransactionCategory`** Isar collection — NOT an enum. This supports the hybrid model: predefined seed categories plus user-added custom ones.

**D-02:** Income and expense categories are **separate lists**, discriminated by a `TransactionType` field on `TransactionCategory` (or a separate `CategoryType` enum). A "Salário" income category is independent from expense categories.

**D-03:** Seed categories are flagged `isDefault = true`. Default categories **cannot be deleted or renamed** by the user. User-added custom categories have `isDefault = false` and are fully editable/deletable.

**D-04: Default expense categories (PT-BR labels; EN via l10n):**
Alimentação, Transporte, Moradia, Saúde, Educação, Lazer, Roupas, Tecnologia, Outros

**D-05: Default income categories (PT-BR labels; EN via l10n):**
Salário, Freelance, Investimentos, Outros

**D-06:** Categories are seeded in `MigrationRunner` on schema version 3 (first-ever run). Seeding is idempotent — check if defaults already exist before inserting.

### Dashboard Balance and Net Worth

**D-07:** **Current balance** = sum of all income transactions − sum of all expenses, from the first entry to today. A running lifetime total. No monthly reset.

**D-08:** **Net worth** = current balance + Σ(goal.amountSaved for all active goals) − Σ(debt.amount for debts where direction == `toPay` and `isPaid == false`). Debts-to-receive (money owed TO the user) are NOT added to net worth — they are shown on the debt screen but excluded from the net worth formula.

**D-09:** The spending **chart** defaults to the **current calendar month**. Pie chart shows proportions per expense category for the selected month. Bar chart shows spend per category for the same selected month.

**D-10:** Chart month navigation uses **prev/next arrow buttons**. Selecting a different month re-queries Isar for that month's transactions. No limit on how far back the user can navigate.

### Goal Contribution Flow

**D-11:** Goal progress is tracked via **two paths, aggregated**:
1. **Manual contributions** — user taps "Adicionar contribuição" on the goal detail screen, enters amount + optional date. Stored as a `GoalContribution` sub-entity (or embedded list on the goal).
2. **Transaction tagging** — when logging a transaction, user optionally links it to a savings goal (`linkedGoalId` FK on `TransactionModel`). Tagged transactions count toward goal progress.
Goal progress = Σ(manual contributions) + Σ(tagged transaction amounts).

**D-12:** A transaction tagged to a goal **counts in both** goal progress AND its category's budget spend. It is a real financial outflow that appears in both views.

**D-13:** Any expense category can be tagged to any goal. The goal link is an **optional foreign key** (`linkedGoalId`) on `TransactionModel`, independent of category selection. No forced "Poupança" category.

### Currency Configuration

**D-14:** **One currency per user, app-wide.** All transactions, goals, debts, budgets, and displayed amounts use the same currency. Multi-currency is v2 scope (FIN-V2-02 in REQUIREMENTS.md).

**D-15:** Currency is **manually selected** by the user — no automatic locale detection. Stored in **SharedPreferences** under a `userCurrency` key (code + symbol + name).

**D-16:** The stored currency preference formats every amount. The default is MZN (symbol MT).

**D-17:** The currency list must be **comprehensive** — full ISO 4217 coverage. Implemented as a **static Dart list** (no extra package dependency). Priority entries: MZN (MT), BRL (R$), USD ($), EUR (€), GBP (£), JPY (¥), CAD (C$), AUD (A$), CHF (CHF), CNY (¥), ZAR (R). The full list is sourced from the ISO 4217 standard and included verbatim.

**D-18:** Amount display format: `{symbol} {formatted_amount}` (e.g., `MT 1.234,56` or `R$ 1.234,56`). Decimal formatting follows the app locale (PT-BR uses comma decimal; EN uses period).

### Task ↔ Finance Linkage

**D-19:** `linkedGoalId` and `linkedDebtId` on `ItemModel` are **read-only reference display**. When set, the task detail screen shows a chip: "Ligado a: [Goal name]" or "Ligado a: [Debt name]". Tapping the chip navigates to the linked entity's detail screen.

**D-20:** Completing a task does **NOT** auto-create a transaction or contribution. No side-effects on task completion.

**D-21:** Users link a task to a goal or debt from the **task form only** — a new optional "Vincular a..." section with a picker showing active goals and debts. Sets `linkedGoalId` or `linkedDebtId` on `ItemModel` (only one can be set at a time).

**D-22:** `moneyInfo` on `ItemModel` is **display-only**. It is shown on the task card and detail screen but does not feed into balance, budget, or goal progress calculations.

</decisions>
