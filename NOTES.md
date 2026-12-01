As of 11/30/26:
Data:
- IHME US Healthcare spending by county.
  - "Dieleman JL, Beauchamp M, Crosby S, et al. Tracking US health care spending by health condition and county. JAMA. 14 February 2025. doi: 10.1001/jama.2024.26790"
  - Columns: Year, fips county code, location, independent variables
  - Panel Data: poor fit for in-class methods because of assumption broken of covariance between predictors
    - County-year panel solution: pivot the data into a df with a row for each county in each year.
    Predictors become prior years as columns. 
    - Aggregating: Fit against one particular year or county/national totals,
    like National spending over time, spending differences among counties?
Questions:
- Predicting spending to some extent using previous years of spending
  - Within a specific year:
  (i.e. how much might I spend on healthcare in 2027, given n previous years of my spending data)?
  Regress chosen year's spending against the spending totals of years prior as predictors
  Bad for high-dimensional methods, since there are only 10 years here.
  Asks a question that could not be interesting, and results seem obvious. (Idea A)
  - Spending against time:
  Requires aggregating the data. (Idea C)
  - Spending conditional on a feature like location or age
  Idea (B) in "EarlyWork.Rmd".
Paper:
- Data, economic questions, hypotheses.
- Panel data, why these methods?
- ML Method(s):
  LASSO/Ridge: Identifying relevant predictors for spending in some year
  (Ridge is probably better, since predictor count is low enough that interpretation isn't bad)
  Logistic/LDA/QDA/KNN: Find a way to qualitatively describe spending (did it increase, inflation adjusted, from last year?)
    Trees/Bagging/Boosting?: Requires classification in the same way Logistic does,
    and might not be helpful.
  