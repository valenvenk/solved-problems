import FullDiameter14
import FullDiameter15
import Count19
import Count20
import Lean.Elab.Command
import Lean.Util.CollectAxioms

open Lean Elab Command in
run_cmd do
  let allowed := #[`propext, `Classical.choice, `Quot.sound]
  let required := #[
    `Hirsch14.paper_polytope, `Hirsch14.paper_diameter,
    `Hirsch15.paper_polytope, `Hirsch15.paper_diameter,
    `Polytope14Geometry.geometry_facts, `Polytope15Geometry.geometry_facts,
    `Polytope14Geometry.irredundant, `Polytope15Geometry.irredundant,
    `Polytope14Geometry.codimension_one_faces, `Polytope15Geometry.codimension_one_faces,
    `HirschPrism.Example19.extreme_points, `HirschPrism.Example19.real_facet_count,
    `HirschPrism.Example19.geometric_width_six, `HirschPrism.Example20.extreme_points,
    `HirschPrism.Example20.real_facet_count, `HirschPrism.Example20.geometric_width_six]
  let files : List String := (include_str "PUBLIC-SET.txt").splitOn "\n"
  let mut modules : NameSet := {}
  for path in files do
    if path.startsWith "polytope-proofs/" && path.endsWith ".lean" then
      let rel := (path.dropPrefix "polytope-proofs/").dropSuffix ".lean"
      modules := modules.insert ((rel.toString.replace "/" ".").toName)
  let env ← getEnv
  for mod in modules do
    unless env.header.moduleNames.contains mod do
      throwError "Missing listed module {mod}"
  for name in required do
    let some (.thmInfo _) := env.find? name | throwError "Missing theorem {name}"
    let some idx := env.getModuleIdxFor? name | throwError "Missing module for {name}"
    unless modules.contains env.header.moduleNames[idx]! do
      throwError "Theorem {name} is outside the listed modules"
    for ax in ← collectAxioms name do
      unless allowed.contains ax do throwError "{name} depends on {ax}"
  let mut count : Nat := 0
  for (name, info) in env.constants.toList do
    let some idx := env.getModuleIdxFor? name | continue
    unless modules.contains env.header.moduleNames[idx]! do continue
    if let .axiomInfo _ := info then throwError "New axiom {name}"
    if let .thmInfo _ := info then
      count := count + 1
      for ax in ← collectAxioms name do
        unless allowed.contains ax do throwError "{name} depends on {ax}"
  logInfo m!"PASS: {required.size} required results; {count} local theorems, three allowed axioms"
