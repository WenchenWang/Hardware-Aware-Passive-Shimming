# Passive Shimming (PS) Framework

## Overview

This **Passive Shimming (PS) Framework** is a MATLAB-based optimization platform for evaluating and comparing passive shimming strategies in MRI magnet systems. The framework supports both field-domain and harmonic-domain optimization and introduces a **volume-equivalent shim design method** that improves the manufacturability of ultra-thin iron shims.

The framework was developed to investigate the impact of shim discretization, thickness quantization, and harmonic regularization on achievable magnetic-field homogeneity.

## Objectives

This framework compares:

### 1. Passive Shimming Strategies

**Field-Based Passive Shimming**

Minimize the residual magnetic field error directly in the spatial domain.

$$
\min \left| B_{\text{target}} - B_{\text{shimmed}} \right|
$$

**Field-Harmonic Hybrid Passive Shimming**

Simultaneously optimize:

- Spatial field homogeneity
- Spherical harmonics

### 2. Thickness Quantization Strategies

**Standard Rounding**

Convert the continuous shim solution into physically manufacturable shim thicknesses using conventional rounding to the nearest available shim thickness.

**Volume-Equivalent Rounding**

Approximate very thin shim pieces using thicker material containing a rectangular hole, preserving magnetic material volume while improving manufacturability.

## Workflow

- **STEP I**
  - Volume-equivalent shim design
- **STEP II**
  - Load bare field
  - Build sensitivity matrix
- **STEP III**
  - Field-based passive shimming
    - Continuous solution
    - Standard rounding
    - Volume-equivalent rounding
  - Hybrid field-harmonic shimming
    - Volume-equivalent rounding
- **STEP IV**
  - Export and compare results

## Main Software Components

### Main_PS.m

Main entry point of the passive-shimming framework.

**Functions**

- Performs volume-equivalent shim evaluation
- Loads bare-field data
- Loads shim sensitivity matrices
- Executes passive shimming optimization
- Evaluates field homogeneity
- Exports comparison results

### calcPPM()

ppmv = calcPPM(B)

Calculates peak-to-peak field homogeneity.

**Input**

| Variable | Description |
|---|---|
| B | Magnetic field map |

**Output**

| Variable | Description |
|---|---|
| ppmv | Peak-to-peak homogeneity (ppm) |

Definition:

$$
\text{ppm} = \frac{\max(B) - \min(B)}{\text{mean}(B)} \times 10^{6}
$$

### calcRoundingoff()

x_r = calcRoundingoff(x,ironThickness_min,N)

Rounds a continuous passive-shimming solution to the nearest manufacturable shim thickness.

**Input**

| Variable | Description |
|---|---|
| x | Continuous optimization solution |
| ironThickness_min | Minimum shim thickness increment |
| N | Number of shim locations |

**Output**

| Variable | Description |
|---|---|
| x_r | Rounded shim solution |

### exportPS()

Exports optimization results for post-processing and comparison.

**Exported Data**

- Field homogeneity
- Shim distributions
- Harmonic coefficients
- Reconstructed field maps

### field2ppm()

harm = field2ppm(harmRaw)

Converts harmonic coefficients from field units to ppm.

### runPSField()

runPSField(...)

Field-based passive shimming optimization.

**Returns**

**Continuous Solution**

Provides the theoretical optimal shim thickness distribution without manufacturing constraints.

**Standard Rounding**

Converts the continuous solution to the nearest available shim thickness.

**Volume-Equivalent Rounding**

Uses perforated shim pieces to emulate finer thicknesses.

**Outputs**

- Shim distributions
- Harmonic spectra
- Reconstructed fields
- Field homogeneity (ppm)
- Estimated iron weight

### runPSHybrid()

runPSHybrid(...)

Hybrid passive-shimming optimization combining:

- Spatial field minimization
- Harmonic regularization

This approach reduces SH errors while maintaining field uniformity.

### sortHarm()

[Ann,Bnn] = sortHarm(H,n,m)

Extracts spherical harmonic coefficients up to specified order.

**Inputs**

| Variable | Description |
|---|---|
| H | Harmonic vector |
| n | Maximum harmonic order |
| m | Maximum harmonic degree |

**Outputs**

| Variable | Description |
|---|---|
| Ann | Cosine harmonic coefficients |
| Bnn | Sine harmonic coefficients |

### VolumeEquivalentShimDesign()

**Motivation**

In practical passive shimming, optimization frequently produces very thin shim pieces.

Examples:

| Thickness |
|---|
| 0.01 mm |

Such thin shims are difficult to manufacture and handle.

Instead, a thicker shim can be perforated to preserve the same iron volume.

**Principle**

Given:

Shim dimensions:

shimLen × shimWid

Thin shim volume:

$$
V_1 = A_{\text{shim}} \cdot t_{\text{thin}}
$$

Perforated shim volume:

$$
V_2 = \left( A_{\text{shim}} - A_{\text{hole}} \right) \cdot t_{\text{thick}}
$$

The objective is:

$$
V_1 = V_2
$$

**Constraints**

The hole must:

1. Remain completely inside the shim.
2. Satisfy minimum wall thickness constraints.
3. Preserve shim structural integrity.
4. Match the target shim volume.

## Typical Execution Output

**STEP I:**

Model Setup...\
Evaluate the volume-equivalent design\
for the thin shim piece\
Target hole area = 180.000000 mm²\
===== BEST SOLUTION =====\
x = 9.32 mm\
y = 19.31 mm\
Hole Area = 180.000000 mm²\
Wall thicknesses:\
X wall = 0.3400 mm\
Y wall = 0.3433 mm\
Volume verification:\
Volume1 = 2.00000000 mm³\
Volume2 = 2.00000000 mm³\
Thus, the thin shim piece (0.01 mm)\
can be approximated by the thick one (0.1 mm)

**STEP II:**

Load PS data and sensitivity matrix...

**STEP III:**

Passive-Shimming Optimization...\
Optimal solution found.

**STEP IV:**

Export Results...

## Citation

If this framework contributes to published work, please cite the associated publication\* describing the passive shimming methodology, harmonic optimization strategy, and volume-equivalent shim design approach.

\*Wenchen Wang, Yaohui Wang, Ewald Weber, Zhihua Ren, and Feng Liu, Hardware-Aware Realisation of Continuous Optimisation for Passive Shimming: A Simulation-based Study, Magnetic Resonance in Medicine, 2027.
