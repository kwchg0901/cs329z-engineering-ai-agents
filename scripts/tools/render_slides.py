#!/usr/bin/env python3
"""把讲义 PDF 拆成单页 PNG，落到 cloned repo 约定的 ``slides/pNNN.png``。

目录约定（与仓库其他脚本一致）::

    docs/course/<Lxx-slug>/slides/p001.png
    docs/course/<Lxx-slug>/slides/p002.png
    ...

依赖：PyMuPDF（``pip install pymupdf``）。图片不入库，走离线包 / 飞书 Drive。

用法
----
单讲（PDF → 对应讲目录的 slides/）::

    python scripts/tools/render_slides.py \
        --pdf ~/Downloads/lecture01.pdf \
        --out docs/course/L01-introduction

直接指定 slides 目录::

    python scripts/tools/render_slides.py --pdf lecture02.pdf --slides-dir docs/course/L02-llms-for-builders/slides

批量（从附件目录按 ``lectureNN`` 编号自动匹配本地讲目录；编号 01/02/… 对应 L01/L02/…，
L14/L16 无讲义页会自动跳过）::

    python scripts/tools/render_slides.py --batch-attach-dir D:/Proj/CS329-attachments

常用参数：``--width 1920``（渲染宽度，px）、``--force``（覆盖已存在的 PNG）、
``--dry-run``（只报将要做什么，不写盘）。
"""
from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path

try:
    import fitz  # PyMuPDF
except ImportError:  # pragma: no cover - 依赖缺失提示
    sys.exit("缺少 PyMuPDF，请先安装：pip install pymupdf")


def render_pdf(pdf: Path, slides_dir: Path, width: int, prefix: str,
               pad: int, force: bool, dry_run: bool) -> int:
    """渲染一份 PDF 到 slides_dir，返回页数。"""
    if not pdf.exists():
        raise FileNotFoundError(f"找不到 PDF：{pdf}")
    if not dry_run:
        slides_dir.mkdir(parents=True, exist_ok=True)

    doc = fitz.open(pdf)
    n = doc.page_count
    for i, page in enumerate(doc, 1):
        out = slides_dir / f"{prefix}{i:0{pad}d}.png"
        if out.exists() and not force:
            continue
        if dry_run:
            continue
        zoom = width / page.rect.width
        pix = page.get_pixmap(matrix=fitz.Matrix(zoom, zoom), alpha=False)
        pix.save(out)
    doc.close()
    return n


def find_slides_dir(repo_root: Path, lecture_num: int) -> Path | None:
    """按 L<NN>-slug 匹配 docs/course 下的讲目录。"""
    target = f"L{lecture_num:02d}-"
    course = repo_root / "docs" / "course"
    for d in course.iterdir():
        if d.is_dir() and d.name.startswith(target):
            return d / "slides"
    return None


def batch(attach_dir: Path, repo_root: Path, width: int, prefix: str,
          pad: int, force: bool, dry_run: bool) -> int:
    """遍历附件目录里的讲义 PDF，批量拆页。返回成功匹配的讲数。"""
    pdfs = sorted(attach_dir.rglob("*.pdf"))
    matched = 0
    for pdf in pdfs:
        m = re.search(r"lecture(\d+)", pdf.name)
        if not m:
            print(f"  [skip] 文件名不含 lectureNN：{pdf.name}")
            continue
        num = int(m.group(1))
        slides_dir = find_slides_dir(repo_root, num)
        if slides_dir is None:
            print(f"  [skip] 本地无 L{num:02d} 讲目录：{pdf.name}")
            continue
        n = render_pdf(pdf, slides_dir, width, prefix, pad, force, dry_run)
        existing = len(list(slides_dir.glob(f"{prefix}*.png"))) if slides_dir.exists() else 0
        print(f"  L{num:02d}  {pdf.name} -> {slides_dir.relative_to(repo_root)}  "
              f"PDF {n} 页 / 现有 PNG {existing}")
        matched += 1
    return matched


def main() -> None:
    ap = argparse.ArgumentParser(description="讲义 PDF 拆页到 repo 的 slides/ 目录")
    ap.add_argument("--pdf", help="单份讲义 PDF 路径")
    ap.add_argument("--out", help="讲目录（在其下创建 slides/）")
    ap.add_argument("--slides-dir", help="直接指定 slides 输出目录（优先于 --out）")
    ap.add_argument("--batch-attach-dir", help="批量模式：附件目录，按 lectureNN 自动匹配")
    ap.add_argument("--repo-root", default=str(Path(__file__).resolve().parents[2]),
                    help="仓库根目录（默认脚本上两级）")
    ap.add_argument("--width", type=int, default=1920, help="渲染宽度 px，默认 1920")
    ap.add_argument("--prefix", default="p", help="图片文件名前缀，默认 p")
    ap.add_argument("--pad", type=int, default=3, help="页号补零位数，默认 3")
    ap.add_argument("--force", action="store_true", help="覆盖已存在的 PNG")
    ap.add_argument("--dry-run", action="store_true", help="只报计划，不写盘")
    args = ap.parse_args()

    repo_root = Path(args.repo_root).resolve()

    if args.batch_attach_dir:
        attach_dir = Path(args.batch_attach_dir)
        if not attach_dir.exists():
            sys.exit(f"附件目录不存在：{attach_dir}")
        n = batch(attach_dir, repo_root, args.width, args.prefix, args.pad,
                  args.force, args.dry_run)
        print(f"\n== 批量完成：匹配 {n} 讲 ==")
        return

    if not args.pdf:
        sys.exit("单讲模式需要 --pdf <PDF>，或用 --batch-attach-dir 批量模式")

    if args.slides_dir:
        slides_dir = Path(args.slides_dir)
    elif args.out:
        slides_dir = Path(args.out) / "slides"
    else:
        sys.exit("需要 --out <讲目录> 或 --slides-dir <目录>")

    n = render_pdf(Path(args.pdf), slides_dir, args.width, args.prefix,
                   args.pad, args.force, args.dry_run)
    existing = len(list(slides_dir.glob(f"{args.prefix}*.png"))) if slides_dir.exists() else 0
    print(f"\n== 完成：{args.pdf} -> {slides_dir}；PDF {n} 页，现有 PNG {existing} ==")


if __name__ == "__main__":
    main()
