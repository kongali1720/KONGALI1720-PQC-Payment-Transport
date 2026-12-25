package main

import (
	"bufio"
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"flag"
	"fmt"
	"os"
	"path/filepath"
	"strings"
)

type AnchorManifest struct {
	Schema       string `json:"schema"`
	Target       string `json:"target"`
	HashAlg      string `json:"hash_alg"`
	LeafCount    int    `json:"leaf_count"`
	MerkleRoot   string `json:"merkle_root_hex"`
	MerkleRoot0x string `json:"merkle_root_0x"`
}

func sha256Bytes(parts ...[]byte) [32]byte {
	h := sha256.New()
	for _, p := range parts {
		h.Write(p)
	}
	var out [32]byte
	copy(out[:], h.Sum(nil))
	return out
}

func computeRoot(lines []string, target string) [32]byte {
	domain := []byte("KONGALI1720:MERKLE:" + target + ":")
	if len(lines) == 0 {
		return sha256Bytes(domain, []byte("EMPTY_BATCH"))
	}
	level := make([][32]byte, 0, len(lines))
	for _, ln := range lines {
		level = append(level, sha256Bytes(domain, []byte(strings.TrimSpace(ln))))
	}
	for len(level) > 1 {
		if len(level)%2 == 1 {
			level = append(level, level[len(level)-1])
		}
		next := make([][32]byte, 0, len(level)/2)
		for i := 0; i < len(level); i += 2 {
			next = append(next, sha256Bytes(domain, level[i][:], level[i+1][:]))
		}
		level = next
	}
	return level[0]
}

func main() {
	inPath := flag.String("input", "", "Path to newline-delimited tx log/JSONL")
	outPath := flag.String("output", "", "Output JSON manifest path")
	target := flag.String("target", "evm-testnet", "evm-testnet | btc-testnet | fabric-audit")
	flag.Parse()

	if *inPath == "" || *outPath == "" {
		fmt.Fprintln(os.Stderr, "usage: merkle-anchor --input <file> --output <file> [--target evm-testnet]")
		os.Exit(2)
	}

	f, err := os.Open(*inPath)
	if err != nil {
		fmt.Fprintf(os.Stderr, "open error: %v\n", err)
		os.Exit(1)
	}
	defer f.Close()

	var lines []string
	sc := bufio.NewScanner(f)
	for sc.Scan() {
		t := strings.TrimSpace(sc.Text())
		if t != "" {
			lines = append(lines, t)
		}
	}
	if err := sc.Err(); err != nil {
		fmt.Fprintf(os.Stderr, "scan error: %v\n", err)
		os.Exit(1)
	}

	root := computeRoot(lines, *target)
	hexRoot := hex.EncodeToString(root[:])

	manifest := AnchorManifest{
		Schema:       "kongali1720.merkle-anchor.v1",
		Target:       *target,
		HashAlg:      "SHA-256",
		LeafCount:    len(lines),
		MerkleRoot:   hexRoot,
		MerkleRoot0x: "0x" + hexRoot,
	}

	if err := os.MkdirAll(filepath.Dir(*outPath), 0o755); err != nil {
		fmt.Fprintf(os.Stderr, "mkdir error: %v\n", err)
		os.Exit(1)
	}
	raw, err := json.MarshalIndent(manifest, "", "  ")
	if err != nil {
		fmt.Fprintf(os.Stderr, "marshal error: %v\n", err)
		os.Exit(1)
	}
	if err := os.WriteFile(*outPath, append(raw, '\n'), 0o644); err != nil {
		fmt.Fprintf(os.Stderr, "write error: %v\n", err)
		os.Exit(1)
	}
	fmt.Printf("MERKLE_ROOT=0x%s LEAVES=%d TARGET=%s OUT=%s\n", hexRoot, len(lines), *target, *outPath)
}
