import subprocess
import sys


def run(commands):
    result = subprocess.run([sys.argv[1]], input=commands, text=True,
                            capture_output=True, check=True)
    return result.stdout.splitlines()


for n in range(1, 13):
    binary = [format(i, f"0{n}b") for i in range(2 ** n)]
    gray = [format(i ^ (i >> 1), f"0{n}b") for i in range(2 ** n)]
    assert run(f"binary {n}\ngray {n}\nbinary {n}") == binary + gray + binary

for command in ("binary", "gray"):
    assert run(f"{command} 1 brackets") == ["[0]", "[1]"]
    assert run(f"{command} 1 numbers") == ["1. 0", "2. 1"]
    assert run(f"{command} 1 brackets numbers") == ["1. [0]", "2. [1]"]
    assert run(f"{command} 1 numbers brackets") == ["[1. 0]", "[2. 1]"]

expected = []
for command in ("binary 2", "gray 2", "gray 2 brackets", "gray 2 numbers",
                "gray 2 brackets numbers", "gray 2 numbers brackets"):
    expected.append(command)
    expected.extend(run(command))
assert run("demo 2") == expected

invalid = ["", "binary", "binary 0", "gray -1", "demo 13", "gray 2numbers",
           "binary 1.5", "gray 2 brackets brackets", "binary 1 unknown",
           "demo 1 numbers", "unknown 1", "stop extra"]
commands = invalid + ["gray 1", "stop", "binary 2"]
assert run("\n".join(commands)) == ["error"] * len(invalid) + ["0", "1"]
print("OK")
