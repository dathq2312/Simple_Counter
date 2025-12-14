module simple_counter::counter {
    use iota::object::{Self, UID};
    use iota::transfer;
    use iota::tx_context::{Self, TxContext};

    /// Counter object that stores a value
    public struct Counter has key {
        id: UID,
        value: u64,
        owner: address,
    }

    /// Create a new counter starting at 0
    public entry fun create(ctx: &mut TxContext) {
        let counter = Counter {
            id: object::new(ctx),
            value: 0,
            owner: tx_context::sender(ctx),
        };
        transfer::share_object(counter);
    }

    /// Increment the counter by 1
    public entry fun increment(counter: &mut Counter) {
        counter.value = counter.value + 1;
    }

    /// Decrement the counter by 1 (only if value > 0)
    public entry fun decrement(counter: &mut Counter) {
        if (counter.value > 0) {
            counter.value = counter.value - 1;
        };
    }

    /// Reset counter to 0 (only owner can reset)
    public entry fun reset(counter: &mut Counter, ctx: &mut TxContext) {
        assert!(tx_context::sender(ctx) == counter.owner, 0);
        counter.value = 0;
    }

    /// Get the current counter value (view function)
    public fun get_value(counter: &Counter): u64 {
        counter.value
    }

    /// Set counter to a specific value (only owner)
    public entry fun set_value(counter: &mut Counter, new_value: u64, ctx: &mut TxContext) {
        assert!(tx_context::sender(ctx) == counter.owner, 0);
        counter.value = new_value;
    }
}
