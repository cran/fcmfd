## ----setup, include=FALSE-----------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>",
  fig.width = 7,
  fig.height = 5
)

library(fcmfd)

## -----------------------------------------------------------------------------
data(sim_likert7)

head(sim_likert7)

## -----------------------------------------------------------------------------
small <- sim_likert7[c(1:15, 101:115, 201:215), ]
dim(small)

## -----------------------------------------------------------------------------
result <- fcmTFN(
  data = small,
  option = "B",
  k_values = 2:4,
  n_init = 2,
  seed = 123,
  verbose = FALSE
)

summary(result)

## -----------------------------------------------------------------------------
clusters <- cluster_assignment(result)

table(clusters)

## -----------------------------------------------------------------------------
membership_quality(result)

## -----------------------------------------------------------------------------
prototype_results(result, format = "table")

## -----------------------------------------------------------------------------
plot_prototypes(result, view = "global")

## -----------------------------------------------------------------------------
plot_xb(result)

## ----eval = FALSE-------------------------------------------------------------
# result_full <- fcmTFN(
#   data = sim_likert7,
#   option = "B",
#   k_values = 2:6,
#   n_init = 10,
#   seed = 123
# )
# 
# summary(result_full)

