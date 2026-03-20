#Test code:
library(prophet)
library(quantmod)
library(ggplot2)

getSymbols("GC=F", src = "yahoo", from = "2018-01-01")

gold_prices <- data.frame(
    ds = index(`GC=F`),
    y = as.numeric(Cl(`GC=F`))
)

gold_prices <- na.omit(gold_prices)

head(gold_prices)

ggplot(gold_prices, aes(x = ds, y = y)) +
    geom_line() +
    labs(
        title = "Gold Prices Over Time",
        x = "Date",
        y = "Closing Price"
    )

gold_model <- prophet(gold_prices)

future_gold_dates <- make_future_dataframe(gold_model, periods = 365)
tail(future_gold_dates)

gold_forecast <- predict(gold_model, future_gold_dates)
tail(gold_forecast[, c("ds", "yhat", "yhat_lower", "yhat_upper")])

plot(gold_model, gold_forecast)

prophet_plot_components(gold_model, gold_forecast)

covid_period <- subset(gold_prices, ds >= "2019-01-01" & ds <= "2022-12-31")

head(covid_period)
tail(covid_period)

library(ggplot2)

ggplot(covid_period, aes(x = ds, y = y)) +
    geom_line() +
    geom_vline(xintercept = as.Date("2020-03-01"), linetype = "dashed") +
    labs(
        title = "Gold Prices During the COVID-19 Period",
        x = "Date",
        y = "Closing Price"
    )






#' ---
#' title: Time Series Week NNN
#' author: You
#' date: Today
#' ---

# 1. R Scratchpad ------------------------------------------------------------
#   You will only write in R Markdown for code and results
#   that are more or less finalised.
#   In the meantime, you can use this R scratchpad.
#   Delete all this text and write your own code
#   Don't forget to add explanatory comments
#   And to separate out different bits with headings or
#   subheadings

# 2. Use Sectioning ----------------------------------------------------------
#   Comment lines start with #, they are not read by R
#   If you end comment lines with space and four minus signs -
#   they will be interpreted as section headings.
#   You can add more - to visually separate sections.
#   CTRL+SHIFT+R / ⌘+SHIFT+R creates a new section and adds the hyphens.
#
#   These sections are accessible in
#     - the drop-down list on the bottom left of the scripting area,
#       ALT+SHIFT+J / ⌘+SHIFT+J brings it up
#   and
#     - the outline section on the top-right corner of the scripting area
#       CTRL+SHIFT+O / ⌘+SHIFT+O brings it up

## 2.1 Subsection -----------------------------------
#   You can also have subsections
#   RStudio does not treat them differently from sections
#   but if you add a extra #, number or spaces they will look
#   different in the outline section.
#   This makes it easier to navigate your R file
#   I use less hyphens for subsections to help visually

### 2.1.1 Subsection -------------------
#   And sub-subsections,...

# 3. Folding sections -----------------------------------------------------
#   You can fold sections by clicking on the little grey down-arrow on the left
#   of the section heading. Or hitting ALT+L/⌘+ALT+L
#   This is useful to hide sections you are not working on
#   SHIFT+ALT+L / ⌘+SHIFT+⌥+L unfolds the section
#   ALT+O / ⌘+⌥+O folds all sections
#   SHIFT+ALT+O / ⌘+SHIFT+⌥+O unfolds all sections

# 4. Etiquette ------------------------------------------------------------
#   It is a good idea (valued in any business environment) to have a certain
#   etiquette when writing code (or anything else really).
#   For instance, I write a blank line before a section heading and not after
#   You can choose your own style, but be consistent, and have the least
#   amount of random variations in your style as possible.
