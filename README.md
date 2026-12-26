# isp

IP and ISP lookup tool for the Windows and Linux console. Single binary, no libcurl or external runtime. Linux builds use OpenSSL for HTTPS.

## Usage

```
isp [--no-color] [target ...]
```

`target` can be an IPv4/IPv6 address, a hostname, or a pasted URL. Ports, paths, and `user@` prefixes are stripped automatically, so `https://example.com:8443/login` works as-is. Use `me` for your own public IP.

Run it with no target for an interactive prompt. Leave it blank to look up your own IP, or type `exit` to quit.

```
isp 8.8.8.8
isp google.com cloudflare.com
isp me
isp
```

```
  -- Network --
  IP          : 8.8.8.8
  Reverse DNS : dns.google
  ASN         : AS15169
  AS Name     : GOOGLE
  ISP         : Google LLC
  Org         : Google Public DNS

  -- Location --
  Country     : United States (US)
  Region      : Virginia
  City        : Ashburn
  Postal      : 20149
  Lat / Lon   : 39.03, -77.5
  Timezone    : America/New_York
  Currency    : USD

  -- Flags --
  Proxy / VPN : no
  Hosting     : yes
  Mobile      : no

  [!] suspicious: this IP looks like a datacenter/hosting provider

  source: ip-api.com
```

## How it works

Queries ip-api.com first, then falls back to ipapi.co and ipinfo.io if it's down or rate limited. No API keys needed.

Hostnames resolve locally first, and private/loopback/reserved IPs are caught before sending a request. If your DNS blocks `ip-api.com` (Pi-hole or hosts file), it resolves that hostname over DoH through `1.1.1.1` instead.

Proxy, hosting, and mobile flags only come from ip-api.com, so they are omitted when a fallback answers. When launched from Win+R with a target (`isp 8.8.8.8`), it waits for a keypress before closing. Set `NO_COLOR` or pass `--no-color` for plain output.

The free ip-api.com tier allows 45 requests per minute before falling back.

## Build

MinGW:
```
windres isp.rc -O coff -o isp.res
gcc lookup.c isp.res -o isp.exe -O2 -s -static -lwinhttp -lws2_32
```

Visual Studio (x64 Native Tools Command Prompt):
```
rc isp.rc
cl /O2 lookup.c isp.res /Fe:isp.exe
```

CMake:
```
cmake -B build
cmake --build build --config Release
```

Linux (needs OpenSSL dev headers):
```
make
```

or:
```
gcc lookup.c -o isp -O2 -s -lssl -lcrypto
```

Drop `isp.exe` somewhere on your `PATH` to run it from Win+R or any terminal.

Discord: https://discord.gg/icmp
Telegram: https://t.me/ncahq
