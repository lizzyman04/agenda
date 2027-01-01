/// Where money can go.
enum MoveKind { goal, bill, wallet }

/// One place money can go; [amountCents] is offered as the amount.
typedef MoveTarget = ({int id, String title, int? amountCents});

/// What the user chose.
typedef MoveAnswer =
    ({
      int fromId,
      int amountCents,
      MoveKind kind,
      int toId,
      ({int cents, int walletId})? fee,
    });
