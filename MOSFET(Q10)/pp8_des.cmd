File {
Grid= "n1_msh.tdr" Plot= "n8_des.tdr" Current= "n8_des.plt"
Output= "n8_des.log"
}
Electrode {
{ Name="source" Voltage=0.0 }
{ Name="drain" Voltage=(0 at 0, 1.1 at 1) }
{ Name="gate" Voltage=0.0 }
{ Name="bulk" Voltage=0.0 }
}
Physics {
AreaFactor = 1.0
Fermi
Mobility ( DopingDependence Enormal HighFieldSaturation( GradQuasiFermi ) )
Recombination (
SRH( DopingDependence TempDependence ) Auger Avalanche( vanOverstraeten Eparallel )
)
EffectiveIntrinsicDensity( OldSlotboom )
}

Plot {
 eDensity hDensity eCurrent/Vector hCurrent/Vector
 ElectricField/Vector Potential SpaceCharge
 Doping DonorConcentration AcceptorConcentration
 eMobility eVelocity ConductionBandEnergy ValenceBandEnergy
 eAvalancheGeneration hAvalancheGeneration AvalancheGeneration
}
Math {
Method = Super NumberOfThreads = 4
* Extrapolate is deliberately OFF. Near the breakdown knee the I-V turns by
* orders of magnitude per volt, and extrapolating from the previous two points
* overshoots into a region Newton cannot recover from.
Derivatives RelErrControl
Digits = 6 ErrRef(electron) = 1e8 ErrRef(hole) = 1e8
Iterations = 25 NotDamped = 12
CDensityMin = 1e-20 ExitOnFailure
}
Solve {
Coupled( Iterations=1000 LineSearchDamping=1e-2 ) { Poisson }
Coupled( Iterations=100 ) { Poisson Electron Hole }
NewCurrentPrefix = "BV_"
Transient (
InitialTime=0 FinalTime=1
InitialStep= 9.09090909091e-06
MinStep = 1e-14
MaxStep = 0.5
Increment=1.5 Decrement=2
BreakCriteria { Current( Contact="drain" Absval=1e-4 ) }
) { Coupled { Poisson Electron Hole } }
}

