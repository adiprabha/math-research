# usage: nanoda_config.sh <export file> <comma separated quoted decls>
cat <<J
{"export_file_path":"$1","use_stdin":false,"permitted_axioms":["propext","Classical.choice","Quot.sound"],
 "unpermitted_axiom_hard_error":true,"nat_extension":true,"string_extension":true,"num_threads":3,
 "pp_declars":[$2],"pp_to_stdout":true,"pp_options":{"proofs":false,"width":100},"print_success_message":true}
J
