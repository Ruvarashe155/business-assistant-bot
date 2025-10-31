from django.shortcuts import render

from datetime import date

from django.utils.timezone import now
# Create your views here.
from django.http import JsonResponse
# from django.views.decorators.csrf import csrf_exempt
import json
from .nlp import parse_user_input
from calendar import month_name
from django.db.models.functions import ExtractMonth
from  .models import *

# from records.models import *


    




def chatbot_response(request):
    if request.method == "POST":
        data = json.loads(request.body)
        user_input = data.get("message", "")

        intent, entities = parse_user_input(user_input)

        # Intent handling
        if intent == "get_sales_today":
            total_sales = sales.objects.filter(date=date.today()).aggregate(Sum('total_cost'))['total_cost__sum'] or 0
            response = f"Today's total sales are ${total_sales:.2f}."

        # if intent == "get_sales":
        #     total_sales = sales.objects.all().aggregate(Sum('total_cost'))['total_cost__sum'] or 0
        #     response = f"total sales are ${total_sales:.2f}."    

        elif intent == "get_expenses_above":
            amount = entities.get("amount")
            expenses_qs = expense.objects.filter(amount__gt=amount)
            if expenses_qs.exists():
                expense_lines = [
                    f"{e.category.name}: ${e.amount} on {e.date.strftime('%Y-%m-%d')}"
                    for e in expenses_qs
                ]
                response = "Expenses above ${}:\n".format(amount) + "\n".join(expense_lines)
            else:
                response = f"No expenses found above ${amount}."
       

        

        elif intent == "get_expenses_today":
            today = date.today()
            total_expenses = expense.objects.filter(date=today).aggregate(Sum('amount'))['amount__sum'] or 0
            response = f"Today's total expenses are ${total_expenses:.2f}."

        elif intent == "get_budget_summary":
            month = entities.get("month")
            budget_obj = budget.objects.filter(month__iexact=month).first()
            if budget_obj:
                used = budget_obj.total_expenses()
                remaining = budget_obj.remaining()
                percent = budget_obj.usage_percentage()
                response = (f"Budget for {month} is ${budget_obj.amount:.2f}.\n"
                            f"Used: ${used:.2f}, Remaining: ${remaining:.2f}, "
                            f"Usage: {percent}%.")
            else:
                response = f"No budget found for {month}."

        # elif intent == "get_remaining_stock":
        #     user_name = entities.get("user_name")
        #     product_name = entities.get("product_name")

        #     user = users.objects.filter(full_name__icontains=user_name).first()
        #     product = our_product.objects.filter(product_name__icontains=product_name).first()

        #     if user and product:
        #         remaining = user.get_remaining(product)
        #         unit_size, unit = user.unit(product)
        #         response = f"{user.full_name} has {remaining} units of {product.product_name} remaining ({unit_size}{unit})."
        #     else:
        #         response = "Could not find the specified user or product. Please check the names."


        elif intent == "get_remaining_stock":
            user_name = entities.get("user_name")
            product_name = entities.get("product_name")

            user = users.objects.filter(full_name__icontains=user_name).first()
            product = our_product.objects.filter(product_name__icontains=product_name).first()

            if user and product:
                remaining = user.get_remaining(product)
                unit_size, unit = user.unit(product)
                response = (
                    f"{user.full_name} has {remaining} units of {product.product_name} remaining "
                    f"({unit_size}{unit})."
                )

            else:
                if not user:
                    response = f"User '{user_name}' not found. Please check the seller name."

                elif not product:
                    product_list = our_product.objects.all()
                    if product_list.exists():
                        product_names = ", ".join(p.product_name for p in product)
                        
                        response = (
                            f"Product '{product_name}' not found. "
                            f"Available products are: {product_names}."
                           
                        )
                    else:
                         
                        response = (
                            f"Product '{product_name}' not found, and there are no products in the system."
                        )



        

        # get_monthly_sales
        elif intent == "get_monthly_sales":
            month = entities.get("month")
            try:
                month_index = list(month_name).index(month)
            except ValueError:
                return JsonResponse({"response": f"Invalid month: {month}"})
            
            total = sales.objects.filter(date__month=month_index).aggregate(Sum('total_cost'))['total_cost__sum'] or 0
            response = f"Total sales in {month} were ${total:.2f}."

            # get_seller_performance
            # elif intent == "get_seller_performance":
            #     user_list = users.objects.all()
            #     user_name = entities.get("user_name")
            #     user = users.objects.filter(full_name__icontains=user_name).first()
            #     if user:
            #         total = sales.objects.filter(user=user).aggregate(Sum('total_cost'))['total_cost__sum'] or 0
            #         response = f"{user.full_name} has sold products worth ${total:.2f}. "
            #     else:
        #         response = f"Seller '{user_name}' not found. Available sellers are {user_list}"

        elif intent == "get_seller_performance":
            user_list = users.objects.all()
            user_name = entities.get("user_name")

            user = users.objects.filter(full_name__icontains=user_name).first()

            if user:
                total = sales.objects.filter(user=user).aggregate(Sum('total_cost'))['total_cost__sum'] or 0
                response = f"{user.full_name} has sold products worth ${total:.2f}."
            else:
                # Get all seller names in a readable list
                seller_names = ", ".join(user.full_name for user in user_list)
                response = (
                    f"Seller '{user_name}' not found. "
                    f"Available sellers are: {seller_names}."
        )


        # get_credit_balance
        elif intent == "get_credit_balance":
            user_name = entities.get("user_name")
            user = users.objects.filter(full_name__icontains=user_name).first()
            if user:
                total_sales = sales.objects.filter(user=user).aggregate(Sum('total_cost'))['total_cost__sum'] or 0
                payments = credit_payment.objects.filter(user=user).aggregate(Sum('amount'))['amount__sum'] or 0
                balance = total_sales - payments
                response = f"{user.full_name}'s credit balance is ${balance:.2f}."
            else:
                response = f"User '{user_name}' not found."

        elif intent=="greetings":
            response = f"Hello  i am Double Portion Detergents Assistant. How can i help you?. "


        elif intent=="thanks":
            response = f"You are welcome"
    
        # get_product_stock_status
        elif intent == "get_product_stock_status":
            product_name = entities.get("product_name")
            product = our_product.objects.filter(product_name__icontains=product_name).first()
            if product:
                packed = sum(p.quantity for p in packing.objects.filter(product__product=product))
                allocated = sum(a.quantity for a in allocation.objects.filter(pack_id__product__product=product))
                sold = sum(s.quantity for s in sales.objects.filter(product__product=product))
                remaining = packed - allocated
                unpacked = product.unpacked_stock()

                response = (f"Stock status for {product.product_name}:\n"
                            f"- Packed: {packed}\n"
                            f"- Allocated: {allocated}\n"
                            f"- Sold: {sold}\n"
                            f"- Remaining (packed): {remaining}\n"
                            f"- Unpacked: {unpacked}")
            else:
                response = f"Product '{product_name}' not found."




    
        else:
                    # response = "Sorry, I didn’t understand that. " \
                    # "Try asking about: " \
                    # "sales today or sales in a certain month, " \
                    # " how much did a seller sell, " \
                    # " expenses above a certain amount, " \
                    # "expenses today,budget for a certain month, " \
                    # "remaining stock for a certain product or" \
                    # " stock for a certain product, " \
                    # "credit balance for a seller"
                    response_lines = [
                                "I'm sorry, I didn't understand that.",
                                "You can ask me about things like:",
                                "- Today's sales or sales in a specific month. e.g total sales in January",
                                "- How much did a particular seller sell.",
                                "- Expenses above a certain amount.",
                                "- Expenses incurred today.",
                                "- Your budget details for a specific month.",
                                "- Remaining stock for a product.",
                                "- Current stock levels for a product.",
                                "- A seller's credit balance."

                    ]
                    response = "\n".join(response_lines)
                    

    
                
        return JsonResponse({"response": response})






def chat_page(request):
    return render(request, "chatbot/chat.html")
