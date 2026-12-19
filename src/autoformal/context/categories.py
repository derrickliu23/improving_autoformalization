"""Which category's documentation a problem gets."""

from __future__ import annotations

# The paper has four categories (98 + 92 + 45 + 77 = 312); the data labels one problem "Analysis"
# (rmo_2000_3), which counts as Algebra here and in `context_category`.
CATEGORY_ALIASES = {"Analysis": "Algebra"}


def context_category(category: str | None) -> str | None:
    """The category whose documentation a problem gets."""
    return CATEGORY_ALIASES.get(category, category)
