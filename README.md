# TCAD_25ec01019
# EC2L104 – TCAD Exercises

Team exercises on the 65 nm STI n-MOSFET (Sentaurus TCAD). All work is done inside the `ec2l104-tcad` folder.

## E1. Structure
- Open the SDE of the 65 nm STI n-MOSFET (Module 2) and run the first node.
- Save the `.cmd` file and a Visual screenshot of `DopingConcentration` with region boundaries visible.
- State the vertex count from the log.

## E2. Verify the specification
- Take a horizontal cutline 8 nm below the surface and a vertical cutline through the middle of the channel. Export both.
- Report the channel length and peak channel doping.
- Compare each against Figure 1.

## E3. Deeper equilibrium analysis
- Take a horizontal cutline 8 nm below the surface.
- Observe: `eDensity`, `hDensity`, `Potential`, `SpaceCharge`, `ElectricField`, `eMobility`/`hMobility`.

## E4. Mesh study
- Run the IdVg node three times: (a) no interface refinement, (b) refinement at 1 nm, (c) refinement at 0.3 nm.
- Plot the three transfer curves on one axis.
- Report the % change in ID at VGS = 3 V.
- State which mesh is converged and why.

## E5. Transfer characteristic
- Run IdVg at VDS = 0.05 V and VDS = 0.4 V.
- Export the data to your laptop; plot both in Python on linear and log axes.
- Extract VTH by linear extrapolation for each, and the subthreshold slope.

## E6. Output characteristic
- Add VGS as a Workbench parameter; produce an ID–VDS family at VGS = 0.3, 0.6, 0.9, 1.5 V.
- Export the data; plot ID–VDS in Python.
- Compute gd with `np.gradient`; report ro = 1/gd in saturation at the highest VGS, in kΩ·µm.

## E7. Physics check
- Re-run the transfer characteristic twice: once with `Enormal` removed, once with `HighFieldSaturation` removed.
- Overlay the three curves.
- Explain in three sentences what each model was doing.

## E8. Breakdown
- Run the Breakdown node.
- Report the drain voltage at which ID reaches 10⁻⁶ A/µm.
- Plot `ImpactIonization` on the structure at the last converged bias and mark where the device breaks down.

## E9. Bulk terminal impact on breakdown
- In SDE, add a bulk contact along the bottom face of the substrate.
- Add the matching `Electrode` entry at 0 V.
- Repeat E8 and report the new breakdown voltage.

## E10. Parameter variation (subset of PVT analysis)
Use the last two digits of the roll number of either team member as `n`.

**(1) Gate oxide thickness**

tox(n) = 2.5 + 7.5 × (n − 1) / 52 nm  (n=01 → 2.50, n=27 → 6.25, n=53 → 10.00)

| tox | ID,on (VDS=0.4 V, VGS=1.5 V) | ID,off (VDS=0.4 V, VGS=0 V) | VTH (V) | Vbreakdown (V) |
|-----|------|------|------|------|
| 5 nm (default) | | | | |
| your value | | | | |

**(2) Fixed oxide charge at SiO₂/Si interface**

Qf(n) = 10^(10 + 0.69897 × (n − 1) / 52) cm⁻²  (n=01 → 1.00×10¹⁰, n=27 → 7.07×10¹⁰, n=53 → 5.00×10¹¹)

| Qf | ID,on (VDS=0.4 V, VGS=1.5 V) | ID,off (VDS=0.4 V, VGS=0 V) | VTH (V) | Vbreakdown (V) |
|----|------|------|------|------|
| 0 (default) | | | | |
| your value | | | | |

For both (1) and (2), explain why each parameter drifted in the direction observed.

**(3) Plots and git**
- For each of (1) and (2), plot ID–VDS and ID–VGS in Python with the parameter variations superimposed.
- Commit the directory to local git and push to the GitHub repository.
- Both members must have the repo, git history and Python script on their laptops; they will be used in the viva.
