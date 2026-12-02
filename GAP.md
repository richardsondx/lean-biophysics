# GAP, lean-biophysics

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: Fast protein folding kinetics: the quantitative mechanism by which a chain folds fast, after Levinthal. Source: Levinthal, How to fold graciously, Mossbauer Spectroscopy in Biological Systems (1969), for the paradox statement. Status: stated in Lean as a recorded schema form, ProteinFoldingStatement, with `FoldingTime` as a parameter, not proved. Commons id: PC-000784.
- G2: Equilibrium versus metastable native protein states: the prevalence question. Source: open. Status: not built here. No energy landscape is defined in this file. Commons id: PC-000785.
- G3: The role of ATP binding and hydrolysis in Hsp90 client maturation. Source: open. Status: stated in Lean as a recorded schema form, MolecularMotorStatement, with `MachineCycle` as a parameter, not proved. Commons id: PC-000802.
- G4: The mechanistic origin of basal metabolic scaling and its curvature in endotherms. Source: open. Status: stated in Lean as a recorded schema form, MetabolicScalingStatement, with `ScalingOrigin` as a parameter, not proved. Commons id: PC-000794. The recorded mass factor of this file records the power law value. The power law itself is not built here.
- G5: The radical pair origin of the avian magnetic compass. Source: open. Status: not built here. No spin chemistry layer is defined in this file. Commons id: PC-000404.
- G6: The bacterial cell size adder: the molecular basis of size homeostasis. Source: open. Status: not built here. Commons id: PC-000792.
- G7: The link from the recorded algebra of this file to the mechanism layer: from rates, speeds, and efficiencies as real numbers, to folding routes, motor cycles, and scaling mechanisms in specific organisms. Source: open in Lean. The recorded class is proved in this file. The mechanism layer is not built here.

## Non-claims

- This library proves recorded algebra in the problem-level class: Michaelis-Menten positivity, the below-maximum bound, and the half-maximum point, motor speed positivity and doubling, motor efficiency positivity and the at-most-one bound, folding equilibrium factor positivity, and metabolic rate positivity and doubling.
- It states the protein folding kinetics class, the molecular machine class, and the metabolic scaling class as recorded schema forms. It does not prove them.
- It does not explain how any protein folds, how any motor steps, or why metabolic scaling holds.
- It does not rebuild any Physlib field. Physlib holds no biophysics file.
