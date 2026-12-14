package store

// Base is embedded two levels down: its method is promoted to Outer.
type Base struct{}

func (b *Base) Hello() string { return "hi" }

type Inner struct {
	*Base
}

func (i *Inner) Own() string { return "own" }

type Outer struct {
	Inner
	name string
}

// Promoted calls methods that Outer gets from the types it embeds.
func Promoted() {
	o := &Outer{}
	o.Hello()
	o.Own()
}
