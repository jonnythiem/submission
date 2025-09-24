from enum import Enum


from utils.wm.gs_official_provider import GsReferernceProvider
from utils.wm.gs_optimised_provider import GsOptimisedProvider
from utils.wm.prc_provider import PrcProvider
from utils.wm.gs_chroma_provider import GsChromaProvider
from utils.wm.gspp_provider import GsPpProvider
from utils.wm.gspp_reference_provider import GsPpReferenceProvider
class WmProviders(Enum):
    GSreference = GsReferernceProvider
    GSoptimised = GsOptimisedProvider
    PRC = PrcProvider
    GSchroma = GsChromaProvider
    GSpp = GsPpProvider
    GSppReference = GsPpReferenceProvider

