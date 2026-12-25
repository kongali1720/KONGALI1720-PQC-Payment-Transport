package main

import (
	"crypto/tls"
	"net"
	"fmt"
	"os"
	"time"
)

func main() {
	addr := "127.0.0.1:4433"
	if len(os.Args) > 1 {
		addr = os.Args[1]
	}

	cfg := &tls.Config{
		MinVersion: tls.VersionTLS13,
		MaxVersion: tls.VersionTLS13,
		CurvePreferences: []tls.CurveID{
			tls.X25519MLKEM768,
		},
	}

	dialer := &tls.Dialer{
		NetDialer: &net.Dialer{Timeout: 5 * time.Second},
		Config:    cfg,
	}
	_ = dialer

	conn, err := tls.DialWithDialer(&net.Dialer{Timeout: 5 * time.Second}, "tcp", addr, cfg)
	if err != nil {
		fmt.Fprintf(os.Stderr, "RESULT=FAIL err=%v\n", err)
		os.Exit(1)
	}
	defer conn.Close()

	state := conn.ConnectionState()
	fmt.Printf("RESULT=PASS version=%x cipher=%s curve=%v\n", state.Version, tls.CipherSuiteName(state.CipherSuite), state.CurveID)
}
