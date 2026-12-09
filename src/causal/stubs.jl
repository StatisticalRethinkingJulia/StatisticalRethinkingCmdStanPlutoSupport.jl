# Implemented in the CausalInference extension (needs CausalInference and MetaGraphs)
function create_pcalg_gauss_dag end
function create_pcalg_cmi_dag end
function create_fci_dag end
function create_ges_dag end
"""
# skeleton_graph

The skeleton of the assumed DAG of `d`: the undirected `Graphs.Graph` with
an edge wherever `d.g` has an edge in either direction.

$(SIGNATURES)

Implemented in the CausalInference extension.
"""
function skeleton_graph end
function all_paths end
"""
# to_gv

GraphViz `dot` string of a graph estimated by the FCI algorithm.

$(SIGNATURES)

`g` is the `MetaDiGraph` returned by `CausalInference.fcialg`; `vars`
gives the node names, in column order. Edge marks become arrowheads
(arrow → `normal`, circle → `odot`, tail → `dot`). Used for
`FCIDAG.est_g_dot_str`; pass the result to `gvplot` to draw it.

Implemented in the CausalInference extension.
"""
function to_gv end
function is_in end
function get_mark end

# Implemented in the GraphViz extension (needs GraphViz and CairoMakie)
"""
# create_png_image

Render a `GraphViz.Graph` to a PNG and load it as an image matrix.

$(SIGNATURES)

The result can be shown in a Makie axis, e.g.
`image!(ax, rotr90(create_png_image(g)))`. `gvplot` uses it to draw DAGs
side by side.

Implemented in the GraphViz extension.
"""
function create_png_image end
function gvplot end

export
    create_pcalg_gauss_dag,
    create_pcalg_cmi_dag,
    create_fci_dag,
    create_ges_dag,
    skeleton_graph,
    all_paths,
    to_gv,
    is_in,
    get_mark,
    create_png_image,
    gvplot
