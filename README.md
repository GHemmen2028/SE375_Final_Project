SE375 Final Project

Project Video:

        https://usarmywestpoint-my.sharepoint.com/:v:/g/personal/shawn_mclean_westpoint_edu/IQAz0wabe42WQbFNF7cbdyP2AfgiQJ3dc6gRgf8zWyCsB0I?e=tj0a0Q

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

    In this repository you will find three different files. The first file you will look at is the code folder which holds all 
    our R studio code which has the analysis on our data and the identification of the best data points in order to hit our target
    goal of 95 inches. Next, is our data folder which has the raw data we collected in an excel file. Finally, we have our ReadMe
    file which is used to explain all our findings and the project as a whole. 
     
Statistical Analysis: 
    
    Our group conducted a statistical analysis of our data using R Studio. To start we imported our experimental data from Excel
    and converted our independent variables into categorical factors. We then calculated our descriptive statistics, such as the
    mean, standard deviation and absolute deviation from our target distance of 95 inches for each treatment combination. 
    Next, we conducted a ANOVA test to identify which factors and interactions had a statistically significant effect on projectile
    launch distance. Using a significance level of 0.05, we were able to see that stop angle, tension pin, projectile type and the
    interaction between tension pin and projectile type as statistically significant.
    To assess the validity of our ANOVA model, we generated residual diagnostic plots and conducted a Shapiro-Wilk normality test.
    The test produced a W of 0.9758 and a p-value of 0.6717, providing insufficient evidence to reject the normality assumption. 
    We then generated a main effects plot to visualize the influence of each factor on launch distance. We then developed a multiple
    linear regression model that incorporated all main effects and two-factor interactions. In this model the significant 
    coefficients was the intercept, tension 4, projectile smooth, and the interaction between tension 4 and projectile smooth. 
    Finally, we used our predictive model to estimate the launch distance of all 16 possible treatments. We calculated the absolute 
    difference between each predicted distance and our target of 95 inches to identify that the most suitable Statapult configuration.
<img width="766" height="409" alt="image" src="https://github.com/user-attachments/assets/e27bdb3d-8d4d-4d75-bdb9-e9258a4efa6d" />

                            Figure 1. Full Factorial ANOVA Results
<img width="728" height="500" alt="image" src="https://github.com/user-attachments/assets/974b5405-dd02-4252-a83e-afc048c9e7ae" />

                        Figure 2. Full Factorial Linear Regression Results
<img width="852" height="535" alt="image" src="https://github.com/user-attachments/assets/077915d2-83b0-480e-80fe-1b5a5955764d" />

                        Figure 3. Prediction Table for All Statapult Combinations        
    
Reproduction Instructions:

        In order to reproduce our analysis you will need to have R and RStudio. You will then need to download a copy of this 
        repository to keep all data files together and in the same format. Install the packages required for your device. Then set 
        your working directory: Session -> Set Working Directory -> Choose Directory, so that that R script uses the excel with the
        launch data (SE375 Project Proposal Excel.xlsx) . You will then need to save, and then run the entire R script. You may have
        to click 'ENTER' indivudually for each cell if R is taking too long to load the analysis.

Results and Conclusions:

    After running all of our statistical tests in R-Studio, the ANOVA Test showed that at a confidence level of 0.05, stop angle
    (p-value 0.0308) tension pin (p-value 5.68e-05), projectile type (p-value 0.00347), and the interaction between tension pin and 
    projectile type (p-value 0.01749) were statistically significant on the projectile's launch distance. The linear regression model
    showed that the tension 4 (p-value 0.000364), projectile smooth (p-value 0.006104), and the interaction between tension 4 and 
    projectile smooth (p-value0.014303) were all statistically significant. Finally, the prediction model showed that the combination
    that would launch a projectile is Launch Angle 2, Tension Pin 1, Hook Position 3, with a Smooth Ball. This combination predicted a 
    launch of 94.3125 inches with an error of 0.6875 inches.

    We tested this analysis with three shots from the Statapult at these settings. The first attempt was 95 inches, the second was 
    74 inches, and the third was 96 inches. Given the limitation of our second attempt, we are confident with our analysis and the
    ability of the Statapult to launch a projectile 95 inches with this combination.

Limitations:

    There are a few experimental errors that could have affected our results. To start, we captured the distance the ball travelled
    via video (on our smart phones) and we judged the distance by eye. If the catapult was turned in a slightly different direction 
    this could have caused the ball to go farther from the tape measurer making it difficult to judge. It is also important to note 
    that if the ball was pressed too hard into the catapult cup then it could get stuck. The age of the catapult could have affected
    our results as well, this includes the age of the wood and rubber bands because on one attempt the catapult snapped in half and 
    we had to use another one. While we did keep the two types of balls constant, we noticed that different colored balls showed 
    different results, this could have also been due to their age and how many times they were used before us. 
    Because this was a full factorial design, none of the two-factor interactions or main effects were cofounded with each other. In order to reduce risk, we randomized the run order for each launch, however, randomization does not eliminate those risks completely. 
