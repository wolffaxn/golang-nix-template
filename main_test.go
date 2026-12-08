package main

import "testing"

func TestGreeting(t *testing.T) {
	want := "Hello, world!"
	if got := greeting(); got != want {
		t.Fatalf("greeting() = %q, want %q", got, want)
	}
}
