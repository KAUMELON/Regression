# ------------------------------------------------------------------
# Data sets used in "Regression Analysis" (PAPAYA, Statoberry LLP)
# Run once from the project root:  source("data-raw/make_data.R")
# All files are written to csv/. The data are illustrative: they were
# generated to behave like typical agricultural field data so that
# every method in the book can be demonstrated on a known structure.
# ------------------------------------------------------------------

dir.create("csv", showWarnings = FALSE)

# 1. Worked example from the lecture notes (n = 12, two regressors)
notes12 <- data.frame(
  y  = c(2, 3, 2, 7, 6, 8, 10, 7, 8, 12, 11, 14),
  x1 = c(0, 2, 2, 2, 4, 4, 4, 6, 6, 6, 8, 8),
  x2 = c(2, 6, 7, 5, 9, 8, 7, 10, 11, 9, 15, 13)
)
write.csv(notes12, "csv/notes12.csv", row.names = FALSE)

# 2. Simple linear regression: nitrogen dose vs rice grain yield
nitrogen <- data.frame(
  N     = seq(0, 180, by = 20),
  yield = c(2.8, 3.1, 3.6, 3.9, 4.3, 4.5, 5.0, 5.2, 5.6, 5.9)
)
write.csv(nitrogen, "csv/nitrogen.csv", row.names = FALSE)

# 3. Replicated nitrogen trial (lack of fit, polynomial, optimal dose)
set.seed(531)
ndose <- expand.grid(rep = 1:3, N = c(0, 40, 80, 120, 160, 200))
ndose$yield <- round(2.60 + 0.0300 * ndose$N - 0.000085 * ndose$N^2 +
                       rnorm(nrow(ndose), 0, 0.12), 2)
ndose <- ndose[, c("N", "rep", "yield")]
write.csv(ndose, "csv/ndose.csv", row.names = FALSE)

# 4. Multiple regression: 30 paddy farms
set.seed(2026)
n <- 30
N    <- round(runif(n, 40, 140))
P    <- round(runif(n, 15, 60))
K    <- round(runif(n, 20, 70))
OC   <- round(runif(n, 0.4, 1.4), 2)        # organic carbon (%)
rain <- round(runif(n, 650, 1100))          # seasonal rainfall (mm)
Zn   <- round(runif(n, 0.4, 2.0), 2)        # DTPA Zn (ppm)
yield <- 18 + 0.11 * N + 0.14 * P + 0.06 * K + 4.0 * OC + rnorm(n, 0, 2.2)
paddy <- data.frame(farm = 1:n, yield = round(yield, 1), N, P, K, OC, rain, Zn)
# farm 17: a remote, badly fitting observation for diagnostics
paddy$N[17] <- 190; paddy$yield[17] <- 40.0
write.csv(paddy, "csv/paddy.csv", row.names = FALSE)

# 5. Multicollinearity: yield components of rice (n = 25)
set.seed(77)
n <- 25
tillers   <- round(rnorm(n, 14, 2.5), 1)
prodtill  <- round(0.85 * tillers + rnorm(n, 0, 0.35), 1)   # nearly collinear
height    <- round(rnorm(n, 95, 8), 1)
panicle   <- round(18 + 0.06 * height + rnorm(n, 0, 0.8), 1)
grains    <- round(rnorm(n, 120, 15))
gy <- 2 + 0.9 * prodtill + 0.02 * grains + 0.08 * panicle + rnorm(n, 0, 0.9)
ricecomp <- data.frame(yield = round(gy, 2), height, tillers, prodtill,
                       panicle, grains)
write.csv(ricecomp, "csv/ricecomp.csv", row.names = FALSE)

# 6. Autocorrelated errors: 30 years of coconut yield and rainfall
set.seed(1995)
yrs  <- 1995:2024
rain <- round(rnorm(30, 2900, 350))
u <- numeric(30); u[1] <- rnorm(1, 0, 3)
for (t in 2:30) u[t] <- 0.75 * u[t - 1] + rnorm(1, 0, 3)
nuts <- round(20 + 0.012 * rain + u, 1)
coconut <- data.frame(year = yrs, rainfall = rain, nuts = nuts)
write.csv(coconut, "csv/coconut.csv", row.names = FALSE)

# 7. Heteroscedasticity: farm size vs input expenditure (n = 30)
set.seed(44)
size <- round(runif(30, 0.2, 5), 2)
expend <- round(4 + 9 * size + rnorm(30, 0, 1.2 * size), 2)
inputs <- data.frame(size = size, expend = expend)
write.csv(inputs, "csv/inputs.csv", row.names = FALSE)

# 8. Box-Cox: aphid count response to days after infestation
set.seed(2)
day <- rep(seq(2, 20, by = 2), each = 2)
aphid <- round(exp(1.2 + 0.18 * day + rnorm(20, 0, 0.18)))
aphids <- data.frame(day = day, aphid = aphid)
write.csv(aphids, "csv/aphids.csv", row.names = FALSE)

# 9. Dummy variables: three rice varieties x nitrogen
set.seed(9)
vg <- expand.grid(N = c(0, 50, 100, 150), rep = 1:3,
                  variety = c("Jyothi", "Uma", "Kanchana"))
eff <- c(Jyothi = 0, Uma = 0.45, Kanchana = -0.30)
vg$yield <- round(3.0 + eff[as.character(vg$variety)] + 0.012 * vg$N +
                    rnorm(nrow(vg), 0, 0.18), 2)
write.csv(vg[, c("variety", "N", "rep", "yield")], "csv/variety.csv",
          row.names = FALSE)

# 10. Nonlinear growth: dry matter accumulation of maize
das <- seq(10, 110, by = 10)
set.seed(10)
dm <- round(250 / (1 + exp(-(das - 60) / 11)) + rnorm(length(das), 0, 4), 1)
dm[1] <- abs(dm[1])
growth <- data.frame(das = das, drymatter = dm)
write.csv(growth, "csv/growth.csv", row.names = FALSE)

# 11. Robust regression / LMS: soil EC vs germination (%), 3 bad points
lms <- data.frame(
  EC   = c(0.5, 0.8, 1.0, 1.3, 1.6, 1.9, 2.2, 2.5, 2.8, 3.1, 3.4, 3.7, 4.0, 4.3, 4.6),
  germ = c(95, 93, 92, 90, 87, 86, 83, 81, 79, 77, 74, 72, 40, 38, 35)
)
lms$germ[c(13, 14, 15)] <- c(98, 97, 99)    # mislabelled seed lots
write.csv(lms, "csv/salinity.csv", row.names = FALSE)

# 12. Power curve: leaf length (cm) vs leaf area (cm^2) of banana suckers
set.seed(12)
len  <- round(seq(8, 40, length.out = 15), 1)
area <- round(0.62 * len^1.92 * exp(rnorm(15, 0, 0.05)), 1)
leaf <- data.frame(length = len, area = area)
write.csv(leaf, "csv/leaf.csv", row.names = FALSE)
