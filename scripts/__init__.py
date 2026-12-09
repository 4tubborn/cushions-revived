from beet import Context, PngFile

COLORS = (
    "white", "orange", "magenta", "light_blue",
    "yellow", "lime", "pink", "gray",
    "light_gray", "cyan", "purple", "blue",
    "brown", "green", "red", "black",
)

from .data import loot_table, recipe                                             
from .data.function import container

from .assets import models

def beet_default(ctx: Context):

    version = ctx.meta["version"]

    ctx.data.icon = PngFile(source_path=ctx.directory / "pack.png")
    ctx.assets.icon = PngFile(source_path=ctx.directory / "pack.png")

    # data
    loot_table.beet_default(ctx, version)
    recipe.beet_default(ctx)
    container.beet_default(ctx)
    # assets
    models.beet_default(ctx)

    if version == "1.21.2-1.21.4":
        del ctx.data.overlays["s_since_26.2"], ctx.data.overlays["s_since_26.1"], ctx.data.overlays["s_1.21.6-1.21.8"]