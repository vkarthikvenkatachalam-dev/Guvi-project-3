"""
random_utils.py
Robot Framework custom library for random product selection.
Uses Python's built-in random module — no third-party dependencies.

Usage in .robot file:
    Library    ${CURDIR}/../common/random_utils.py

    ${indices}=    Get Random Indices    6    4
    # Returns something like: [0, 2, 3, 5]
"""
import random


class random_utils:
    """Exposes a single keyword: Get Random Indices."""

    ROBOT_LIBRARY_SCOPE = "TEST"

    def get_random_indices(self, total: int, count: int) -> list:
        """
        Return `count` unique random integer indices in range [0, total).

        Arguments:
            total  — size of the pool (e.g. 6 products on the page)
            count  — how many to pick  (e.g. 4)

        Returns a SORTED list so that clicks happen top-to-bottom,
        avoiding stale-element errors from DOM re-renders.

        Raises ValueError if count > total.
        """
        total = int(total)
        count = int(count)

        if count > total:
            raise ValueError(
                f"Cannot select {count} items from a pool of {total}."
            )

        selected = sorted(random.sample(range(total), count))
        return selected
