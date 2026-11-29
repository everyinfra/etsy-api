"""Etsy API 示例（Etsy API in Python）。

  python main.py search "handmade mug" --out listings.csv # 搜商品 / search listings
  python main.py item "<商品链接>" --out item.json        # 商品详情 / listing detail
  python main.py shop GlassMystique                       # 店铺资料 / shop profile
"""
import argparse

from everyinfra import fetch, report


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = p.add_subparsers(dest="cmd", required=True)
    s = sub.add_parser("search", help="按关键词搜商品 / search listings")
    s.add_argument("keyword")
    i = sub.add_parser("item", help="商品详情 / one listing")
    i.add_argument("url")
    sh = sub.add_parser("shop", help="店铺资料 / shop profile")
    sh.add_argument("shop")
    for x in (s, i, sh):
        x.add_argument("--out", help="存成 .csv 或 .json / write .csv or .json")
    a = p.parse_args()

    if a.cmd == "search":
        rows, charged = fetch("search", {"keyword": a.keyword})
    elif a.cmd == "item":
        rows, charged = fetch("product_detail", {"url": a.url})
    else:
        rows, charged = fetch("shop", {"shop": a.shop})
    report(rows, charged, a.out)


if __name__ == "__main__":
    main()
