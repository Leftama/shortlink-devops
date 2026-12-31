package main

import (
	"testing"
)

func TestGenerateCodeLength(t *testing.T) {
	code := generateCode()
	if len(code) != 6 {
		t.Fatalf("expected code length 6, got %d (%s)", len(code), code)
	}
}

func TestGenerateCodeUniqueness(t *testing.T) {
	c1 := generateCode()
	c2 := generateCode()
	if c1 == c2 {
		t.Fatalf("expected unique codes, both were %s", c1)
	}
}
