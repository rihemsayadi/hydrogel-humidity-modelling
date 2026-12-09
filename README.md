# Hydrogel Humidity Modelling

![MATLAB](https://img.shields.io/badge/MATLAB-numerical%20modelling-blue) ![Coursework](https://img.shields.io/badge/UBC-BMEG%20210-blue)

Individual thermodynamics term project investigating pHEMA thin films for potential optical humidity monitoring in prosthetic sockets. My contribution is the MATLAB implementation, numerical predictions and application of published models to reported socket humidity conditions.

## Model

The equilibrium Flory–Huggins relation for an uncrosslinked, substrate-supported film is implemented using the published effective interaction parameter from Buchberger et al. [2], based on Flory–Huggins theory [3].

$$h=(1-\phi_p)\exp(\phi_p+\chi(\phi_p)\phi_p^2)$$

$$\chi(\phi_p)=1.6-4.0\phi_p+4.2\phi_p^2$$

Here h = RH/100, and normalized thickness d/d₀ = 1/φₚ under the constant lateral area assumption. The assumed dry thickness is 600 nm. MATLAB's bracketed `fzero` solver computes equilibrium over 3–97% RH.

## Predicted results

![Predicted pHEMA swelling](figures/Figure2_Hydrogel_Swelling.png)

*Author-generated numerical plot using model parameters from [2] and reported socket humidity means from [1]. Markers are predictions, not measured film thicknesses.*

| Stage | Reported RH [1] (%) | Predicted thickness (nm) |
|---|---:|---:|
| Initial rest — start | 68.13 | 649.04 |
| Initial rest — end | 77.37 | 668.89 |
| Physical activity — end | 79.87 | 676.83 |
| Final rest — end | 83.48 | 692.42 |

Predicted expansion: **43.37 nm** across 15.35 percentage points of RH; average theoretical sensitivity: **2.83 nm per RH percentage point**.

## Scope

The humidity inputs are published means across 12 sensors in a single-participant case study [1]. No new experimental measurements were collected. The equilibrium model neglects kinetics, external stress and network elasticity. Crosslinking changes swelling behavior [4,5]; the predictions do not establish sensor accuracy or clinical performance.

## Running the model

Run `hydrogel_swelling_model.m` in MATLAB. The script generates PNG/PDF figures in `figures/` and numerical predictions in `results/`. No external dataset is required.

## References

1. L. Paternò, V. Dhokia, A. Menciassi, J. Bilzon, and E. Seminati, “A personalised prosthetic liner with embedded sensor technology: a case study,” *BioMedical Engineering OnLine*, 19, 71, 2020. [DOI](https://doi.org/10.1186/s12938-020-00814-y).
2. A. Buchberger, S. Peterka, A. M. Coclite, and A. Bergmann, “Fast optical humidity sensor based on hydrogel thin film expansion for harsh environment,” *Sensors*, 19(5), 999, 2019. [DOI](https://doi.org/10.3390/s19050999).
3. P. J. Flory, *Principles of Polymer Chemistry*. Cornell University Press, 1953.
4. Y. Gao, N. K. K. Chai, N. Garakani, S. S. Datta, and H. J. Cho, “Scaling laws to predict humidity-induced swelling and stiffness in hydrogels,” *Soft Matter*, 17, 9893–9900, 2021. [DOI](https://doi.org/10.1039/D1SM01186C).
5. P. J. Flory and J. Rehner, Jr., “Statistical mechanics of cross-linked polymer networks II. Swelling,” *J. Chem. Phys.*, 11, 521–526, 1943. [DOI](https://doi.org/10.1063/1.1723792).
