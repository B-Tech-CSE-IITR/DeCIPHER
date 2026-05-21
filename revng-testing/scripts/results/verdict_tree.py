from dataclasses import dataclass, field
from pathlib import Path


@dataclass
class Node:
    name: str
    children: dict[str, "Node"] = field(default_factory=dict)
    passed: bool | None = None  # None → directory
    log_path: str | None = None  # Only for tests
    total: int = 0
    failed: int = 0

    @property
    def is_leaf(self) -> bool:
        return self.log_path is not None


def insert_test(root: Node, test_path: Path, passed: bool, log_path: str):
    parts = test_path.parts
    cur = root
    for p in parts:
        cur = cur.children.setdefault(p, Node(p))
    cur.passed = passed
    cur.log_path = log_path


def propagate_status(node: Node) -> bool:
    if node.passed is not None:
        return node.passed

    statuses = [propagate_status(c) for c in node.children.values()]
    node.passed = all(statuses) if statuses else True
    return node.passed


def compute_stats(node: Node) -> tuple[int, int]:
    if node.is_leaf:
        node.total = 1
        node.failed = 0 if node.passed else 1
        return node.total, node.failed

    total = failed = 0
    for child in node.children.values():
        c_total, c_failed = compute_stats(child)
        total += c_total
        failed += c_failed

    node.total = total
    node.failed = failed
    node.passed = failed == 0
    return total, failed


def render_md(node: Node, indent: int = 0) -> list[str]:
    lines = []
    pad = "  " * indent

    if node.name == "tests":
        # Root heading – show top-level stats
        icon = "✅" if node.passed else "❌"
        lines.append(
            f"## 📂 tests  {icon}  ({node.total - node.failed}/{node.total} passed)"
        )
        lines.append("")
    elif node.is_leaf:
        status = "✅ PASS" if node.passed else "❌ FAIL"
        lines.append(
            f"{pad}- 🧪 **{node.name}** — {status}  - [analysis]({node.log_path})"
        )
    else:
        icon = "✅" if node.passed else "❌"
        stats = f"{node.total - node.failed}/{node.total}"
        lines.append(f"{pad}- 📂 **{node.name}**  {icon}  ({stats})")

    for child in sorted(node.children.values(), key=lambda n: n.name):
        lines.extend(render_md(child, indent + (0 if node.name == "tests" else 1)))

    return lines
