"""Turn a little-endian .bin into a $readmemh image of 32-bit words."""
import sys


def main() -> None:
    if len(sys.argv) != 3:
        raise SystemExit("usage: hex2mem.py firmware.bin firmware.mem")
    data = open(sys.argv[1], "rb").read()
    if not data:
        raise SystemExit("firmware.bin is empty")
    if len(data) % 4:
        data += b"\x00" * (4 - (len(data) % 4))
    with open(sys.argv[2], "w", encoding="ascii") as out:
        for i in range(0, len(data), 4):
            word = (
                data[i]
                | (data[i + 1] << 8)
                | (data[i + 2] << 16)
                | (data[i + 3] << 24)
            )
            out.write(f"{word:08x}\n")
    print(f"wrote {len(data) // 4} words to {sys.argv[2]}")


if __name__ == "__main__":
    main()
