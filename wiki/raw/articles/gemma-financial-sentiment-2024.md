# Fine-Tuning Gemma-7B for Enhanced Sentiment Analysis of Financial News Headlines

**arXiv:** 2406.13626v1  
**Authors:** Kangtong Mo, Wenyan Liu, Xuanzhen Xu, Chang Yu, Yuelin Zou, Fangqing Xia  
**Date:** 2024  
**Category:** cs.CL, cs.AI  

## Abstract

In this study, we explore the application of sentiment analysis on financial news headlines to understand investor sentiment. By leveraging NLP and LLMs, we analyze sentiment from the perspective of retail investors. The FinancialPhraseBank dataset serves as the basis for our analysis. We fine-tuned several models including DistilBERT, Llama, and Gemma-7B. Our experiments demonstrate that the fine-tuned Gemma-7B model outperforms others, achieving the highest precision, recall, and F1-score.

## Key Contributions

1. **Comparative study** of multiple models for financial sentiment analysis
2. **Demonstrated Gemma-7B superiority** over DistilBERT and Llama
3. **Comprehensive evaluation** with precision, recall, F1-score, and confusion matrix

## Methodology

- **Fine-tuning:** SFTTrainer with PEFT (Parameter-Efficient Fine-Tuning)
- **Dataset:** FinancialPhraseBank (positive/neutral/negative sentiments)
- **Data augmentation:** Synonym replacement, random insertion, random deletion, random swap
- **Training:** 3 epochs, batch size 1, gradient accumulation 8, learning rate 2×10⁻⁴, warmup ratio 0.03
- **Optimizer:** PagedAdamW with 32-bit precision

## Results

**Overall Accuracy:** 0.630 (before) → 0.874 (after fine-tuning)

| Sentiment | Precision | Recall | F1-score |
|-----------|-----------|--------|----------|
| Positive  | 0.970     | 0.963  | 0.967    |
| Neutral   | 0.840     | 0.820  | 0.830    |
| Negative  | 0.813     | 0.805  | 0.809    |

**Model Comparison:**
- BERT: F1=0.811
- DistilBERT: F1=0.829
- Llama: F1=0.872
- **Gemma-7B: F1=0.876** (best)

## Related Work

- PC Tetlock: Media content and stock market
- Loughran-McDonald financial sentiment dictionary
- FinancialPhraseBank (Malo et al.)

## References

Full paper at: https://arxiv.org/abs/2406.13626
