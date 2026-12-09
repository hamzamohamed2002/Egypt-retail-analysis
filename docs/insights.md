# Egypt Retail — Key Insights & Recommendations

Data: orders from Jan 2024 to Dec 2025.
**Net Revenue** = delivered orders only, after discount. **Profit** = Net Revenue − unit cost.

> **Profit note:** a missing cost is counted as 0. Three products (1013, 1043, 1080 — 3.4% of net revenue) have no cost, so profit and margin are slightly overstated. On rows where both price and cost are known, the margin is **38.8%** vs **40.33%** on the dashboard.

---

# English

## Key numbers

| Net Revenue | Profit | Profit Margin | AOV | Total Tickets | Avg CSAT |
|---|---|---|---|---|---|
| 690.07M EGP | 278.29M EGP | 40.33% | 19.72K EGP | 7,906 | 3.13 / 5 |

## Insights

**1. Sales grew fast.**
Net revenue was 281.9M in 2024 and 408.2M in 2025 (**+44.8%**). Monthly revenue went from 17.0M (Jan 2024) to 40.5M (Dec 2025).

**2. Three categories carry the business.**
Mobiles & Tablets (248.4M), Electronics & Laptops (191.5M) and Home Appliances (188.3M) make **91.1%** of net revenue. Fashion, Beauty & Care and Groceries make only 8.9% together.

**3. The biggest category is not the most profitable.**
Mobiles & Tablets is 36% of revenue but has a 34.5% margin, the lowest of the top 3 (Home Appliances 42.5%, Electronics 40.2%). Fashion (61.3%) and Beauty & Care (58.2%) have the best margins but are only 6.6% and 1.2% of revenue.
*Note:* the missing costs sit in Electronics, Home Appliances and Beauty, so their margins are overstated. On rows with known cost they are 36.4%, 39.9% and 55.5% (Mobiles 35.0%).

**4. Where sales come from.**
- Sales channel: Mobile App 41.5%, Website 27.9%, WhatsApp 17.2%, Branch 13.4%.
- City: Cairo alone is 21.2%. Cairo + Giza + Alexandria = 45.5%.
- Customer source: Facebook + Instagram bring 53.9% of revenue. Referral 9.3%, Walk-in 8.2%.

**5. About 15% of order value is lost.**
Only 84.35% of orders are delivered: 8.37% are cancelled and 7.27% are returned. These orders are worth **120.49M EGP** (14.9% of gross sales). The cancellation rate is almost the same in every category (8.1–8.4%) and every sales channel (8.2–8.4%), so the difference is not coming from the product or the channel. Returns do differ: Fashion 12.12% vs Groceries 3.91%.

**6. Cash on Delivery (COD) has the highest cancellation rate.**
COD is 46.3% of orders but **72.9% of all cancelled orders**. Cancellation rate: COD 13.19% vs 3.9–4.4% for every other payment method. COD also has more returns (8.68% vs 5.7–6.4%) and more tickets (20.6 vs 17.3–18.8 per 100 orders). This is a link, not proof that COD itself causes the cancellations.

**7. Late delivery is the biggest group of support tickets.**
- 58.34% of delivered orders arrive late (average delay 1.01 days, average promised time 4 days).
- Late Delivery is 47.5% of all tickets (3,757) and has the lowest CSAT (3.02).
- A 1-day delay shows no change (about 9.2 tickets per 100 orders at 0 and 1 day). From 2 days it is **38–40 per 100 orders (4×)**, and CSAT falls from 3.52 (0 days) to 2.42 (5 days).
- Orders delayed 2+ days are 29.8% of orders (with a delivery date) but have 64.2% of the tickets linked to them.
- Far governorates are the worst: late rate Aswan 82.7%, Red Sea 82.0%, Sohag 77.2% vs 58% average.

**8. Faster resolution is linked to higher CSAT.**
Average resolution time is almost the same in every channel (21.7–22.5 hours), so no channel is faster. CSAT by resolution time: up to 12h = 3.64, 12–24h = 3.28, 24–48h = 2.72, over 48h = 1.79. Harder tickets probably take longer and get lower scores, so this is a link, not proof. Resolution rate is 93.09% (281 open, 265 escalated). There are 19.06 tickets per 100 orders. CSAT is based on 5,248 answers.

## Recommendations

1. **Fix delivery first.** Alert and escalate any order that will be 2+ days late. Give far governorates (Aswan, Red Sea, Sohag) longer promised days or a better shipping partner. Message the customer before the promised date passes.
2. **Test ways to reduce COD cancellations.** Confirm COD orders by call or WhatsApp before shipping, give a small discount for InstaPay, Vodafone Cash or card, and limit COD on very expensive items. *Rough upper estimate:* if COD cancellations matched the other methods (4.2%), about 1,720 orders (≈ 33M EGP gross value) would be saved. This assumes the gap is caused by COD, so test it first.
3. **Set a 24-hour support target.** Tickets solved after 24 hours have CSAT 2.72 or lower. Start with the 470 tickets that took more than 48 hours (CSAT 1.79).
4. **Grow the high-margin categories.** Fashion and Beauty have about 60% margin but only 7.8% of revenue, so test more marketing for them. In Fashion, reduce returns (12.1%) with size guides and better photos. Review price and cost for Mobiles & Tablets: each 1 point of margin there is about 2.5M EGP.
5. **Do not depend on one ad platform.** Facebook + Instagram bring 53.9% of revenue. Test a referral program (9.3% today), and measure the cost per customer before scaling (this data has no marketing cost).
6. **Fix the data at the source.** Missing unit cost for products 1013, 1043 and 1080, negative quantities and shipping fees, wrong date formats, signup dates after the order date (about 20% of order lines), and Open/Escalated tickets that have resolution data.

---

<div dir="rtl">

# العربي

## الأرقام الأساسية

| صافي الإيراد | الربح | هامش الربح | متوسط قيمة الأوردر | عدد التذاكر | متوسط CSAT |
|---|---|---|---|---|---|
| 690.07 مليون جنيه | 278.29 مليون جنيه | 40.33% | 19.72 ألف جنيه | 7,906 | 3.13 من 5 |

**التعريفات:** صافي الإيراد = الأوردرات المتسلّمة بس بعد الخصم. الربح = صافي الإيراد − تكلفة الوحدة.

> **ملاحظة على الربح:** التكلفة الناقصة بتتحسب بصفر. 3 منتجات (1013 و1043 و1080 — 3.4% من صافي الإيراد) ملهاش تكلفة، فالربح والهامش مبالغ فيهم شوية. على الصفوف اللي السعر والتكلفة فيها معروفين الهامش **38.8%** مقابل **40.33%** على الداشبورد.

## أهم الإنسايتس

**1. المبيعات زادت بسرعة.**
صافي الإيراد كان 281.9 مليون في 2024 و408.2 مليون في 2025 (**+44.8%**). والإيراد الشهري اتحرك من 17.0 مليون (يناير 2024) لـ 40.5 مليون (ديسمبر 2025).

**2. تلات فئات شايلين الشغل.**
موبايلات وتابلت (248.4 مليون) وإلكترونيات ولابتوب (191.5 مليون) وأجهزة منزلية (188.3 مليون) بيعملوا **91.1%** من صافي الإيراد. أما الأزياء والجمال والبقالة فمعاهم 8.9% بس.

**3. أكبر فئة مش أكتر فئة ربح.**
الموبايلات 36% من الإيراد بس هامشها 34.5%، وده أقل هامش في أكبر 3 فئات (الأجهزة المنزلية 42.5% والإلكترونيات 40.2%). الأزياء (61.3%) والجمال (58.2%) أحسن هامش، لكن حصتهم 6.6% و1.2% بس من الإيراد.
*ملاحظة:* التكاليف الناقصة في الإلكترونيات والأجهزة المنزلية والجمال، فهوامشهم مبالغ فيها. على الصفوف اللي تكلفتها معروفة بتبقى 36.4% و39.9% و55.5% (والموبايلات 35.0%).

**4. المبيعات جاية منين.**
- قناة البيع: تطبيق الموبايل 41.5%، الموقع 27.9%، واتساب 17.2%، الفرع 13.4%.
- المدينة: القاهرة لوحدها 21.2%. القاهرة + الجيزة + الإسكندرية = 45.5%.
- مصدر العميل: فيسبوك + إنستجرام بيجيبوا 53.9% من الإيراد. الترشيحات (Referral) 9.3% والزيارة المباشرة (Walk-in) 8.2%.

**5. حوالي 15% من قيمة الأوردرات بتضيع.**
84.35% بس من الأوردرات بتتسلّم: 8.37% بتتلغي و7.27% بترجع. قيمة الأوردرات دي **120.49 مليون جنيه** (14.9% من إجمالي المبيعات). نسبة الإلغاء تقريبًا نفسها في كل فئة (8.1–8.4%) وكل قناة بيع (8.2–8.4%)، يعني الفرق مش جاي من المنتج ولا القناة. المرتجعات هي اللي بتفرق: الأزياء 12.12% مقابل البقالة 3.91%.

**6. الدفع عند الاستلام (COD) عنده أعلى نسبة إلغاء.**
الـ COD 46.3% من الأوردرات لكن **72.9% من كل الأوردرات الملغية**. نسبة الإلغاء: COD ← 13.19% مقابل 3.9–4.4% لأي وسيلة دفع تانية. وكمان فيه مرتجعات أكتر (8.68% مقابل 5.7–6.4%) وتذاكر أكتر (20.6 مقابل 17.3–18.8 لكل 100 أوردر). ده ارتباط مش إثبات إن الـ COD نفسه هو السبب.

**7. تأخير التوصيل هو أكبر مجموعة تذاكر في الدعم.**
- 58.34% من الأوردرات المتسلّمة بتوصل متأخرة (متوسط التأخير 1.01 يوم، ومتوسط المدة الموعودة 4 أيام).
- تذاكر Late Delivery هي 47.5% من كل التذاكر (3,757) وأقل CSAT (3.02).
- التأخير يوم واحد مفيهوش تغيير (حوالي 9.2 تذكرة لكل 100 أوردر عند 0 ويوم). من يومين بتبقى **38–40 لكل 100 أوردر (4 أضعاف)**، والـ CSAT بينزل من 3.52 (من غير تأخير) لـ 2.42 (5 أيام).
- الأوردرات المتأخرة يومين أو أكتر هي 29.8% من الأوردرات (اللي ليها تاريخ توصيل) لكن ليها 64.2% من التذاكر المرتبطة بيها.
- المحافظات البعيدة أسوأ: نسبة التأخير أسوان 82.7% والبحر الأحمر 82.0% وسوهاج 77.2% مقابل متوسط 58%.

**8. الحل الأسرع مرتبط برضا أعلى.**
متوسط وقت الحل تقريبًا نفسه في كل القنوات (21.7–22.5 ساعة)، يعني مفيش قناة أسرع. الـ CSAT حسب وقت الحل: لحد 12 ساعة = 3.64، من 12 لـ 24 = 3.28، من 24 لـ 48 = 2.72، فوق 48 ساعة = 1.79. التذاكر الأصعب غالبًا بتاخد وقت أطول وبتجيب رضا أقل، فده ارتباط مش إثبات. نسبة الحل 93.09% (281 مفتوحة و265 متصعّدة). فيه 19.06 تذكرة لكل 100 أوردر. والـ CSAT مبني على 5,248 رد.

## المقترحات

1. **صلّح التوصيل الأول.** نبّه وصعّد أي أوردر هيتأخر يومين أو أكتر. اديّ المحافظات البعيدة (أسوان والبحر الأحمر وسوهاج) أيام وعد أطول أو شريك شحن أحسن. ابعت رسالة للعميل قبل ما ميعاد التسليم يعدّي.
2. **جرّب طرق تقلّل إلغاءات الـ COD.** أكّد أوردرات الـ COD بمكالمة أو واتساب قبل الشحن، واديّ خصم صغير للدفع بإنستا باي أو فودافون كاش أو الكارت، وحدّد الـ COD في المنتجات الغالية جدًا. *تقدير تقريبي (حد أقصى):* لو إلغاءات الـ COD بقت زي باقي وسائل الدفع (4.2%)، حوالي 1,720 أوردر (≈ 33 مليون جنيه قيمة إجمالية) هيتوفروا. ده بيفترض إن الفرق سببه الـ COD، فجرّب الأول.
3. **حدّد هدف 24 ساعة للدعم.** التذاكر اللي بتتحل بعد 24 ساعة الـ CSAT بتاعها 2.72 أو أقل. ابدأ بـ 470 تذكرة خدت أكتر من 48 ساعة (CSAT 1.79).
4. **كبّر الفئات عالية الهامش.** الأزياء والجمال هامشهم حوالي 60% لكن 7.8% بس من الإيراد، فجرّب تسويق أكتر ليهم. وفي الأزياء قلّل المرتجعات (12.1%) بدليل مقاسات وصور أحسن. وراجع سعر وتكلفة الموبايلات: كل نقطة هامش هناك حوالي 2.5 مليون جنيه.
5. **متعتمدش على منصة إعلانات واحدة.** فيسبوك + إنستجرام بيجيبوا 53.9% من الإيراد. جرّب برنامج ترشيحات (Referral، النهارده 9.3%)، وقِس تكلفة العميل قبل ما توسّع (الداتا دي مفيهاش تكلفة تسويق).
6. **صلّح الداتا من المصدر.** تكلفة ناقصة للمنتجات 1013 و1043 و1080، وكميات ورسوم شحن سالبة، وصيغ تواريخ غلط، وتواريخ تسجيل بعد تاريخ الأوردر (حوالي 20% من الصفوف)، وتذاكر مفتوحة أو متصعّدة ليها بيانات حل.

</div>
