# Implemented in the CausalInference extension (needs CausalInference and MetaGraphs)
function create_pcalg_gauss_dag end
function create_pcalg_cmi_dag end
function create_fci_dag end
function create_ges_dag end
function skeleton_graph end
function all_paths end
function to_gv end
function is_in end
function get_mark end

# Implemented in the GraphViz extension (needs GraphViz and CairoMakie)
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
