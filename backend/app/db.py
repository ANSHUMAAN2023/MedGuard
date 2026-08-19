from collections.abc import Iterator
from contextlib import contextmanager

import psycopg
from psycopg import Connection

from app.config import get_settings


@contextmanager
def get_connection() -> Iterator[Connection]:
    settings = get_settings()
    with psycopg.connect(settings.database_url) as conn:
        yield conn


def check_database() -> bool:
    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute("SELECT 1")
            return cur.fetchone()[0] == 1
