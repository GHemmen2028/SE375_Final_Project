SE375 Final Project
Project Overview: 

    The goal of this project is to conduct a screening experiment to identify which main factors (Hook Position, Stop Angle,
    Tension Pin, Arm Angle (before release), and Projectile Type) in the Statapult setup significantly influence the distance a 
    projectile is launched, specifically 95 inches, and to determine if any notable interaction effects exist between these factors.

Group Members:

    1) George Hemmen
    2) Shawn McLean
    3) Will Tetu

Project Objective: 

    Executing a Full Factorial Experiment, we will determine the appropriate combination of factors through regression, ANOVA, and 
    interaction effects, to accurately launch a projectile 95 inches.

Factors and Levels: 

    •Stop angle, the angle at which the arm is stopped and the release point of the projectile, will be set to 2 or 5.
    •Tension pin, the pin adjusted in increase or decrease tension on string pulling the arma, will be set to either 4 or 1, 
    •Projectile type, the type of ball with different surfaces, will be smooth or dimpled,
    •Hook position, the position on the arm that attaches to the sting wrapped around the tension pin, will be set to either 3 or 1. 
    •Factors held constant will be the start of measurement, the base of the Statapult, and the arm being pulled all the way down. 

Experimental Procedure: 

    The data was collected through randomized test runs. After asking Chat-GPT to analyze our factors and the levels associated, we
    utilized Chat-GPT to create a randomized order list of all 16 runs for each test, which included every combination of our 
    experiment. Between tests there was randomization in the order, ie we did not have the same setup for Run 1 Test 1 as Run 2 
    Test 2. Following the randomized order, we varied the above mentioned factors and levels and conducted our experiment. To ensure 
    an accurate measurement of the distance, our group used the slow-motion recording capability on our phone's. We then recorded 
    those distances in an Excel that Chat-GPT made, which held the tests with the different combinations.

Repository Organization:    

    In this repository you will find three different files. The first file you will look at is the code folder which holds all our R studio code which has the analysis on our data and the identification of the best data points in order to hit our target goal of 95 inches. Next, is our data folder which has the raw data we collected in an excel file. Finally, we have our ReadMe file which is used to explain all our findings and the project as a whole. 
     
Statistical Analysis: 
    
    Our group conducted a statistical analysis of our data using R Studio. To start we imported our experimental data from Excel and converted our independent variables into categorical factors. We then calculated our descriptive statistics, such as the mean, standard deviation and absolute deviation from our target distance of 95 inches for each treatment combination. 
    Next, we conducted a ANOVA test to identify which factors and interactions had a statistically significant effect on projectile launch distance. Using a significance level of 0.05, we were able to see that stop angle, tension pin, projectile type and the interaction between tension pin and projectile type as statistically significant.
    To assess the validity of our ANOVA model, we generated residual diagnostic plots and conducted a Shapiro-Wilk normality test. The test produced a W of 0.9758 and a p-value of 0.6717, providing insufficient evidence to reject the normality assumption. 
    We then generated a main effects plot to visualize the influence of each factor on launch distance. We then developed a multiple linear regression model that incorporated all main effects and two-factor interactions. In this model the significant coefficients was the intercept, tension 4, projectile smooth, and the interaction between tension 4 and projectile smooth. 
    Finally, we used our predictive model to estimate the launch distance of all 16 possible treatments. We calculated the absolute difference between each predicted distance and our target of 95 inches to identify that the most suitable Statapult configuration.
    
Reproduction Instructions:
    

Results and Conclusions:

        

Limitations:
    
