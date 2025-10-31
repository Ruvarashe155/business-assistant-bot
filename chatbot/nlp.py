import re

def parse_user_input(user_input):
    user_input = user_input.lower().strip()


    if "hi" in user_input or "hey" in user_input or "hello" in user_input :
        return ("greetings", {})
    
    if "thanks" in user_input or "thank" in user_input: 
        return ("thanks", {})

    if "sales" in user_input and "today" in user_input:
        return ("get_sales_today", {})
    
   

    if "expenses" in user_input and "above" in user_input:
        match = re.search(r"above\s+(\d+)", user_input)
        if match:
            return ("get_expenses_above", {"amount": float(match.group(1))})

    if "expenses" in user_input and "today" in user_input:
        return ("get_expenses_today", {})

    if "budget" in user_input:
        match = re.search(r"budget\s+(?:for\s+)?(\w+)", user_input)
        if match:
            return ("get_budget_summary", {"month": match.group(1).capitalize()})

    if "remaining stock" in user_input:
        match = re.search(r"for\s+(\w+)\s+on\s+(.+)", user_input)
        if match:
            return ("get_remaining_stock", {
                "user_name": match.group(1).capitalize(),
                "product_name": match.group(2).strip().title()
            })

    if "sales" in user_input and "in" in user_input:
        match = re.search(r"sales\s+in\s+(\w+)", user_input)
        if match:
            return ("get_monthly_sales", {"month": match.group(1).capitalize()})

    if "how much did" in user_input and "sell" in user_input:
        match = re.search(r"how much did\s+(\w+)\s+sell", user_input)
        if match:
            return ("get_seller_performance", {"user_name": match.group(1).capitalize()})

    if "credit balance" in user_input:
        match = re.search(r"credit balance.*(\w+)", user_input)
        if match:
            return ("get_credit_balance", {"user_name": match.group(1).capitalize()})

    if "stock" in user_input:
        match = re.search(r"stock\s+(?:for|of)?\s*(.+)", user_input)
        if match:
            return ("get_product_stock_status", {"product_name": match.group(1).strip().title()})

    return ("unknown", {})


# import spacy
# import re
# from calendar import month_name

# nlp = spacy.load("en_core_web_sm")

# def parse_user_input(user_input):
#     doc = nlp(user_input.lower())
#     entities = {}

#     # Extract named entities (amounts, months, people, products)
#     for ent in doc.ents:
#         if ent.label_ == "MONEY" or ent.label_ == "CARDINAL":
#             entities["amount"] = float(re.sub(r"[^\d.]", "", ent.text))
#         elif ent.label_ == "PERSON":
#             entities["user_name"] = ent.text.title()
#         elif ent.label_ == "DATE":
#             # Try to extract a month name from the date
#             for month in month_name:
#                 if month.lower() in ent.text.lower():
#                     entities["month"] = month
#         elif ent.label_ == "ORG" or ent.label_ == "PRODUCT":
#             entities["product_name"] = ent.text.title()

#     text = doc.text

#     # Intent inference based on keywords + entities
#     if "sales" in text and "today" in text:
#         return "get_sales_today", entities

#     if "expenses" in text and "above" in text and "amount" in entities:
#         return "get_expenses_above", entities

#     if "expenses" in text and "today" in text:
#         return "get_expenses_today", entities

#     if "budget" in text and "month" in entities:
#         return "get_budget_summary", entities

#     if "remaining stock" in text or "how much left" in text:
#         return "get_remaining_stock", entities

#     if "sales" in text and "month" in entities:
#         return "get_monthly_sales", entities

#     if ("how much" in text or "how many") and "sell" in text:
#         return "get_seller_performance", entities

#     if "credit balance" in text:
#         return "get_credit_balance", entities

#     if "stock" in text and "product_name" in entities:
#         return "get_product_stock_status", entities

#     return "unknown", entities
