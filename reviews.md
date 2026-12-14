# Journal of Reproducible Statistics: decision and reviews

**Manuscript:** High-Dimensional Intervals for Penalized Regression

---

## Decision letter

_Subject: JRepStat: revision requested (minor)_

Thank you for your submission to JRepStat. We are inviting a minor revision. The reviewers' points follow, grouped by weight.

The paper proposes PIPE-P, a way to build intervals for lasso coefficients that targets average coverage across all parameters and stays centered consistent with the lasso point estimates, rather than debiasing them. It matters to applied analysts who fit the lasso and want intervals that agree with the estimates they report, instead of debiased or selective intervals that often do not even contain the lasso estimate. We would be glad to see the revised version.

How to read this letter. The decision rests on the items marked required. If a required item seems wrong to you, or cannot be done within this paper, decline it on the revision page and give the reason. A reasoned decline is a legitimate answer, and the editor weighs it. Reviewers can be mistaken. Items marked recommended or optional are advice from the reviewers. Adopt them, decline them with a sentence, or leave them for later work. None of that counts against the paper. The reviewer reports below carry the same marks. The editor who signs this decision may weigh an item differently in the accompanying message, and that message prevails.

Required (the decision rests on these):

- [writing-quality] Section 4.2.2 contains two consecutive paragraphs that make the same point about Table 1 ("Table 1 shows that the maintenance of nominal average coverage is quite robust ..." and "Table 1 shows that average coverage is quite robust ..."). They differ in detail, the second cites specific figures such as 98.1% at n=50 and the behaviour at n=1000, so this reads as an editing remnant where a rewrite was left alongside the original. Please keep one and remove the other.

Response: Thank you for pointing out this error, this has been corrected.

- [ethics-and-integrity] Add a competing-interests and funding statement. The PIPE-P method ships in the ncvreg package maintained by one of the authors (Section 3.2 names version 3.16.0), and the paper benchmarks PIPE-P favorably against other packages on coverage, width, and run time. That interest in the software under comparison is material to readers and is currently undisclosed.

Response: We have added a Competing Interests section following the main text. It states that the work received no external funding and that neither author has any financial conflicts of interest.

- [Reviewer 1] In Section 5, state what a single PIPE-P interval does and does not license an applied reader to conclude, so the 44 genes with intervals excluding zero are not read as individual findings, or qualify that sentence accordingly.

Response: We have added a sentence to Section 5 reminding the reader that average coverage is not a statement about any one interval, or about the 7 intervals that do not contain zero, but rather that the average coverage across all 18,479 intervals is near the nominal level.

The figure of 44 in the submitted manuscript was a stale value from an earlier analysis at the 80% level. At the 95% level used throughout the paper, 7 intervals exclude zero. We have corrected this and apologize for the error.

- [Reviewer 2] State that Theorem 1 does not transfer to PIPE-P, because the PIPE likelihood is an approximation, the prior is the penalty-implied Laplace rather than a true prior, and selection reuses the data. Make clear the average-coverage validity of PIPE-P rests on the simulations.

Response: We have added a paragraph at the end of Section 3 making it explicit that Theorem 1 does not directly transfer to PIPE-P. The paragraph also states that we do not claim PIPE-P intervals are credible intervals or that their average coverage equals 1 - alpha exactly, that the theorem serves to motivate the average coverage perspective, and that the claim of approximately nominal average coverage is an empirical one resting on the simulations in Section 4.

- [Reviewer 2] Make the average-coverage identity precise. The quantity $(1/p)\sum_j \mathrm{Cover}(\theta_j)$ for a fixed $\theta$ equals $1-\alpha$ only in expectation over the prior (a law of large numbers over p). Correct the Supplement A corollary, which states it as an equality.

Response: We have updated this in the supplement. The corollary now states the identity in expectation: the average coverage of the credible intervals, integrated over the prior, equals the nominal level. We have also added a remark making the distinction the reviewer draws. For a fixed set of parameter values, the average coverage across the parameters is a number, not an expectation, and the corollary does not assert that it equals the nominal level. Equality holds only in the sense of a law of large numbers as the number of parameters grows. The remark also expresses the average coverage as an integral against the empirical distribution of the parameters, and notes that setting the parameters to equally spaced quantiles of the prior, as in our simulations, makes the average a numerical approximation to the corresponding integral.

- [Reviewer 3] Section 4.2.2 contains two versions of the same summary paragraph with differing numbers; consolidate into one.

Response: Thank you for pointing out this error, this has been corrected.

- [Reviewer 3] Provide a run command and the random seeds for the simulations and the real-data analysis, and pin the environment (R version, ncvreg 3.16.0 as stated, the selectiveInference version, and an archived hdi version, since hdi is off CRAN).

Response: We have added a Reproducibility section following the main text that provides each of these.

Run command: all code is available in a public GitHub repository, and a single command run from the project root (snakemake --cores 4) rebuilds every simulation, the real-data analysis, all figures and tables, and the manuscript itself.

Random seeds: a single master seed (1234, set in config.yaml) is passed to every simulation and to the real-data analysis.

Environment: the computing environment is pinned with renv. The lockfile records R 4.5.2 and the exact version of every package, including ncvreg 3.16.0 and selectiveInference 1.2.5, and these are installed automatically on the first run. Because hdi is no longer on CRAN, version 0.1-9 is installed from an archived copy on GitHub, pinned to a specific commit (a993b2d).

The section also notes that the prepared BRCA1 data and the simulation results are archived on Zenodo and can be retrieved automatically in place of being regenerated.

Recommended:

- [methods-soundness] Average coverage is controlled as an aggregate while individual coverage varies widely (roughly 66% at the largest $|\beta|$ to near 99% near zero, Table E1 and Figure 5). The statement in Section 3.1 that the interpretation is "a more concrete statement about the p intervals that have just been constructed" can be read as a per-interval claim, which the construction does not deliver. Qualify this sentence so the guarantee is the count across the p intervals, not the coverage of any identified interval, consistent with the under-coverage for large signals acknowledged in Section 6.

Response: We have added "average coverage of the" to clarify the claim.

- [novelty-and-prior-art] The manuscript's central argument rests on treating lasso intervals as Bayesian-posterior-style objects (Laplace prior, credible-interval coverage behavior) and cites Park & Casella 2008. Casella, Ghosh & Gill (2010), "Penalized regression, standard errors, and Bayesian lassos," addresses standard errors and credible intervals for Bayesian lasso formulations directly, and is close uncited prior art for the interval-construction half of the paper. A citation and one sentence on what PIPE-P adds (empirical-Bayes projection construction, average-coverage framing) would position the contribution.

Response: Thank you for pointing us to this work, which we now cite. In Section 3.2 we have expanded the discussion of the Bayesian lasso. We now note that Park and Casella (2008) developed a Gibbs sampler for the full posterior and observed that approximate analytical standard errors for the lasso fail for coefficients estimated as zero, and that Kyung et al. (2010) developed this argument in detail, including the inconsistency of bootstrap standard errors when the true coefficient is zero. We then state how PIPE-P differs.

- [novelty-and-prior-art] Bondell & Reich (2012), "Consistent High-Dimensional Bayesian Variable Selection via Penalized Credible Regions," constructs credible regions for penalized regression and is adjacent to the coverage-of-credible-intervals discussion in Section 2; worth a brief mention.

Response: Thank you for the suggestion. We agree that Bondell and Reich (2012) is related in that it works with posterior credible regions in a penalized regression setting. However, after reviewing we have chosen not to cite it, because the regions there are a device for variable selection rather than interval estimates. The sparsest point within the region defines the selected model, and the credible level acts as a tuning parameter that indexes a path of models. The paper does not examine whether the regions contain the true coefficients at a stated rate, so we feel a mention in Section 2 would not help readers follow the coverage argument or provide context to our contribution.

- [simulation-design] The head-to-head comparison in Section 4.4 runs only the Laplace DGP, which is the distribution matching the prior implied by the lasso penalty and therefore the scenario most favourable to PIPE-P. The robustness study (Section 4.2) varies the $\beta$ distribution for PIPE-P alone, so it is not known how the competitors' average coverage behaves under non-Laplace effect distributions. Repeat the three-method comparison under one or two of the alternative $\beta$ distributions already in Table 1, or state in Section 4.4 that the comparison is confined to the lasso-matched DGP.

Response: Section 4.4 now states that the three-method comparison is confined to coefficients following a Laplace distribution, that this matches the prior implied by the lasso penalty and is the setting most favorable to PIPE-P, and that the average coverage of Selective Inference and the de-sparsified lasso under the alternative distributions of Section 4.2 was not examined.

- [simulation-design] Signal-to-noise ratio is fixed at 1 in every simulation. Coverage of a shrinkage-based interval plausibly depends on SNR, since $\lambda_{\mathrm{CV}}$ and the effective shrinkage scale with it. Add at least one higher and one lower SNR to the coverage and comparison grids, or note the single-SNR restriction as a scope limit.

Response: We now state at the start of Section 4 that the SNR is held at 1 in all simulations. We chose to keep the simulation settings limited so that the manuscript stays focused on its central ideas. For the reviewer's information, when we examined SNR in earlier work, its effect resembled that of sample size relative to the number of features: lower SNR gave more conservative average coverage, and higher SNR gave coverage closer to the nominal rate.

- [simulation-design] The main coverage and comparison simulations hold p near 101 while n ranges to 1000, so those settings are effectively low-dimensional; the genuinely high-dimensional stress (p much larger than n) appears only in the single real-data example. Include a setting with p substantially exceeding n, or qualify the "high-dimensional" framing of the simulation claims.

Response: We agree that the simulations do not cover settings where p is far larger than n. We have added a statement to the opening of Section 4 making this explicit: the simulations use p = 101 with n from 50 to 1000, so p exceeds n by at most a factor of about two.

- [simulation-design] Tables 1 and E1 report average coverages to one decimal with no Monte Carlo standard error, so small departures from nominal (for example Sparse 1 at 97.3% with n=1000) cannot be read against sampling noise. The violin plots in Figures 4 and 7 convey across-dataset variability graphically, which partly covers this. Attach a Monte Carlo standard error to the tabulated coverages.

Response: We computed Monte Carlo standard errors from the across-dataset variability of the per-dataset average coverage. For Table 1 they are uniformly small, ranging from 0.05 to 0.15 percentage points, so rather than add them to every cell we now state in the caption that all are 0.15 percentage points or less. The departure the reviewer mentions (Sparse 1 at 97.3% with n = 1000, standard error 0.05) is therefore well beyond sampling noise. For Table E1, where the standard errors vary more across magnitudes, we report them in parentheses alongside each coverage.

- [software-landscape] The debiasing literature is represented by a single package (hdi, Zhang and Zhang). Javanmard and Montanari (2014) is cited as a distinct debiasing construction and has its own reference implementation, yet it is not run. One row added to the Figure 7 comparison, or a sentence stating why the hdi de-sparsified lasso stands in for the debiasing family, would make the placement complete.

Response: Methodologically Javanmard and Montanari (2014) is a debiased lasso of the same form as the de-sparsified lasso, differing mainly in how the inverse covariance matrix is approximated, so we feel the hdi implementation represents this family reasonably well. In addition, to our knowledge it is not available in a maintained R package. The only implementation we are aware of is the authors' 2014 reference script which was a criteria at the time of selecting comparitors (at which time hdi was still being maintained).

- [software-landscape] The de-sparsified lasso comparison depends on hdi, which the paper notes has been removed from CRAN. For the comparison to be reproducible, please record the hdi version used and its source (archive URL or commit), since a reader cannot install it from CRAN today.

Response: The Reproducibility section records that the comparison uses hdi version 0.1-9, installed from an archived copy at https://github.com/lharris421/hdi, and we have now added the exact commit (a993b2d).

- [software-landscape] PIPE-P builds on the PIPE estimator of Dai (2019). If any code accompanied that thesis, one check that the PIPE statistic ($z_j$ and the variance $\sigma^2/(x_j' Q x_j)$) computed by ncvreg matches that source on a shared data set would document that the projection step is implemented as intended. The posterior interval itself is new, so there is no external reference for that part.

Response: No code was released with Dai (2019), so there is no public reference implementation to check against. The implementation in ncvreg was written by the first author, building on unpublished code inherited from Dr. Dai, which was corrected, improved, and extended in the process. As a result, ncvreg is the only publicly available implementation of the PIPE estimator. 

- [statistical-rigor] The per-magnitude coverage bins in Table E1 rest on single coefficients evaluated across 1000 datasets, where the jump from 66.1% to 86.8% at the largest magnitude carries a simulation error near 1.5%. State how many parameters contribute to each $|\beta|$ bin and attach the Monte Carlo error, so the MCP improvement for large signals is quantified rather than read off a single number.

Response: We have added Monte Carlo standard errors to Table E1. We have also added a sentence to the discussion below the table stating the number of parameters at each magnitude: 91 at zero, 6 at the smallest non-zero magnitude, 2 at the intermediate magnitude, and 2 at the largest. 

- [visualisation] Figure 7, middle panel: the median-width axis is cut from about 110 down to 30, so the Selective Inference bar is clipped and the reader cannot see its true height. The caption discloses this and the text gives the 110 figure, which keeps it honest. Add a broken-axis mark or a small inset at full scale, or annotate the clipped bar with its value, so the magnitude is visible without reading the caption.

Response: We have revised the middle panel of Figure 7 so that the two bars exceeding the axis limit end in an upward arrow tip, making the truncation visible on the figure itself. The caption now identifies these bars and gives their values (median widths of 106 and 48 for Selective Inference at n = 50 and n = 100).

- [visualisation] Figure 1 uses a different x-axis range in each of the three panels ($-0.2$ to $0.4$, $-3$ to $6$, $0.0$ to $0.4$). This supports the paper's point about where intervals sit relative to the point estimates, but it makes interval widths non-comparable across methods by eye. State in the caption that the horizontal scales differ by panel so widths should not be compared across panels.

Response: We have added a sentence to the caption of Figure 1 stating that the horizontal scale differs between panels and that interval widths should therefore not be compared across panels.


- [visualisation] Colourblind safety cannot be confirmed from the text alone. Figure 3 distinguishes the two truncated-Normal components by colour, Figure 7 (left) separates three methods by colour, and Figure 6 uses red against black. Confirm an Okabe-Ito or viridis-style palette and, where feasible, back colour with a second channel (line type or direct labels) so the component and method distinctions survive in greyscale and for red/green colour vision.

Response: We have switched all figures to the Okabe-Ito palette, so the method, component and sample-size distinctions no longer rely on red/green contrast; in Figure 6 the missed intervals are now orange against black, and the references to color in the text and captions have been updated to match. Several figures already carry a second cue: Figure 3 separates the two components by position and uses solid and dotted lines for the retained and discarded parts, Figure 6 prints the coverage rate on each panel, and the bars in Figure 7 follow the legend order within each group.

- [ethics-and-integrity] Add a data-governance statement for the TCGA-BRCA data used in Section 5. The RNA-seq expression data are drawn from The Cancer Genome Atlas, a public repository of de-identified human tumour samples governed by TCGA's own consent framework. A short note stating the access terms (open-access expression level) and that secondary analysis required no further approval would place the human-data provenance on record.

Response: We have added a statement. It notes that the TCGA-BRCA expression data are from the open-access tier of the NCI Genomic Data Commons, that they are de-identified and were collected with informed consent under the TCGA program, that no controlled-access data were used, and that this secondary analysis required no further approval.

- [Reviewer 1] In the gene application, address how the bimodal, correlation-driven interval widths shown in Section 4.3 affect individual intervals when predictors are as collinear as co-expressed genes.

Response: The behavior in Section 4.3 applies directly to co-expressed genes. The width of a PIPE-P interval is governed by how much of a feature's variation is orthogonal to the features the lasso selected. A gene that is co-expressed with a selected gene has little such variation, so its interval is wide. When the lasso picks one gene from a co-expressed group, that gene's interval can be comparatively narrow while its partners' intervals are wide, and which gene plays which role can change from sample to sample. We believe this behavior is appropriate. The wide intervals reflect that the data cannot separate the contributions of highly correlated genes. We have not changed the text.

- [Reviewer 1] Note explicitly that the average-coverage comparison in Section 4.4 holds the competitors to a target they were not built for, so their behavior there is not a failure at their own goal.

Response: Average coverage is a weaker requirement than the targets of the competing methods. A procedure that achieves correct coverage for each individual coefficient necessarily achieves correct average coverage. For Selective Inference, whose guarantee is conditional on the selected model, we compute average coverage only over the intervals it returns, which is the set to which that guarantee applies. Evaluating these methods by average coverage therefore does not hold them to a standard outside of what they were built for. Individual coverage does not constrain how average coverage varies from one dataset to the next. However, the center of each distribution is directly comparable across methods. We have added a related note in Section 4.4.

- [Reviewer 1] Frame Section 5 as an illustration of coherence between intervals and estimates, since there is no ground truth to validate coverage on these data.

Response: We agree and believe Section 5 is already framed this way. We make no claims about coverage on these data and focus on how the intervals from each method relate to the lasso point estimates. We have therefore left the text unchanged.

- [Reviewer 2] Repeat the main coverage and robustness simulations at SNR values other than 1, since SNR is fixed throughout and may drive the robustness in Table 1.

Response: See response to similar simulation-design comment above.

- [Reviewer 2] Add simulation scenarios with p larger than n, since only n=50 has p>n while the title and application are high-dimensional.

Response: See response to similar simulation-design comment above.

- [Reviewer 2] State in the main text, with the numbers already in Figure 2 and Table E1, that coverage for large $|\beta|$ falls to roughly 66%, so a reader can weigh what average coverage costs the signals.

Response: We have called this out explicitly in Section 4.1, so that the reader's attention is drawn to this fact and so that they can properly weight this.

- [Reviewer 2] Give a self-contained statement of the PIPE likelihood and the conditions under which the PIPE estimator is asymptotically Normal, since Dai (2019) is an unpublished thesis.

Response: We apologize for the omission in the reference. Dai (2019) is a doctoral thesis that is publicly available through the University of Iowa's institutional repository, and we have added its DOI URL (https://doi.org/10.17077/etd.005250). The PIPE likelihood itself is stated in full in Section 3.2, which defines the estimator z_j, the projection Q, and the variance sigma2/(x_j'Q x_j), and gives the resulting Normal likelihood. For the conditions under which the estimator is asymptotically Normal, we defer to Dai's thesis.

- [Reviewer 3] State the hardware and threading behind the 36 hour, 18 second, and 11 second timings.

Response: We have added the hardware and threading details to Section 5. 

- [Reviewer 3] Record the GDC data release or access date for the TCGA-BRCA download and include the data-prep script so the 1,111 by 18,479 matrix is regenerable.

Response: We have added the access date and GDC release to Section 5. The data-preparation script is included in the repository (code/scripts/brca1.R), and we have verified that running it under the current release (46.0) regenerates the analysed matrix. The prepared matrix is also archived on Zenodo.

- [Reviewer 3] State exactly how $\sigma^2$ was set for each package in the Section 4.4 comparison.

Response: We have replaced the phrase "each package's recommendation" in Section 4.4 with an exact statement.

Optional:

- [methods-soundness] All coverage simulations fix SNR = 1. Coverage depends on signal strength through $\lambda_{\mathrm{CV}}$ (Sections 4.1 and 4.2.3), so the robustness claim would be better supported by varying SNR. A sweep over SNR would show whether the near-nominal average coverage holds when the signal is much weaker or stronger than the single level studied.

Response: See response to similar comment in recommendations above.

- [visualisation] Figure 4 plots coverage on a y-axis from 0.75 to 1.00 rather than 0 to 1. For coverage rates clustered near 0.95 this is standard and defensible, but the floor should carry a clear tick label so a reader does not read the visual gaps as differences from zero. A zero-reference note in the caption would remove any ambiguity.

Response: The caption has been updated to emphasize this.

- [Reviewer 1] A second dataset or a semi-synthetic benchmark with known structure would make the applied case for average coverage more convincing.

Response: We thank the reviewer for this suggestion. We agree that a second dataset or a semi-synthetic benchmark with known structure would strengthen the applied case, and we plan to pursue this in future work. 

We will correct these in production, and you confirm them in the proof:

- [consistency-check] Supplement D, first sentence: "the results in Figure 5 are just for this subset" points at the wrong figure. Figure 5 is the relative-coverage-by-$|\beta|$-and-$\lambda$ plot for PIPE-P alone (Section 4.2.3). The Selective Inference subset results being described here are in Figure 7, which the same paragraph names correctly one sentence later ("The results in Figure 7 are based on the subset of parameters represented by column 2"). Change the first reference to Figure 7.

Response: Thank you for catching this error, this has been corrected.

- [consistency-check] Section 4.2.2 carries two near-duplicate paragraphs that both open "Table 1 shows that ... robust to the distribution of effects" and then restate the same n=50 conservatism and Sparse 1/2 behaviour. One of the two should be removed.

Response: Thank you for pointing this out, this has been corrected.

- [Reviewer 1] The two paragraphs after the Table 1 caption restate each other almost verbatim; one should be removed.

Response: Thank you for pointing this out, this has been corrected.

- [Reviewer 3] Supplement D refers to "Figure 5" for the Selective Inference subset; the comparison is Figure 7.

Response: Thank you for pointing this out, this has been corrected.