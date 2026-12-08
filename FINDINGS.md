## StreamFlix Growth Analysis: Findings

• **Revenue:** Premium generated the highest revenue at R5,373, contributing 50.30% of total revenue. 
  Monthly revenue increased from R447 in January to R2,683 in June, although the monthly increases generally became smaller.

• **Engagement:** Ocean Deep was the most-played show with 13 plays, while Thriller was the most-viewed genre with 33 plays.
  The five users in the highest watch-time quartile were all Premium subscribers.

• **Retention:** January recorded the lowest cohort retention at 66.67%. 
  Six subscribers cancelled without watching any content, and all six were on the Basic plan.


**Growth**
Q14 & Q15

StreamFlix experienced an increase in monthly revenue throughout the six-month period, rising from R447 in January to R2,682 in June. However, the rate of increase was generally slowing down. The largest monthly increase occurred in February, at R646, while June recorded the smallest increase of only R49.
Monthly sign-ups followed a different pattern. Sign-ups increased from 3 in January to 4 in February, remained consistent at 4 per month from February to May, and then dropped to just 1 in June. This represents a decrease of 3 sign-ups compared with May. Although StreamFlix continued to generate higher monthly revenue, revenue growth slowed significantly towards June. Customer acquisition also weakened, with new sign-ups dropping sharply in the final month. This suggests that while the business was still growing in terms of revenue, its growth momentum was weakening. Management should investigate the reasons behind the decline in new sign-ups and monitor whether this trend continues.

**Revenue**
Q6

-- Monthly revenue for each plan
SELECT
    strftime('%Y-%m', p.pay_date) AS month,
    u.plan,
    SUM(p.amount) AS monthly_revenue
FROM payments p
JOIN users u
    ON p.user_id = u.user_id
GROUP BY month, u.plan
ORDER BY month, u.plan;

-- Number of subscribers in each plan

SELECT
    plan,
    COUNT(user_id) AS total_subscribers,
    SUM(
        CASE
            WHEN cancel_date IS NULL THEN 1
            ELSE 0
        END
    ) AS active_subscribers
FROM users
GROUP BY plan
ORDER BY total_subscribers DESC;

The Premium plan generates the highest revenue, contributing R5,373, which represents approximately 50.30% of StreamFlix's total revenue. The Standard plan contributes R3,427 (32.08%), while the Basic plan contributes R1,881 (17.61%).The Premium plan's stronger revenue contribution is supported by its higher subscription price of R199 and its larger number of active subscribers compared with the other.

Month-by-Month Revenue Trend:

The monthly revenue analysis shows different patterns across the three subscription plans.

• Basic: Revenue increased consistently from January to May, reaching R495, before decreasing to R396 in June.

• Premium: Revenue increased throughout the first five months, reaching R1,393 in May, before remaining unchanged in June.

• Standard: Revenue generally increased throughout the period, with no change between April and May, followed by another increase in June.

Overall, Premium remained the strongest revenue contributor, while Basic experienced a decline in June. Standard continued to show an upward trend towards the end of the period. Management should investigate the decline in Basic plan revenue and the lack of further growth in Premium revenue during June. Reviewing subscriber activity and payment records could help identify factors affecting revenue performance across the plans.

**Engagement**
Q9, Q10, & Q13

SELECT
    s.genre,
    COUNT(v.view_id) AS total_plays
FROM shows s
JOIN views v
    ON s.show_id = v.show_id
GROUP BY s.genre
ORDER BY total_plays DESC;

The three leading shows by number of plays were Ocean Deep (Documentary), Jersey Beats (Comedy) and The Last Goal (Drama). These shows attracted the highest individual viewing activity on the platform. Thriller ranked highest with 33 plays, followed by Drama with 31 plays. This indicates that Thriller and Drama attracted the greatest overall viewing activity across their respective shows. An interesting observation is that two of the three most popular individual shows, Ocean Deep and Jersey Beats, belong to Documentary and Comedy respectively, even though these genres were not among the two most popular genres overall. This suggests that individual shows can attract strong viewership even when their overall genre is less popular. The five users in the highest watch-time quartile were Palesa (400 minutes), David (367 minutes), Fatima (362 minutes), Naledi (338 minutes) and Zinhle (333 minutes). All five users were subscribed to the Premium plan. StreamFlix should continue monitoring the performance of highly watched individual shows while also considering the overall popularity of different genres. The popularity of Ocean Deep and Jersey Beats suggests that successful individual titles should not be overlooked simply because their genres rank lower overall. Management could also investigate the viewing preferences of highly engaged Premium subscribers to understand what content keeps them watching. These insights could support content recommendations, acquisition decisions and strategies to maintain subscriber engagement.

**Retention**
Q18 & Q19

The January signup cohort recorded the lowest retention rate at 66.67%, with two out of three subscribers remaining active. In comparison, the February, March, April and May cohorts each recorded a retention rate of 75%, retaining three out of every four subscribers. The June cohort recorded 100% retention, as its only subscriber remained active. However, this result should be interpreted cautiously because the cohort contains only one user. Further investigation into the January cohort revealed that the subscriber who cancelled was on the Standard plan. The available data does not establish why the January subscriber cancelled. Possible explanations include dissatisfaction with available content, difficulties using the platform, limited time to watch or a perception that the subscription did not provide sufficient value. The cancellation of a Standard subscriber also presents an opportunity for management to investigate whether the plan meets customer expectations in terms of pricing and content offerings. StreamFlix should investigate the reasons behind early subscriber cancellations, particularly among the January cohort. Customer feedback and cancellation surveys could help identify issues affecting subscriber retention. Management should also continue monitoring newer cohorts as more subscribers join, since small cohort sizes can produce misleadingly high or low retention percentage.

**Recommendations** 

1. Investigate subscriber cancellations and improve retention.

StreamFlix should investigate why subscribers cancel and identify which subscription plans experience the greatest loss of customers. The analysis identified six subscribers who cancelled without watching any content, all of whom were on the Basic plan. Additionally, the January signup cohort recorded the lowest retention rate at 66.67%, and its cancelled subscriber was on the Standard plan.Management should collect feedback from former subscribers and investigate whether pricing, content preferences, onboarding or platform difficulties contribute to cancellations. This could help identify areas for improvement and encourage customers to remain subscribed.

2. Develop content that combines popular genres and attracts different audiences.

The analysis found that Thriller recorded the highest genre viewership with 33 plays, followed by Drama with 31 plays. However, two of the three most popular individual shows were Ocean Deep (Documentary), with 13 plays, and Jersey Beats (Comedy), with 12 plays. StreamFlix could explore introducing content that combines elements of different genres, such as comedy and drama or thriller and documentary. This may appeal to viewers with different interests, encourage audiences to explore additional genres and create more opportunities for content engagement. Management should monitor viewing activity after introducing such content to determine whether it increases plays and watch time.
