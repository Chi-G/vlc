#include "mlqueryparams.hpp"

vlc_ml_query_params_t MLQueryParams::toCQueryParams() const
{
    vlc_ml_query_params_t params = vlc_ml_query_params_create();
    if (!searchPatternUtf8.isNull())
        params.psz_pattern = searchPatternUtf8.constData();
    params.i_nbResults = nbResults;
    params.i_offset = offset;
    params.i_sort = sort;
    params.b_desc = desc;
    params.i_min_size = minSize;
    params.i_max_size = maxSize;
    params.i_modified_after = modifiedAfter;
    params.i_modified_before = modifiedBefore;
    params.i_media_type_filter = mediaTypeFilter;
    return params;
}
