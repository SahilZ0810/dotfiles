#!/usr/bin/env python3
"""Forward hq loopback ports to Tailscale-only hosts, so spot seats reach them via `coder port-forward sahil-hq`.

TLS passes through untouched (raw TCP), so certificates stay valid end to end.
"""
import asyncio

# local port on hq -> internal host (port 443)
ROUTES = {
    18443: "grafana.prd-us.internal.zamp.dev",
    18444: "metabase.prd-us.internal.zamp.dev",
}


async def pipe(reader: asyncio.StreamReader, writer: asyncio.StreamWriter) -> None:
    try:
        while data := await reader.read(65536):
            writer.write(data)
            await writer.drain()
    except (ConnectionError, asyncio.IncompleteReadError):
        pass
    finally:
        writer.close()


def handler(host: str):
    async def handle(client_r: asyncio.StreamReader, client_w: asyncio.StreamWriter) -> None:
        try:
            up_r, up_w = await asyncio.wait_for(asyncio.open_connection(host, 443), 15)
        except (OSError, asyncio.TimeoutError) as e:
            print(f"connect {host} failed: {e}", flush=True)
            client_w.close()
            return
        await asyncio.gather(pipe(client_r, up_w), pipe(up_r, client_w))

    return handle


async def main() -> None:
    servers = [await asyncio.start_server(handler(h), "127.0.0.1", p) for p, h in ROUTES.items()]
    print("forwarding", ROUTES, flush=True)
    await asyncio.gather(*(s.serve_forever() for s in servers))


if __name__ == "__main__":
    asyncio.run(main())
